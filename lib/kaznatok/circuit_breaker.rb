# frozen_string_literal: true

module Kaznatok
  # Защита от каскадных отказов.
  # Три состояния: closed → open → half_open.
  # Блокирует запросы после N ошибок на cooldown секунд.
  class CircuitBreaker
    STATES = %i[closed open half_open].freeze

    attr_reader :state, :failure_count, :last_failure_time

    def initialize(threshold: 5, cooldown: 60)
      @threshold = threshold
      @cooldown = cooldown
      @state = :closed
      @failure_count = 0
      @last_failure_time = nil
      @mutex = Mutex.new
    end

    # Выполняет блок с защитой circuit breaker.
    # @raise [CircuitOpenError] если circuit в состоянии open
    def execute(&block)
      @mutex.synchronize do
        case @state
        when :open
          raise CircuitOpenError.new(retry_after) unless ready_for_half_open?
          @state = :half_open
        when :half_open
          # разрешаем один пробный запрос
        end
      end

      begin
        result = yield
        @mutex.synchronize { record_success }
        result
      rescue StandardError => e
        @mutex.synchronize { record_failure }
        raise
      end
    end

    # Возвращает текущий статус circuit breaker.
    def status
      @mutex.synchronize do
        {
          state: @state,
          failure_count: @failure_count,
          last_failure_time: @last_failure_time,
          threshold: @threshold,
          cooldown: @cooldown
        }
      end
    end

    # Сбрасывает состояние в closed.
    def reset!
      @mutex.synchronize do
        @state = :closed
        @failure_count = 0
        @last_failure_time = nil
      end
    end

    private

    def record_success
      @failure_count = 0
      @state = :closed if @state == :half_open
    end

    def record_failure
      @failure_count += 1
      @last_failure_time = Time.now
      @state = :open if @failure_count >= @threshold
    end

    def ready_for_half_open?
      return false unless @last_failure_time
      (Time.now - @last_failure_time) >= @cooldown
    end

    def retry_after
      return 0 unless @last_failure_time
      remaining = @cooldown - (Time.now - @last_failure_time)
      [remaining, 0].max
    end

    # Ошибка, выбрасываемая когда circuit breaker открыт.
    class CircuitOpenError < Kaznatok::Error
      attr_reader :retry_after

      def initialize(retry_after)
        @retry_after = retry_after
        super("Circuit breaker is OPEN. Retry after #{retry_after.round(1)}s")
      end
    end
  end
end