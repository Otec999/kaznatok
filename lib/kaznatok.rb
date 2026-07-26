# frozen_string_literal: true

require_relative 'kaznatok/version'
require_relative 'kaznatok/error'
require_relative 'kaznatok/configuration'
require_relative 'kaznatok/transaction_type'
require_relative 'kaznatok/request_options'
require_relative 'kaznatok/request'
require_relative 'kaznatok/idempotency_guard'
require_relative 'kaznatok/circuit_breaker'
require_relative 'kaznatok/webhook_verifier'
require_relative 'kaznatok/health_check'
require_relative 'kaznatok/middleware'
require_relative 'kaznatok/chrono_shield'

# КазнаТок — Ruby-клиент для платёжного шлюза Kaznatok (КазнаТок).
#
# @example Базовое использование
#   Kaznatok.configure do |config|
#     config.endpoint    = ENV['KAZNATOK_ENDPOINT']
#     config.terminal    = ENV['KAZNATOK_TERMINAL']
#     config.secret_key  = ENV['KAZNATOK_SECRET_KEY']
#   end
#
#   options = Kaznatok::Request.options_for_request(
#     amount: 100, currency: 'RUB', order: 'ORD-001',
#     tr_type: Kaznatok::TransactionType::AUTH,
#     desc: 'Test payment', backref: 'https://example.com/callback'
#   )
#   result = Kaznatok::Request.process(options)
module Kaznatok
  extend Configuration
end