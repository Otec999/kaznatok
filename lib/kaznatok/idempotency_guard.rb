# frozen_string_literal: true

require 'digest'

module Kaznatok
  # Защита от дублирования платежей.
  # Кеширует результат выполнения по уникальному ключу транзакции.
  # Thread-safe через Mutex.
  class IdempotencyGuard
    DEFAULT_TTL = 300 # секунд

    def initialize(ttl: DEFAULT_TTL)
      @ttl = ttl
      @cache = {}
      @mutex = Mutex.new
    end

    # Выполняет блок только один раз для данного ключа.
    # Повторные вызовы возвращают кешированный результат.
    def execute(order, amount, currency, tr_type, &block)
      key = build_key(order, amount, currency, tr_type)

      @mutex.synchronize do
        entry = @cache[key]
        if entry && !expired?(entry)
          return entry[:result]
        end

        result = yield
        @cache[key] = { result: result, created_at: Time.now }
        cleanup_expired!
        result
      end
    end

    def size
      @mutex.synchronize { @cache.size }
    end

    def clear!
      @mutex.synchronize { @cache.clear }
    end

    private

    def build_key(order, amount, currency, tr_type)
      Digest::SHA256.hexdigest("#{order}|#{amount}|#{currency}|#{tr_type}")
    end

    def expired?(entry)
      (Time.now - entry[:created_at]) > @ttl
    end

    def cleanup_expired!
      now = Time.now
      @cache.reject! { |_, v| (now - v[:created_at]) > @ttl }
    end
  end
end