# frozen_string_literal: true

lib = File.expand_path('lib', __dir__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require 'kaznatok/version'

Gem::Specification.new do |spec|
  spec.name          = "kaznatok"
  spec.version       = Kaznatok::VERSION
  spec.authors       = ["Otec999"]
  spec.email         = ["otec999@users.noreply.github.com"]

  spec.summary       = "Modern Ruby interface for Kaznatok/AzeriCard electronic payment system"
  spec.description   = "Provides a secure, well-tested Ruby interface to the Kaznatok (AzeriCard) online payment processing system. Supports authorization, checkout, reversal transactions with HMAC-SHA1 signing, circuit breaker, idempotency guard, webhook verification, and ChronoShield fraud protection."
  spec.homepage      = "https://github.com/Otec999/azericard"
  spec.license       = "MIT"

  spec.required_ruby_version = ">= 2.7.0"

  spec.files         = Dir['lib/**/*', 'LICENSE.txt', 'README.md', 'CHANGELOG.md']
  spec.require_paths = ["lib"]

  spec.add_development_dependency 'rake', '~> 13.0'
  spec.add_development_dependency 'minitest', '~> 5.0'
  spec.add_development_dependency 'webmock', '~> 3.0'
end