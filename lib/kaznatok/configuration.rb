# frozen_string_literal: true

module Kaznatok
  # Конфигурационный модуль для платёжного шлюза КазнаТок.
  #
  # Предоставляет DSL-интерфейс конфигурации и разумные значения по умолчанию.
  # Все чувствительные значения должны загружаться из переменных окружения.
  #
  # @example
  #   Kaznatok.configure do |config|
  #     config.endpoint    = ENV['KAZNATOK_ENDPOINT']
  #     config.terminal    = ENV['KAZNATOK_TERMINAL']
  #     config.secret_key  = ENV['KAZNATOK_SECRET_KEY']
  #   end
  module Configuration
    VALID_OPTIONS_KEYS = %i[
      endpoint terminal secret_key user_agent debug
      merchant_name merchant_url merchant_email country_code gmt_offset
      retry_count retry_delay ssl_verify timeout
    ].freeze

    DEFAULT_USER_AGENT   = "Kaznatok Ruby Gem #{Kaznatok::VERSION}"
    DEFAULT_RETRY_COUNT  = 3
    DEFAULT_RETRY_DELAY  = 1.0
    DEFAULT_SSL_VERIFY   = true
    DEFAULT_TIMEOUT      = 30

    attr_accessor(*VALID_OPTIONS_KEYS)

    # Вызывается при расширении модуля в Kaznatok.
    def self.extended(base)
      base.reset
    end

    # Блок-конфигурация.
    #
    # @yield [self] объект конфигурации
    # @return [void]
    def configure
      yield self
    end

    # Сбрасывает все параметры к значениям по умолчанию.
    #
    # @return [void]
    def reset
      VALID_OPTIONS_KEYS.each { |key| send("#{key}=", nil) }
      self.user_agent   = DEFAULT_USER_AGENT
      self.retry_count  = DEFAULT_RETRY_COUNT
      self.retry_delay  = DEFAULT_RETRY_DELAY
      self.ssl_verify   = DEFAULT_SSL_VERIFY
      self.timeout      = DEFAULT_TIMEOUT
    end
  end
end