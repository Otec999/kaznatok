# frozen_string_literal: true

module Kaznatok
  # Immutable value object for validated request options.
  # Encapsulates all transaction parameters after validation.
  class RequestOptions
    ATTRS = %i[
      amount currency order tr_type desc backref
      rrn intref merchant_name merchant_email merchant_url
      country_code gmt_offset terminal nonce timestamp text_to_sign
    ].freeze

    attr_reader(*ATTRS)

    def initialize(attrs = {})
      ATTRS.each { |key| instance_variable_set(:"@#{key}", attrs[key]) }
    end

    # Returns a hash representation of all attributes.
    def to_h
      ATTRS.each_with_object({}) { |key, h| h[key] = send(key) }
    end
  end
end