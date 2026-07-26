# frozen_string_literal: true

module Kaznatok
  # Base error class for all Kaznatok errors.
  class Error < StandardError; end

  # Raised when request options fail validation.
  class ValidationError < Error
    attr_reader :errors

    def initialize(message = nil, errors: [])
      @errors = errors
      super(message || errors.join(', '))
    end
  end

  # Raised when the HTTP response indicates a failure.
  class HTTPResponseError < Error
    attr_reader :response

    def initialize(message, response = nil)
      @response = response
      super(message)
    end
  end

  # Raised when AzeriCard/Kaznatok gateway returns an error in the response body.
  class GatewayResponseError < Error
    attr_reader :error_code, :raw_response

    def initialize(message, error_code: nil, raw_response: nil)
      @error_code = error_code
      @raw_response = raw_response
      super(message)
    end
  end
end