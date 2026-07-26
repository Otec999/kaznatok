# frozen_string_literal: true

require 'net/http'
require 'uri'

module Kaznatok
  # Мониторинг доступности платёжного шлюза КазнаТок.
  # HEAD-запрос без проведения платежа.
  module HealthCheck
    class << self
      # Проверяет доступность шлюза.
      # @return [Hash] { available: Boolean, latency_ms: Integer, status_code: Integer }
      def ping
        uri = URI.parse(Kaznatok.endpoint)
        start_time = Process.clock_gettime(Process::CLOCK_MONOTONIC, :millisecond)

        http = Net::HTTP.new(uri.host, uri.port)
        http.use_ssl = (uri.scheme == 'https')
        http.verify_mode = Kaznatok.ssl_verify != false ? OpenSSL::SSL::VERIFY_PEER : OpenSSL::SSL::VERIFY_NONE
        http.open_timeout = 5
        http.read_timeout = 5

        request = Net::HTTP::Head.new(uri.request_uri)
        request['User-Agent'] = Kaznatok.user_agent

        response = http.request(request)
        elapsed = Process.clock_gettime(Process::CLOCK_MONOTONIC, :millisecond) - start_time

        {
          available: response.is_a?(Net::HTTPSuccess),
          latency_ms: elapsed,
          status_code: response.code.to_i
        }
      rescue StandardError => e
        {
          available: false,
          latency_ms: -1,
          status_code: 0,
          error: e.message
        }
      end
    end
  end
end