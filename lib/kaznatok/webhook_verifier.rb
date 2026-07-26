# frozen_string_literal: true

require 'openssl'

module Kaznatok
  # Проверка HMAC-SHA1 подписи входящих callback-уведомлений от шлюза КазнаТок.
  # Constant-time comparison для защиты от timing-атак.
  class WebhookVerifier
    def initialize(secret_key: nil)
      @secret_key = secret_key || Kaznatok.secret_key
    end

    # Вычисляет подпись для тела webhook.
    def compute_signature(body)
      key_bin = [@secret_key].pack('H*')
      OpenSSL::HMAC.hexdigest('sha1', key_bin, body.to_s)
    end

    # Проверяет подпись webhook (constant-time).
    def verify(body, signature)
      expected = compute_signature(body)
      secure_compare(expected, signature.to_s)
    end

    private

    def secure_compare(a, b)
      return false unless a.bytesize == b.bytesize

      result = 0
      a.each_byte.with_index { |byte, i| result |= byte ^ b.getbyte(i) }
      result.zero?
    end
  end
end