# frozen_string_literal: true

module Kaznatok
  module ChronoShield
    # Блокировка повторных транзакций в пределах временного окна.
    # Предотвращает replay-атаки и дублирующие платежи.
    class TimeLock
      DEFAULT_WINDOW = 300 # секунд

      def initialize(window: DEFAULT_WINDOW)
        @window = window
        @locks = {}
        @mutex = Mutex.new
      end

      # Проверяет, разрешена ли транзакция в текущем окне.
      # @return [Boolean] true если разрешено
      def allowed?(key)
        @mutex.synchronize do
          now = Time.now
          if @locks[key] && (now - @locks[key]) < @window
            false
          else
            @locks[key] = now
            cleanup!
            true
          end
        end
      end

      # Сбрасывает блокировку для ключа.
      def release!(key)
        @mutex.synchronize { @locks.delete(key) }
      end

      def size
        @mutex.synchronize { @locks.size }
      end

      def clear!
        @mutex.synchronize { @locks.clear }
      end

      private

      def cleanup!
        now = Time.now
        @locks.reject! { |_, ts| (now - ts) >= @window }
      end
    end
  end
end