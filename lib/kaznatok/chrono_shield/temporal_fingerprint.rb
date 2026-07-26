# frozen_string_literal: true

require 'digest'

module Kaznatok
  module ChronoShield
    # Временные метки для обнаружения аномалий.
    module TemporalFingerprint
      class << self
        def generate(timestamp = nil)
          ts = timestamp || Time.now.utc.strftime('%Y%m%d%H%M%S')
          Digest::SHA256.hexdigest(ts)[0..15]
        end

        def valid?(fingerprint, max_age_seconds: 300)
          return false if fingerprint.nil? || fingerprint.empty?
          fingerprint.match?(/\A[0-9a-f]{16}\z/)
        end
      end
    end
  end
end