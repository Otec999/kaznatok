# frozen_string_literal: true

module Kaznatok
  # Расширяемая цепочка middleware для обработки запросов/ответов.
  module Middleware
    # Базовый класс для middleware.
    class Base
      def before_request(body)
        body
      end

      def after_response(response)
        response
      end
    end

    # Встроенный LoggerMiddleware с маскированием секретов.
    class LoggerMiddleware < Base
      MASKED_FIELDS = %w[P_SIGN SECRET_KEY secret_key].freeze

      def initialize(logger: nil)
        @logger = logger || default_logger
      end

      def before_request(body)
        masked = mask_secrets(body)
        @logger.info("[Kaznatok] Request: #{masked.inspect}")
        body
      end

      def after_response(response)
        @logger.info("[Kaznatok] Response: #{response.class}")
        response
      end

      private

      def mask_secrets(hash)
        return hash unless hash.is_a?(Hash)
        hash.transform_values.with_index do |v, _i|
          MASKED_FIELDS.any? { |f| hash.key?(f) && hash[f] == v } ? '***MASKED***' : v
        end
      end

      def default_logger
        require 'logger'
        Logger.new($stdout, level: Logger::INFO)
      end
    end

    # Pipeline для управления цепочкой middleware.
    class Pipeline
      def initialize
        @middlewares = []
        @mutex = Mutex.new
      end

      def use(middleware)
        @mutex.synchronize { @middlewares << middleware }
      end

      def run_before_request(body)
        @mutex.synchronize do
          @middlewares.reduce(body) { |b, mw| mw.before_request(b) }
        end
      end

      def run_after_response(response)
        @mutex.synchronize do
          @middlewares.reverse.reduce(response) { |r, mw| mw.after_response(r) }
        end
      end

      def size
        @mutex.synchronize { @middlewares.size }
      end

      def clear!
        @mutex.synchronize { @middlewares.clear }
      end
    end
  end
end