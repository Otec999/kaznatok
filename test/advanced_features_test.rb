# frozen_string_literal: true

require 'minitest/autorun'
require 'webmock/minitest'
require 'kaznatok'

class IdempotencyGuardTest < Minitest::Test
  def setup
    @guard = Kaznatok::IdempotencyGuard.new(ttl: 2)
  end

  def test_executes_block_on_first_call
    call_count = 0
    result = @guard.execute('ORD-1', '99.9', 'RUB', 0) do
      call_count += 1
      :success
    end

    assert_equal :success, result
    assert_equal 1, call_count
  end

  def test_returns_cached_result_on_second_call
    call_count = 0
    2.times do
      @guard.execute('ORD-1', '99.9', 'RUB', 0) do
        call_count += 1
        :success
      end
    end

    assert_equal 1, call_count
    assert_equal 1, @guard.size
  end

  def test_different_keys_execute_separately
    results = []
    %w[ORD-1 ORD-2].each do |order|
      results << @guard.execute(order, '99.9', 'RUB', 0) { order }
    end

    assert_equal ['ORD-1', 'ORD-2'], results
    assert_equal 2, @guard.size
  end

  def test_expires_after_ttl
    @guard.execute('ORD-TTL', '99.9', 'RUB', 0) { :first }
    sleep 2.1

    call_count = 0
    @guard.execute('ORD-TTL', '99.9', 'RUB', 0) do
      call_count += 1
      :second
    end

    assert_equal 1, call_count
  end

  def test_clear_removes_all
    @guard.execute('A', '1', 'RUB', 0) { :a }
    @guard.execute('B', '2', 'RUB', 0) { :b }
    @guard.clear!

    assert_equal 0, @guard.size
  end
end

class CircuitBreakerTest < Minitest::Test
  def setup
    @breaker = Kaznatok::CircuitBreaker.new(threshold: 3, cooldown: 1)
  end

  def test_starts_closed
    assert_equal :closed, @breaker.state
  end

  def test_passes_through_on_success
    result = @breaker.execute { :ok }
    assert_equal :ok, result
    assert_equal :closed, @breaker.state
  end

  def test_opens_after_threshold_failures
    3.times do
      begin
        @breaker.execute { raise "fail" }
      rescue RuntimeError
        # expected
      end
    end

    assert_equal :open, @breaker.state
    assert_equal 3, @breaker.failure_count
  end

  def test_raises_circuit_open_error_when_open
    3.times do
      begin
        @breaker.execute { raise "fail" }
      rescue RuntimeError
        # expected
      end
    end

    err = assert_raises(Kaznatok::CircuitBreaker::CircuitOpenError) do
      @breaker.execute { :should_not_run }
    end

    assert_match(/Circuit breaker is OPEN/, err.message)
    assert_kind_of Numeric, err.retry_after
  end

  def test_transitions_to_half_open_after_cooldown
    3.times do
      begin
        @breaker.execute { raise "fail" }
      rescue RuntimeError
        # expected
      end
    end

    sleep 1.1

    result = @breaker.execute { :recovered }
    assert_equal :recovered, result
    assert_equal :closed, @breaker.state
  end

  def test_half_open_failure_reopens
    3.times do
      begin
        @breaker.execute { raise "fail" }
      rescue RuntimeError
        # expected
      end
    end

    sleep 1.1

    begin
      @breaker.execute { raise "still failing" }
    rescue RuntimeError
      # expected
    end

    assert_equal :open, @breaker.state
  end

  def test_success_resets_failure_count
    2.times do
      begin
        @breaker.execute { raise "fail" }
      rescue RuntimeError
        # expected
      end
    end

    @breaker.execute { :ok }

    assert_equal 0, @breaker.failure_count
    assert_equal :closed, @breaker.state
  end

  def test_manual_reset
    3.times do
      begin
        @breaker.execute { raise "fail" }
      rescue RuntimeError
        # expected
      end
    end

    @breaker.reset!

    assert_equal :closed, @breaker.state
    assert_equal 0, @breaker.failure_count
  end

  def test_status_returns_hash
    status = @breaker.status
    assert_kind_of Hash, status
    assert_equal :closed, status[:state]
    assert_equal 0, status[:failure_count]
    assert_equal 3, status[:threshold]
    assert_equal 1, status[:cooldown]
  end
end

class WebhookVerifierTest < Minitest::Test
  SECRET_HEX = '00112233445566778899AABBCCDDEEFF'

  def setup
    Kaznatok.secret_key = SECRET_HEX
    @verifier = Kaznatok::WebhookVerifier.new
  end

  def test_verify_valid_signature
    body = '{"order":"ORD-1","status":"approved"}'
    signature = @verifier.compute_signature(body)

    assert @verifier.verify(body, signature)
  end

  def test_verify_invalid_signature
    body = '{"order":"ORD-1","status":"approved"}'

    refute @verifier.verify(body, 'deadbeef' * 5)
  end

  def test_verify_nil_body
    refute @verifier.verify(nil, 'abc')
  end

  def test_verify_nil_signature
    refute @verifier.verify('body', nil)
  end

  def test_compute_signature_deterministic
    body = 'same body'
    sig1 = @verifier.compute_signature(body)
    sig2 = @verifier.compute_signature(body)

    assert_equal sig1, sig2
    assert_equal 40, sig1.size # SHA1 hex = 40 chars
  end

  def test_custom_secret_key
    custom = Kaznatok::WebhookVerifier.new(secret_key: 'AABBCCDD')
    body = 'test'

    refute_equal @verifier.compute_signature(body), custom.compute_signature(body)
  end
end

class MiddlewarePipelineTest < Minitest::Test
  class TestMiddleware < Kaznatok::Middleware::Base
    attr_reader :before_calls, :after_calls

    def initialize
      @before_calls = []
      @after_calls = []
    end

    def before_request(body)
      @before_calls << body.dup
      body['MODIFIED'] = 'true'
      body
    end

    def after_response(response)
      @after_calls << response
      response
    end
  end

  def setup
    @pipeline = Kaznatok::Middleware::Pipeline.new
  end

  def test_use_adds_middleware
    mw = TestMiddleware.new
    @pipeline.use(mw)

    assert_equal 1, @pipeline.size
  end

  def test_run_before_request_modifies_body
    mw = TestMiddleware.new
    @pipeline.use(mw)

    body = { 'ORDER' => '1' }
    result = @pipeline.run_before_request(body)

    assert_equal 'true', result['MODIFIED']
    assert_equal 1, mw.before_calls.size
  end

  def test_run_after_response_passes_through
    mw = TestMiddleware.new
    @pipeline.use(mw)

    response = :fake_response
    result = @pipeline.run_after_response(response)

    assert_equal :fake_response, result
    assert_equal 1, mw.after_calls.size
  end

  def test_multiple_middlewares_chain
    mw1 = TestMiddleware.new
    mw2 = TestMiddleware.new
    @pipeline.use(mw1)
    @pipeline.use(mw2)

    body = { 'ORDER' => '1' }
    result = @pipeline.run_before_request(body)

    assert_equal 'true', result['MODIFIED']
    assert_equal 1, mw1.before_calls.size
    assert_equal 1, mw2.before_calls.size
  end

  def test_after_response_runs_in_reverse_order
    order = []

    mw1 = Class.new(Kaznatok::Middleware::Base) do
      define_method(:after_response) { |r| order << :mw1; r }
    end.new

    mw2 = Class.new(Kaznatok::Middleware::Base) do
      define_method(:after_response) { |r| order << :mw2; r }
    end.new

    @pipeline.use(mw1)
    @pipeline.use(mw2)
    @pipeline.run_after_response(:resp)

    assert_equal [:mw2, :mw1], order
  end

  def test_clear_removes_all
    @pipeline.use(TestMiddleware.new)
    @pipeline.use(TestMiddleware.new)
    @pipeline.clear!

    assert_equal 0, @pipeline.size
  end
end

class HealthCheckTest < Minitest::Test
  ENDPOINT = 'https://gateway.example.com/cgi-bin/cgi_link'

  def setup
    Kaznatok.endpoint = ENDPOINT
    Kaznatok.ssl_verify = false
    WebMock.reset!
  end

  def teardown
    Kaznatok.reset
    WebMock.reset!
  end

  def test_ping_success
    stub_request(:head, ENDPOINT).to_return(status: 200)

    result = Kaznatok::HealthCheck.ping
    assert result[:available]
    assert_kind_of Integer, result[:latency_ms]
    assert_equal 200, result[:status_code]
    assert_nil result[:error]
  end

  def test_ping_server_error
    stub_request(:head, ENDPOINT).to_return(status: 500)

    result = Kaznatok::HealthCheck.ping
    refute result[:available]
    assert_equal 500, result[:status_code]
  end

  def test_ping_connection_failure
    stub_request(:head, ENDPOINT).to_timeout

    result = Kaznatok::HealthCheck.ping
    refute result[:available]
    refute_nil result[:error]
    refute_empty result[:error]
  end
end