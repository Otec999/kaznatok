# frozen_string_literal: true

module Kaznatok
  module ChronoShield
    # Обнаружение аномальных паттернов транзакций.
    # Отслеживает частоту, суммы и временные интервалы.
    class AnomalyDetector
      DEFAULT_MAX_PER_MINUTE = 10
      DEFAULT_MAX_AMOUNT     = 1_000_000

      def initialize(max_per_minute: DEFAULT_MAX_PER_MINUTE, max_amount: DEFAULT_MAX_AMOUNT)
        @max_per_minute = max_per_minute
        @max_amount = max_amount
        @transactions = []
        @mutex = Mutex.new
      end

      # Проверяет транзакцию на аномальность.
      # @return [Hash] { safe: Boolean, reasons: Array<String> }
      def check(amount, order_id)
        @mutex.synchronize do
          now = Time.now
          cleanup!(now)
          reasons = []

          if @transactions.size >= @max_per_minute
            reasons << "Rate limit exceeded: #{@transactions.size}/#{@max_per_minute} per minute"
          end

          if amount.to_f > @max_amount
            reasons << "Amount #{amount} exceeds max #{@max_amount}"
          end

          @transactions << { time: now, amount: amount.to_f, order: order_id }

          { safe: reasons.empty?, reasons: reasons }
        end
      end

      def reset!
        @mutex.synchronize { @transactions.clear }
      end

      private

      def cleanup!(now)
        cutoff = now - 60
        @transactions.reject! { |t| t[:time] < cutoff }
      end
    end
  end
end