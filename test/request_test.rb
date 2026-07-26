# frozen_string_literal: true

require 'minitest/autorun'
require 'webmock/minitest'
require 'kaznatok'

class RequestTest < Minitest::Test
  ENDPOINT = 'https://example.com/cgi-bin/cgi_link'

  def setup
    Kaznatok.endpoint       = ENDPOINT
    Kaznatok.terminal       = '12345678'
    Kaznatok.secret_key     = '1234ABC'
    Kaznatok.merchant_name  = 'Merchant'
    Kaznatok.merchant_email = 'merchant@example.com'
    Kaznatok.merchant_url   = 'https://merchant.example.com'
    Kaznatok.country_code   = 'RU'
    Kaznatok.gmt_offset     = '+3'
    Kaznatok.retry_count    = 0
    Kaznatok.ssl_verify     = true
  end

  def teardown
    Kaznatok.reset
    WebMock.reset!
  end

  # --- hex2bin ---

  def test_hex2bin
    assert_equal 'example hex data', Kaznatok::Request.hex2bin('6578616d706c65206865782064617461')
  end

  def test_hex2bin_empty
    assert_equal '', Kaznatok::Request.hex2bin('')
  end

  # --- generate_mac ---

  def test_generate_mac
    assert_equal '115110f072f734a729ebd0e7b65cfd8662fef682', Kaznatok::Request.generate_mac('text')
  end

  # --- options_for_request validation ---

  def test_options_for_request_missing_required_fields
    error = assert_raises(Kaznatok::ValidationError) do
      Kaznatok::Request.options_for_request({})
    end
    assert_match(/Missing required option/, error.message)
  end

  def test_options_for_request_invalid_tr_type
    error = assert_raises(Kaznatok::ValidationError) do
      Kaznatok::Request.options_for_request(amount: '10', currency: 'RUB', order: '1', tr_type: 99)
    end
    assert_match(/Invalid tr_type/, error.message)
  end

  def test_options_for_request_auth_missing_desc_and_backref
    error = assert_raises(Kaznatok::ValidationError) do
      Kaznatok::Request.options_for_request(amount: '10', currency: 'RUB', order: '1', tr_type: 0)
    end
    assert_match(/Auth.*requires.*desc.*backref/m, error.message)
  end

  def test_options_for_request_checkout_missing_rrn_and_intref
    error = assert_raises(Kaznatok::ValidationError) do
      Kaznatok::Request.options_for_request(amount: '10', currency: 'RUB', order: '1', tr_type: 21)
    end
    assert_match(/Checkout.*requires.*rrn.*intref/m, error.message)
  end

  # --- options_for_request auth (tr_type=0) ---

  def test_options_for_request_auth
    options = {
      amount: '22.5',
      currency: 'RUB',
      order: '453284023',
      tr_type: Kaznatok::TransactionType::AUTH,
      desc: 'Description',
      backref: 'https://shop.example.com'
    }
    opts = Kaznatok::Request.options_for_request(options)

    assert_instance_of Kaznatok::RequestOptions, opts
    assert_equal '22.5', opts.amount
    assert_equal 'RUB', opts.currency
    assert_equal '453284023', opts.order
    assert_equal 0, opts.tr_type
    assert_equal 'Description', opts.desc
    assert_equal 'https://shop.example.com', opts.backref
    assert_nil opts.rrn
    assert_nil opts.intref
    refute_nil opts.nonce
    refute_nil opts.timestamp
    refute_nil opts.text_to_sign

    # Verify text_to_sign is a non-empty string (length_prefixed format)
    assert_kind_of String, opts.text_to_sign
    refute_empty opts.text_to_sign
  end

  # --- options_for_request checkout (tr_type=21) ---

  def test_options_for_request_checkout
    options = {
      amount: '22.5',
      currency: 'RUB',
      order: '453284023',
      tr_type: Kaznatok::TransactionType::CHECKOUT,
      rrn: 'RRN',
      intref: '12345'
    }
    opts = Kaznatok::Request.options_for_request(options)

    assert_instance_of Kaznatok::RequestOptions, opts
    assert_equal 21, opts.tr_type
    assert_equal 'RRN', opts.rrn
    assert_equal '12345', opts.intref
  end

  # --- options_for_request reversal (tr_type=24) ---

  def test_options_for_request_reversal
    options = {
      amount: '50.0',
      currency: 'RUB',
      order: 'ORD-001',
      tr_type: Kaznatok::TransactionType::REVERSAL,
      rrn: 'RRN123',
      intref: 'INT456'
    }
    opts = Kaznatok::Request.options_for_request(options)

    assert_instance_of Kaznatok::RequestOptions, opts
    assert_equal 24, opts.tr_type
    assert_equal 'RRN123', opts.rrn
    assert_equal 'INT456', opts.intref
  end

  # --- amount normalization ---

  def test_amount_normalization_integer
    options = base_auth_options.merge(amount: 100)
    opts = Kaznatok::Request.options_for_request(options)
    assert_equal '100.0', opts.amount
  end

  def test_amount_normalization_float
    options = base_auth_options.merge(amount: 99.9)
    opts = Kaznatok::Request.options_for_request(options)
    assert_equal '99.9', opts.amount
  end

  def test_amount_normalization_string
    options = base_auth_options.merge(amount: '42.50')
    opts = Kaznatok::Request.options_for_request(options)
    assert_equal '42.5', opts.amount
  end

  # --- custom nonce and timestamp ---

  def test_custom_nonce_and_timestamp
    options = base_auth_options.merge(nonce: 'abc123', timestamp: '20260101120000')
    opts = Kaznatok::Request.options_for_request(options)
    assert_equal 'abc123', opts.nonce
    assert_equal '20260101120000', opts.timestamp
  end

  # --- RequestOptions#to_h ---

  def test_request_options_to_h
    opts = Kaznatok::Request.options_for_request(base_auth_options)
    hash = opts.to_h

    assert_kind_of Hash, hash
    assert_equal '22.5', hash[:amount]
    assert_equal 'RUB', hash[:currency]
  end

  # --- TransactionType ---

  def test_transaction_type_constants
    assert_equal 0, Kaznatok::TransactionType::AUTH
    assert_equal 21, Kaznatok::TransactionType::CHECKOUT
    assert_equal 24, Kaznatok::TransactionType::REVERSAL
  end

  def test_transaction_type_labels
    assert_equal 'Authorization', Kaznatok::TransactionType.label(0)
    assert_equal 'Checkout', Kaznatok::TransactionType.label(21)
    assert_equal 'Reversal', Kaznatok::TransactionType.label(24)
    assert_equal 'Unknown(99)', Kaznatok::TransactionType.label(99)
  end

  def test_transaction_type_valid
    assert Kaznatok::TransactionType.valid?(0)
    assert Kaznatok::TransactionType.valid?(21)
    assert Kaznatok::TransactionType.valid?(24)
    refute Kaznatok::TransactionType.valid?(99)
  end

  # --- Error classes ---

  def test_http_response_error_attributes
    err = Kaznatok::HTTPResponseError.new('fail', 500)
    assert_equal 'fail', err.message
    assert_equal 500, err.response
  end

  def test_gateway_response_error_attributes
    err = Kaznatok::GatewayResponseError.new('declined', error_code: '51', raw_response: '51')
    assert_equal 'declined', err.message
    assert_equal '51', err.error_code
    assert_equal '51', err.raw_response
  end

  def test_validation_error_inherits_from_error
    assert Kaznatok::ValidationError.ancestors.include?(Kaznatok::Error)
  end

  # --- process: success ---

  def test_process_success
    stub_request(:post, ENDPOINT).to_return(body: '0', status: 200)

    opts = Kaznatok::Request.options_for_request(base_auth_options)
    result = Kaznatok::Request.process(opts)

    assert_equal true, result
    assert_requested(:post, ENDPOINT) do |req|
      req.body.include?('AMOUNT=22.5') &&
        req.body.include?('CURRENCY=RUB') &&
        req.body.include?('ORDER=453284023') &&
        req.body.include?('TRTYPE=0') &&
        req.body.include?('TERMINAL=12345678') &&
        req.body.include?('P_SIGN=')
    end
  end

  # --- process: gateway error response ---

  def test_process_gateway_error
    stub_request(:post, ENDPOINT).to_return(body: '51', status: 200)

    opts = Kaznatok::Request.options_for_request(base_auth_options)
    err = assert_raises(Kaznatok::GatewayResponseError) do
      Kaznatok::Request.process(opts)
    end

    assert_equal '51', err.error_code
    assert_match(/error code: 51/, err.message)
  end

  # --- process: HTTP error ---

  def test_process_http_error
    stub_request(:post, ENDPOINT).to_return(status: 500)

    opts = Kaznatok::Request.options_for_request(base_auth_options)
    err = assert_raises(Kaznatok::HTTPResponseError) do
      Kaznatok::Request.process(opts)
    end

    assert_equal 500, err.response
    assert_match(/status 500/, err.message)
  end

  # --- process: retry on failure ---

  def test_process_retry_on_failure
    Kaznatok.retry_count = 2
    Kaznatok.retry_delay = 0.01

    stub_request(:post, ENDPOINT)
      .to_return(status: 500).times(2)
      .then.to_return(body: '0', status: 200)

    opts = Kaznatok::Request.options_for_request(base_auth_options)
    result = Kaznatok::Request.process(opts)

    assert_equal true, result
    assert_requested(:post, ENDPOINT, times: 3)
  end

  # --- process: sends RRN and INT_REF for checkout ---

  def test_process_checkout_sends_rrn_and_intref
    stub_request(:post, ENDPOINT).to_return(body: '0', status: 200)

    opts = Kaznatok::Request.options_for_request(
      amount: '10.0', currency: 'RUB', order: 'ORD-1',
      tr_type: Kaznatok::TransactionType::CHECKOUT,
      rrn: 'RRN123', intref: 'INT456'
    )
    Kaznatok::Request.process(opts)

    assert_requested(:post, ENDPOINT) do |req|
      req.body.include?('RRN=RRN123') && req.body.include?('INT_REF=INT456')
    end
  end

  private

  def base_auth_options
    {
      amount: '22.5',
      currency: 'RUB',
      order: '453284023',
      tr_type: Kaznatok::TransactionType::AUTH,
      desc: 'Description',
      backref: 'https://shop.example.com'
    }
  end
end