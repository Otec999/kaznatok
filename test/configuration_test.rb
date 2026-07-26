# frozen_string_literal: true

require 'minitest/autorun'
require 'kaznatok'

class ConfigurationTest < Minitest::Test
  def teardown
    Kaznatok.reset
  end

  def test_default_values_after_reset
    assert_equal "Kaznatok Ruby Gem #{Kaznatok::VERSION}", Kaznatok.user_agent
    assert_equal 3, Kaznatok.retry_count
    assert_equal 1.0, Kaznatok.retry_delay
    assert_equal true, Kaznatok.ssl_verify
    assert_equal 30, Kaznatok.timeout
    assert_nil Kaznatok.endpoint
    assert_nil Kaznatok.terminal
    assert_nil Kaznatok.secret_key
  end

  def test_config_options
    Kaznatok.endpoint       = 'https://example.com/cgi-bin/cgi_link'
    Kaznatok.terminal       = '12345678'
    Kaznatok.secret_key     = '00112233445566778899AABBCCDDEEFF'
    Kaznatok.merchant_name  = 'Merchant'
    Kaznatok.merchant_email = 'merchant@example.com'
    Kaznatok.merchant_url   = 'https://merchant.example.com'
    Kaznatok.country_code   = 'RU'
    Kaznatok.gmt_offset     = '+3'
    Kaznatok.debug          = true
    Kaznatok.retry_count    = 5
    Kaznatok.retry_delay    = 2.0
    Kaznatok.ssl_verify     = false
    Kaznatok.timeout        = 60

    assert_equal 'https://example.com/cgi-bin/cgi_link', Kaznatok.endpoint
    assert_equal '12345678', Kaznatok.terminal
    assert_equal '00112233445566778899AABBCCDDEEFF', Kaznatok.secret_key
    assert_equal 'Merchant', Kaznatok.merchant_name
    assert_equal 'merchant@example.com', Kaznatok.merchant_email
    assert_equal 'https://merchant.example.com', Kaznatok.merchant_url
    assert_equal 'RU', Kaznatok.country_code
    assert_equal '+3', Kaznatok.gmt_offset
    assert Kaznatok.debug
    assert_equal 5, Kaznatok.retry_count
    assert_equal 2.0, Kaznatok.retry_delay
    assert_equal false, Kaznatok.ssl_verify
    assert_equal 60, Kaznatok.timeout
  end

  def test_user_agent_custom
    Kaznatok.user_agent = 'Custom User Agent'
    assert_equal 'Custom User Agent', Kaznatok.user_agent
  end

  def test_config_block
    Kaznatok.configure do |config|
      config.endpoint   = 'https://block.example.com'
      config.terminal   = '99999999'
      config.retry_count = 10
    end

    assert_equal 'https://block.example.com', Kaznatok.endpoint
    assert_equal '99999999', Kaznatok.terminal
    assert_equal 10, Kaznatok.retry_count
  end

  def test_all_valid_option_keys_accessible
    Kaznatok::Configuration::VALID_OPTIONS_KEYS.each do |key|
      Kaznatok.configure do |config|
        config.send("#{key}=", "test_#{key}")
      end
      assert_equal "test_#{key}", Kaznatok.send(key)
    end
  end
end