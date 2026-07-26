# frozen_string_literal: true

require_relative 'chrono_shield/temporal_fingerprint'
require_relative 'chrono_shield/time_lock'
require_relative 'chrono_shield/anomaly_detector'

module Kaznatok
  # ChronoShield — многоуровневая система защиты от мошенничества.
  # Объединяет временные метки, блокировку повторов и детектор аномалий.
  module ChronoShield
    class << self
      # Создаёт новый экземпляр защиты с заданными параметрами.
      def create(time_window: 300, max_per_minute: 10, max_amount: 1_000_000)
        {
          time_lock: TimeLock.new(window: time_window),
          anomaly_detector: AnomalyDetector.new(
            max_per_minute: max_per_minute,
            max_amount: max_amount
          ),
          temporal_fingerprint: TemporalFingerprint
        }
      end

      # Генерирует временной отпечаток для транзакции.
      def fingerprint(timestamp = nil)
        TemporalFingerprint.generate(timestamp)
      end

      # Проверяет валидность временного отпечатка.
      def valid_fingerprint?(fingerprint, max_age_seconds: 300)
        TemporalFingerprint.valid?(fingerprint, max_age_seconds: max_age_seconds)
      end
    end
  end
end