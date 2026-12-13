<img src="./assets/banner.svg" width="100%" alt="kaznatok">

**English** · [Русский](README.md) · [Azərbaycan](README_AZ.md)

<div align="center">

# 💎 Kaznatok (КазнаТок) v3.0.0

### 🏦 A modern Ruby client for the Kaznatok payment gateway

---

[![Gem Version](https://badge.fury.io/rb/kaznatok.svg)](https://rubygems.org/gems/kaznatok)
[![Ruby](https://img.shields.io/badge/Ruby-%3E%3D%202.7.0-red?logo=ruby&logoColor=white)](https://www.ruby-lang.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE.txt)
[![Tests](https://img.shields.io/badge/Tests-Passing-brightgreen?logo=githubactions&logoColor=white)](#-development)

**🔐 Security • ⚡ Speed • 🛡️ Fraud protection • 🌍 Bilingual documentation**

---

</div>

## 📋 Contents

- [About](#-about)
- [Installation](#-installation)
- [Configuration](#️-configuration)
- [Usage](#-usage)
- [Advanced features](#️-advanced-features)
- [Error handling](#️-error-handling)
- [API reference](#-api-reference)
- [Development](#-development)
- [License](#-license)
- [Changelog](#-changelog)
- [Contributing](#-contributing)
- [Security](#-security)

---

## 🌟 About

**Kaznatok** is a production-ready Ruby gem for integrating with the **Kaznatok (КазнаТок)** payment gateway. It gives you a secure, well-tested interface for online payments, with enterprise-grade reliability.

### ✨ Key features

| Feature | Description |
|---------|-------------|
| 💳 **Payment operations** | Authorization, checkout, and reversal |
| 🔐 **HMAC-SHA1 signing** | Cryptographic authentication of every request |
| 🔄 **Smart retry** | Exponential backoff on transient failures |
| 🛡️ **Circuit Breaker** | Protection from cascading failures, with automatic recovery |
| 🔁 **Idempotency Guard** | Thread-safe prevention of repeat payments |
| ✅ **Webhook verification** | Constant-time HMAC checks of callback notifications |
| 💚 **Health check** | Gateway availability check that does not run a payment |
| 🔗 **Middleware pipeline** | Extensible chain for requests and responses |
| ⏱️ **ChronoShield** | Multi-layer fraud protection |
| 🧵 **Thread safety** | Every component uses a Mutex |
| 📦 **No dependencies** | Ruby standard library only (`net/http`, `openssl`, `digest`) |

---

## 📦 Installation

Add this to your `Gemfile`:

```ruby
gem 'kaznatok'
```

Then run:

```bash
bundle install
```

Or install it directly:

```bash
gem install kaznatok
```

---

## ⚙️ Configuration

```ruby
require 'kaznatok'

Kaznatok.configure do |config|
  # Required — load from environment variables!
  config.endpoint       = ENV['KAZNATOK_ENDPOINT']       # Gateway URL
  config.terminal       = ENV['KAZNATOK_TERMINAL']       # Terminal ID
  config.secret_key     = ENV['KAZNATOK_SECRET_KEY']     # Hex-encoded secret key

  # Merchant information
  config.merchant_name  = 'My Shop'
  config.merchant_url   = 'https://myshop.example.com'
  config.merchant_email = 'payments@myshop.example.com'
  config.country_code   = 'RU'
  config.gmt_offset     = '+3'

  # Reliability settings
  config.retry_count    = 3        # Number of retry attempts
  config.retry_delay    = 1.0      # Base delay in seconds (exponential backoff)
  config.timeout        = 30       # HTTP timeout in seconds
  config.ssl_verify     = true     # SSL certificate verification
end
```

> ⚠️ **Security warning:** Every sensitive value (`endpoint`, `terminal`, `secret_key`) **MUST** be loaded from environment variables. Never hardcode them.

### 📊 Configuration parameters

| Parameter | Default | Description |
|----------|-------------|----------------------|
| `endpoint` | `nil` | Gateway URL |
| `terminal` | `nil` | Terminal ID |
| `secret_key` | `nil` | Hex-encoded secret key |
| `merchant_name` | `nil` | Merchant display name |
| `merchant_url` | `nil` | Merchant website URL |
| `merchant_email` | `nil` | Merchant contact email |
| `country_code` | `nil` | ISO country code |
| `gmt_offset` | `nil` | GMT timezone offset |
| `user_agent` | `"Kaznatok Ruby Gem 3.0.0"` | HTTP User-Agent header |
| `retry_count` | `3` | Max retry attempts |
| `retry_delay` | `1.0` | Base retry delay (seconds) |
| `timeout` | `30` | HTTP timeout (seconds) |
| `ssl_verify` | `true` | Verify SSL certificates |
| `debug` | `nil` | Enable debug mode |

---

## 🚀 Usage

### 💳 Authorization (`tr_type = 0`)

<div align="center">

*Places a hold on the cardholder's funds*

</div>

```ruby
options = Kaznatok::Request.options_for_request(
  amount:   1500.50,
  currency: 'RUB',
  order:    'ORD-20260726-001',
  tr_type:  Kaznatok::TransactionType::AUTH,
  desc:     'Order #ORD-20260726-001',
  backref:  'https://myshop.example.com/callback'
)

result = Kaznatok::Request.process(options)
# => true on success
```

### 💰 Checkout (`tr_type = 21`)

<div align="center">

*Confirms the debit after a successful authorization*

</div>

```ruby
options = Kaznatok::Request.options_for_request(
  amount:   1500.50,
  currency: 'RUB',
  order:    'ORD-20260726-001',
  tr_type:  Kaznatok::TransactionType::CHECKOUT,
  rrn:      '123456789012',      # Retrieval Reference Number
  intref:   'ABCDEF123456'       # Internal Reference Number
)

result = Kaznatok::Request.process(options)
```

### ↩️ Reversal (`tr_type = 24`)

<div align="center">

*Cancels a transaction that was authorized or captured earlier*

</div>

```ruby
options = Kaznatok::Request.options_for_request(
  amount:   1500.50,
  currency: 'RUB',
  order:    'ORD-20260726-001',
  tr_type:  Kaznatok::TransactionType::REVERSAL,
  rrn:      '123456789012',
  intref:   'ABCDEF123456'
)

result = Kaznatok::Request.process(options)
```

---

## 🛡️ Advanced features

### 🔁 Idempotency Guard

<div align="center">

*Stops a repeat payment for the same transaction key*

</div>

```ruby
guard = Kaznatok::IdempotencyGuard.new(ttl: 300) # 5 minutes TTL

result = guard.execute('ORD-001', 1500.50, 'RUB', 0) do
  options = Kaznatok::Request.options_for_request(
    amount: 1500.50, currency: 'RUB', order: 'ORD-001',
    tr_type: Kaznatok::TransactionType::AUTH,
    desc: 'Order', backref: 'https://example.com/callback'
  )
  Kaznatok::Request.process(options)
end

# A second call with the same key returns the cached result
result2 = guard.execute('ORD-001', 1500.50, 'RUB', 0) { raise "Не выполнится!" }
# => returns the cached result, the block does NOT run
```

### 🛡️ Circuit Breaker

<div align="center">

*Three states: closed → open → half-open*

</div>

```ruby
breaker = Kaznatok::CircuitBreaker.new(threshold: 5, cooldown: 60)

begin
  result = breaker.execute do
    Kaznatok::Request.process(options)
  end
rescue Kaznatok::CircuitBreaker::CircuitOpenError => e
  puts "⚠️ Gateway unavailable. Retry after #{e.retry_after.round(1)}s"
end

# Status check
puts breaker.status
# => { state: :closed, failure_count: 0, threshold: 5, cooldown: 60 }
```

### ✅ Webhook verification

<div align="center">

*Checks the HMAC-SHA1 signature on incoming callback notifications*

</div>

```ruby
verifier = Kaznatok::WebhookVerifier.new

if verifier.verify(request.body, params['signature'])
  # Signature is valid — handle the callback
  process_payment_notification(params)
else
  # Signature does not match — reject it
  halt 403, 'Invalid signature'
end
```

### 💚 Availability monitoring

<div align="center">

*Checks that the gateway is up without running a payment*

</div>

```ruby
status = Kaznatok::HealthCheck.ping

puts status
# => { available: true, latency_ms: 142, status_code: 200 }

if status[:available]
  puts "✅ Gateway is available (#{status[:latency_ms]}ms)"
else
  puts "❌ Gateway is unavailable: #{status[:error]}"
end
```

### 🔗 Middleware chain

<div align="center">

*An extensible chain for processing requests and responses*

</div>

```ruby
pipeline = Kaznatok::Middleware::Pipeline.new
pipeline.use(Kaznatok::Middleware::LoggerMiddleware.new)

# Example of custom middleware
class MetricsMiddleware < Kaznatok::Middleware::Base
  def before_request(body)
    @start_time = Time.now
    body
  end

  def after_response(response)
    elapsed = Time.now - @start_time
    Statsd.timing('kaznatok.request', elapsed * 1000)
    response
  end
end

pipeline.use(MetricsMiddleware.new)

body = pipeline.run_before_request(request_body)
response = pipeline.run_after_response(raw_response)
```

### ⏱️ ChronoShield — fraud protection

<div align="center">

*Multi-layer fraud protection*

</div>

```ruby
# Build a shield with your own parameters
shield = Kaznatok::ChronoShield.create(
  time_window: 300,        # Repeat-protection window, in seconds
  max_per_minute: 10,      # Request limit per minute
  max_amount: 1_000_000    # Maximum amount of one transaction
)

# Temporal Fingerprint — a unique transaction identifier
fp = Kaznatok::ChronoShield.fingerprint
valid = Kaznatok::ChronoShield.valid_fingerprint?(fp)

# Time Lock — protection against replay
allowed = shield[:time_lock].allowed?('ORD-001')
# => true (first call), false (a repeat inside the window)

# Anomaly Detector — suspicious patterns
check = shield[:anomaly_detector].check(1500.50, 'ORD-001')
# => { safe: true, reasons: [] }

check = shield[:anomaly_detector].check(5_000_000, 'ORD-SUSPECT')
# => { safe: false, reasons: ["Сумма 5000000.0 превышает максимум 1000000"] }
```

---

## ⚠️ Error handling

```ruby
begin
  result = Kaznatok::Request.process(options)
rescue Kaznatok::ValidationError => e
  # Bad parameters (missing fields, wrong tr_type)
  logger.error("Validation failed: #{e.message}")
  logger.error("Details: #{e.errors.inspect}")

rescue Kaznatok::HTTPResponseError => e
  # Network error, or an HTTP status other than 200
  logger.error("HTTP error: #{e.message} (status: #{e.response})")

rescue Kaznatok::GatewayResponseError => e
  # The gateway returned an error code in the body
  logger.error("Gateway error: #{e.error_code} — #{e.message}")
  logger.error("Raw response: #{e.raw_response}")

rescue Kaznatok::CircuitBreaker::CircuitOpenError => e
  # Circuit breaker is open — the gateway is unavailable
  logger.warn("Circuit open. Retry after #{e.retry_after}s")
end
```

### 📊 Error hierarchy

```
Kaznatok::Error (base class)
├── Kaznatok::ValidationError          # Invalid request parameters
├── Kaznatok::HTTPResponseError         # Network or HTTP failures
├── Kaznatok::GatewayResponseError      # Gateway error codes
└── Kaznatok::CircuitBreaker::CircuitOpenError  # Circuit breaker is open
```

---

## 📖 API reference

### Transaction types

| Constant | Code | Description |
|----------|------|-------------|
| `Kaznatok::TransactionType::AUTH` | `0` | Authorization (fund blocking) |
| `Kaznatok::TransactionType::CHECKOUT` | `21` | Checkout (fund deduction) |
| `Kaznatok::TransactionType::REVERSAL` | `24` | Reversal (cancellation or refund) |

### Core modules

| Module | Purpose |
|--------|---------|
| `Kaznatok::Request` | Build, sign, and send requests |
| `Kaznatok::RequestOptions` | Immutable request parameters |
| `Kaznatok::Configuration` | Configuration DSL |
| `Kaznatok::TransactionType` | Transaction type constants |
| `Kaznatok::IdempotencyGuard` | Duplicate-payment protection |
| `Kaznatok::CircuitBreaker` | Cascading-failure protection |
| `Kaznatok::WebhookVerifier` | HMAC webhook verification |
| `Kaznatok::HealthCheck` | Gateway monitoring |
| `Kaznatok::Middleware::Pipeline` | Request and response chain |
| `Kaznatok::Middleware::LoggerMiddleware` | Logging with secrets masked |
| `Kaznatok::ChronoShield` | Fraud-protection facade |
| `Kaznatok::ChronoShield::TemporalFingerprint` | Temporal identifiers |
| `Kaznatok::ChronoShield::TimeLock` | Repeat protection |
| `Kaznatok::ChronoShield::AnomalyDetector` | Anomaly detection |

---

## 🔧 Development

```bash
# Install dependencies
bundle install

# Run tests
rake test

# Run the demo
ruby examples/demo.rb
```

### 📁 Project structure

```
kaznatok/
├── lib/
│   ├── kaznatok.rb                    # Entry point
│   └── kaznatok/
│       ├── version.rb                 # Version
│       ├── error.rb                   # Error classes
│       ├── configuration.rb           # Configuration DSL
│       ├── transaction_type.rb        # Transaction types
│       ├── request_options.rb         # Request parameters
│       ├── request.rb                 # HTTP client
│       ├── idempotency_guard.rb       # Deduplication cache
│       ├── circuit_breaker.rb         # Circuit breaker
│       ├── webhook_verifier.rb        # HMAC verifier
│       ├── health_check.rb            # Health monitor
│       ├── middleware.rb              # Middleware pipeline
│       ├── chrono_shield.rb           # Fraud protection
│       └── chrono_shield/
│           ├── temporal_fingerprint.rb # Temporal IDs
│           ├── time_lock.rb            # Replay lock
│           └── anomaly_detector.rb     # Anomaly detector
├── test/                              # Test suite
├── examples/                          # Demo scripts
├── kaznatok.gemspec                   # Gem specification
├── Gemfile                            # Dependencies
├── Rakefile                           # Build tasks
├── CHANGELOG.md                       # Version history
├── LICENSE.txt                        # MIT License
├── CONTRIBUTING.md                    # Contribution guidelines
├── SECURITY.md                        # Security policy
└── CODE_OF_CONDUCT.md                 # Code of conduct
```

---

## 📄 License

This project is released under the **MIT** license. See [LICENSE.txt](LICENSE.txt).

---

## 📝 Changelog

See [CHANGELOG.md](CHANGELOG.md) for the version history.

---

## 🤝 Contributing

Contributions are welcome. Please read [CONTRIBUTING.md](CONTRIBUTING.md) and [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).

---

## 🔒 Security

To report a vulnerability, see [SECURITY.md](SECURITY.md).

---

<div align="center">

### 💎 Made with ❤️ for the Ruby community

**Kaznatok v3.0.0** — Secure payments, simply.

[⬆ Back to top](#-kaznatok-казнаток-v300)

</div>
