# frozen_string_literal: true

require 'openssl'
require 'securerandom'
require 'net/http'
require 'uri'

module Kaznatok
  # Формирование, подписание и отправка запросов к платёжному шлюзу КазнаТок.
  module Request
    VALID_TR_TYPES = [
      TransactionType::AUTH,
      TransactionType::CHECKOUT,
      TransactionType::REVERSAL
    ].freeze

    class << self
      # Создаёт {RequestOptions} из хеша параметров с валидацией.
      #
      # @param options [Hash] параметры запроса
      # @option options [String, Numeric] :amount сумма заказа
      # @option options [String] :currency код валюты ISO 4217 (например 'RUB')
      # @option options [String, Integer] :order ID заказа мерчанта
      # @option options [Integer] :tr_type тип транзакции (0, 21 или 24)
      # @option options [String] :desc описание заказа (обязательно для auth)
      # @option options [String] :backref callback URL (обязательно для auth)
      # @option options [String] :rrn retrieval reference number (для checkout/reversal)
      # @option options [String] :intref internal reference number (для checkout/reversal)
      # @return [RequestOptions]
      # @raise [ValidationError] если обязательные поля отсутствуют или невалидны
      def options_for_request(options = {})
        validate_required!(options)

        tr_type = options.fetch(:tr_type).to_i
        validate_tr_type!(tr_type)

        nonce     = options.fetch(:nonce) { SecureRandom.hex(8) }
        timestamp = options.fetch(:timestamp) { Time.now.utc.strftime('%Y%m%d%H%M%S') }
        amount    = normalize_amount(options.fetch(:amount))
        currency  = options.fetch(:currency).to_s
        order     = options.fetch(:order).to_s

        case tr_type
        when TransactionType::AUTH
          build_auth_options(options, nonce, timestamp, amount, currency, order, tr_type)
        when TransactionType::CHECKOUT, TransactionType::REVERSAL
          build_settlement_options(options, nonce, timestamp, amount, currency, order, tr_type)
        end
      end

      # Отправляет подписанный POST-запрос к шлюзу КазнаТок с retry-логикой.
      #
      # @param request_options [RequestOptions] параметры запроса
      # @return [true] при успехе (тело ответа == '0')
      # @raise [HTTPResponseError] при сетевой ошибке после исчерпания повторов
      # @raise [GatewayResponseError] когда шлюз возвращает код ошибки
      def process(request_options)
        p_sign = generate_mac(request_options.text_to_sign)
        body   = build_request_body(request_options, p_sign)

        response = execute_with_retry(body)

        handle_response(response)
      end

      # Генерирует HMAC-SHA1 Message Authentication Code.
      #
      # @param text_to_sign [String] данные для подписи
      # @return [String] hex-encoded MAC
      def generate_mac(text_to_sign)
        key_bin = hex2bin(Kaznatok.secret_key)
        OpenSSL::HMAC.hexdigest('sha1', key_bin, text_to_sign)
      end

      # Декодирует hex-строку в бинарную.
      #
      # @param str [String] hex-строка (например '4F6E')
      # @return [String] декодированная бинарная строка
      def hex2bin(str)
        str.scan(/../).map { |x| x.to_i(16).chr }.join
      end

      private

      def validate_required!(options)
        required = %i[amount currency order tr_type]
        missing  = required - options.keys
        raise ValidationError, "Missing required option(s): #{missing.join(', ')}" unless missing.empty?
      end

      def validate_tr_type!(tr_type)
        return if VALID_TR_TYPES.include?(tr_type)

        raise ValidationError, "Invalid tr_type: #{tr_type}. Must be one of: #{VALID_TR_TYPES.join(', ')}"
      end

      def validate_auth_fields!(options)
        required = %i[desc backref]
        missing  = required - options.keys
        raise ValidationError, "Auth (tr_type=0) requires: #{missing.join(', ')}" unless missing.empty?
      end

      def validate_settlement_fields!(options, tr_type)
        required = %i[rrn intref]
        missing  = required - options.keys
        label    = TransactionType.label(tr_type) || "tr_type=#{tr_type}"
        raise ValidationError, "#{label} (tr_type=#{tr_type}) requires: #{missing.join(', ')}" unless missing.empty?
      end

      def normalize_amount(value)
        formatted = value.to_f.to_s
        formatted.include?('.') ? formatted : "#{formatted}.0"
      end

      def build_auth_options(options, nonce, timestamp, amount, currency, order, tr_type)
        validate_auth_fields!(options)

        desc       = options.fetch(:desc).to_s
        backref    = options.fetch(:backref).to_s
        merch_name = Kaznatok.merchant_name.to_s
        merch_url  = Kaznatok.merchant_url.to_s
        terminal   = Kaznatok.terminal.to_s
        email      = Kaznatok.merchant_email.to_s
        country    = Kaznatok.country_code.to_s
        gmt        = Kaznatok.gmt_offset.to_s

        text_to_sign = [
          length_prefixed(amount), length_prefixed(currency), length_prefixed(order),
          length_prefixed(desc), length_prefixed(merch_name), length_prefixed(merch_url),
          length_prefixed(terminal), length_prefixed(email), length_prefixed(tr_type.to_s),
          length_prefixed(country), length_prefixed(gmt),
          length_prefixed(timestamp), length_prefixed(nonce), length_prefixed(backref)
        ].join

        RequestOptions.new(
          nonce: nonce, timestamp: timestamp, amount: amount, currency: currency,
          order: order, tr_type: tr_type, desc: desc, backref: backref,
          text_to_sign: text_to_sign
        )
      end

      def build_settlement_options(options, nonce, timestamp, amount, currency, order, tr_type)
        validate_settlement_fields!(options, tr_type)

        rrn      = options.fetch(:rrn).to_s
        intref   = options.fetch(:intref).to_s
        terminal = Kaznatok.terminal.to_s

        text_to_sign = [
          length_prefixed(order), length_prefixed(amount), length_prefixed(currency),
          length_prefixed(rrn), length_prefixed(intref), length_prefixed(tr_type.to_s),
          length_prefixed(terminal), length_prefixed(timestamp), length_prefixed(nonce)
        ].join

        RequestOptions.new(
          nonce: nonce, timestamp: timestamp, amount: amount, currency: currency,
          order: order, tr_type: tr_type, rrn: rrn, intref: intref,
          text_to_sign: text_to_sign
        )
      end

      def length_prefixed(value)
        "#{value.size}#{value}"
      end

      def build_request_body(opts, p_sign)
        body = {
          'AMOUNT'    => opts.amount,
          'CURRENCY'  => opts.currency,
          'ORDER'     => opts.order,
          'TERMINAL'  => Kaznatok.terminal.to_s,
          'TRTYPE'    => opts.tr_type.to_s,
          'TIMESTAMP' => opts.timestamp,
          'NONCE'     => opts.nonce,
          'P_SIGN'    => p_sign
        }
        body['RRN']     = opts.rrn     if opts.rrn
        body['INT_REF'] = opts.intref  if opts.intref
        body
      end

      def execute_with_retry(body)
        retries = Kaznatok.retry_count || Configuration::DEFAULT_RETRY_COUNT
        delay   = Kaznatok.retry_delay || Configuration::DEFAULT_RETRY_DELAY
        attempt = 0
        last_response = nil

        while attempt <= retries
          response = send_request(body)
          last_response = response

          return response if response.is_a?(Net::HTTPSuccess)

          attempt += 1
          sleep(delay * (2**attempt)) if attempt <= retries
        end

        last_response
      end

      def send_request(body)
        uri = URI.parse(Kaznatok.endpoint)
        timeout_sec = Kaznatok.timeout || Configuration::DEFAULT_TIMEOUT

        http = Net::HTTP.new(uri.host, uri.port)
        http.use_ssl = (uri.scheme == 'https')
        http.verify_mode = Kaznatok.ssl_verify != false ? OpenSSL::SSL::VERIFY_PEER : OpenSSL::SSL::VERIFY_NONE
        http.open_timeout = timeout_sec
        http.read_timeout = timeout_sec

        request = Net::HTTP::Post.new(uri.request_uri)
        request['User-Agent'] = Kaznatok.user_agent
        request.set_form_data(body)

        http.request(request)
      rescue StandardError => e
        FailedResponse.new(e.message)
      end

      def handle_response(response)
        if response.is_a?(FailedResponse)
          raise HTTPResponseError.new("КазнаТок request failed: #{response.message}", nil)
        end

        if response.is_a?(Net::HTTPSuccess)
          body = response.body.to_s.strip
          if body == '0'
            true
          else
            code = body[0..4]
            raise GatewayResponseError.new("КазнаТок responded with error code: #{code}", error_code: code, raw_response: body)
          end
        else
          raise HTTPResponseError.new(
            "КазнаТок HTTP request failed with status #{response.code}",
            response.code.to_i
          )
        end
      end
    end

    # Внутренний класс для представления неудачного HTTP-ответа.
    class FailedResponse
      attr_reader :message

      def initialize(message)
        @message = message
      end

      def is_a?(klass)
        return true if klass == FailedResponse
        super
      end
    end
    private_constant :FailedResponse
  end
end