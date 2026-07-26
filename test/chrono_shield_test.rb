# frozen_string_literal: true

require 'minitest/autorun'
require 'kaznatok'

class TemporalFingerprintTest < Minitest::Test
  def test_generate_returns_16_char_hex
    fp = Kaznatok::ChronoShield::TemporalFingerprint.generate
    assert_match(/\A[0-9a-f]{16}\z/, fp)
  end

  def test_generate_with_custom_timestamp
    fp = Kaznatok::ChronoShield::TemporalFingerprint.generate('20260101120000')
    assert_match(/\A[0-9a-f]{16}\z/, fp)
  end

  def test_valid_fingerprint
    fp = Kaznatok::ChronoShield::TemporalFingerprint.generate
    assert Kaznatok::ChronoShield::TemporalFingerprint.valid?(fp)
  end

  def test_invalid_fingerprint_nil
    refute Kaznatok::ChronoShield::TemporalFingerprint.valid?(nil)
  end

  def test_invalid_fingerprint_empty
    refute Kaznatok::ChronoShield::TemporalFingerprint.valid?('')
  end

  def test_invalid_fingerprint_wrong_format
    refute Kaznatok::ChronoShield::TemporalFingerprint.valid?('not-a-hex-string!')
  end
end

class TimeLockTest < Minitest::Test
  def setup
    @lock = Kaznatok::ChronoShield::TimeLock.new(window: 2)
  end

  def test_allowed_on_first_call
    assert @lock.allowed?('key-1')
  end

  def test_blocked_within_window
    @lock.allowed?('key-1')
    refute @lock.allowed?('key-1')
  end

  def test_allowed_after_window_expiry
    @lock = Kaznatok::ChronoShield::TimeLock.new(window: 1)
    @lock.allowed?('key-expire')
    sleep 1.1

    assert @lock.allowed?('key-expire')
  end

  def test_different_keys_independent
    assert @lock.allowed?('key-a')
    assert @lock.allowed?('key-b')
  end

  def test_release_clears_key
    @lock.allowed?('key-release')
    @lock.release!('key-release')

    assert @lock.allowed?('key-release')
  end

  def test_size
    @lock.allowed?('s1')
    @lock.allowed?('s2')

    assert_equal 2, @lock.size
  end

  def test_clear
    @lock.allowed?('c1')
    @lock.allowed?('c2')
    @lock.clear!

    assert_equal 0, @lock.size
  end
end

class AnomalyDetectorTest < Minitest::Test
  def setup
    @detector = Kaznatok::ChronoShield::AnomalyDetector.new(
      max_per_minute: 5,
      max_amount: 10_000
    )
  end

  def test_safe_for_normal_transaction
    result = @detector.check(100, 'ORD-1')

    assert result[:safe]
    assert_empty result[:reasons]
  end

  def test_detects_rate_limit
    6.times { |i| @detector.check(100, "ORD-R-#{i}") }

    result = @detector.check(100, 'ORD-RATE')
    refute result[:safe]
    assert result[:reasons].any? { |r| r.include?('Rate limit') }
  end

  def test_detects_amount_exceeded
    result = @detector.check(50_000, 'ORD-BIG')

    refute result[:safe]
    assert result[:reasons].any? { |r| r.include?('Amount') }
  end

  def test_reset
    3.times { |i| @detector.check(100, "ORD-R-#{i}") }
    @detector.reset!

    result = @detector.check(100, 'ORD-AFTER-RESET')
    assert result[:safe]
  end
end

class ChronoShieldFacadeTest < Minitest::Test
  def test_create
    shield = Kaznatok::ChronoShield.create

    assert_kind_of Hash, shield
    assert_instance_of Kaznatok::ChronoShield::TimeLock, shield[:time_lock]
    assert_instance_of Kaznatok::ChronoShield::AnomalyDetector, shield[:anomaly_detector]
    assert_equal Kaznatok::ChronoShield::TemporalFingerprint, shield[:temporal_fingerprint]
  end

  def test_fingerprint_generation
    fp = Kaznatok::ChronoShield.fingerprint
    assert_match(/\A[0-9a-f]{16}\z/, fp)
  end

  def test_valid_fingerprint_check
    fp = Kaznatok::ChronoShield.fingerprint
    assert Kaznatok::ChronoShield.valid_fingerprint?(fp)
  end

  def test_create_with_custom_params
    shield = Kaznatok::ChronoShield.create(
      time_window: 60,
      max_per_minute: 20,
      max_amount: 500_000
    )

    assert_instance_of Kaznatok::ChronoShield::TimeLock, shield[:time_lock]
    assert_instance_of Kaznatok::ChronoShield::AnomalyDetector, shield[:anomaly_detector]
  end
end