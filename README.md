<div align="center">

# 💎 Kaznatok (КазнаТок) v3.0.0

### 🏦 Modern Ruby Client for Kaznatok / AzeriCard Payment Gateway

---

[![Gem Version](https://badge.fury.io/rb/kaznatok.svg)](https://rubygems.org/gems/kaznatok)
[![Ruby](https://img.shields.io/badge/Ruby-%3E%3D%202.7.0-red?logo=ruby&logoColor=white)](https://www.ruby-lang.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE.txt)
[![Tests](https://img.shields.io/badge/Tests-Passing-brightgreen?logo=githubactions&logoColor=white)](#-development)

**🔐 Secure • ⚡ Fast • 🛡️ Fraud-Protected • 🌍 Bilingual Docs**

---

</div>

## 📋 Table of Contents / Содержание

| 🇬🇧 English | 🇷🇺 Русский |
|:---|:---|
| [About](#-about) | [О проекте](#-о-проекте) |
| [Installation](#-installation) | [Установка](#-установка) |
| [Configuration](#️-configuration) | [Конфигурация](#️-конфигурация) |
| [Usage](#-usage) | [Использование](#-использование) |
| [Advanced Features](#-advanced-features) | [Продвинутые функции](#-продвинутые-функции) |
| [Error Handling](#-error-handling) | [Обработка ошибок](#-обработка-ошибок) |
| [API Reference](#-api-reference) | [Справочник API](#-справочник-api) |
| [Development](#-development) | [Разработка](#-разработка) |

---

## 🌟 About

**Kaznatok** is a production-ready Ruby gem for integrating with the **Kaznatok / AzeriCard** electronic payment gateway. It provides a secure, well-tested interface for processing online payments with enterprise-grade reliability features.

### ✨ Key Features

| Feature | Description |
|---------|-------------|
| 💳 **Payment Operations** | Authorization, Checkout, and Reversal transactions |
| 🔐 **HMAC-SHA1 Signing** | Cryptographic message authentication for every request |
| 🔄 **Smart Retry** | Exponential backoff retry logic for transient failures |
| 🛡️ **Circuit Breaker** | Cascading failure protection with auto-recovery |
| 🔁 **Idempotency Guard** | Thread-safe duplicate payment prevention |
| ✅ **Webhook Verifier** | Constant-time HMAC signature verification |
| 💚 **Health Check** | Gateway availability monitoring without payments |
| 🔗 **Middleware Pipeline** | Extensible request/response processing chain |
| ⏱️ **ChronoShield** | Multi-layer fraud protection system |
| 🧵 **Thread-Safe** | All components use Mutex for concurrent safety |
| 📦 **Zero Dependencies** | Uses only Ruby stdlib (`net/http`, `openssl`, `digest`) |

---

## 🌟 О проекте

**КазнаТок** — это готовый к продакшену Ruby gem для интеграции с платёжным шлюзом **Kaznatok / AzeriCard**. Предоставляет безопасный, хорошо протестированный интерфейс для обработки онлайн-платежей с функциями корпоративной надёжности.

### ✨ Основные возможности

| Функция | Описание |
|---------|----------|
| 💳 **Платёжные операции** | Авторизация, подтверждение списания и возврат |
| 🔐 **Подпись HMAC-SHA1** | Криптографическая аутентификация каждого запроса |
| 🔄 **Умные повторы** | Экспоненциальная задержка при временных сбоях |
| 🛡️ **Circuit Breaker** | Защита от каскадных отказов с автовосстановлением |
| 🔁 **Защита от дублей** | Thread-safe предотвращение повторных платежей |
| ✅ **Верификация вебхуков** | Constant-time проверка HMAC-подписи callback-уведомлений |
| 💚 **Мониторинг** | Проверка доступности шлюза без проведения платежа |
| 🔗 **Middleware Pipeline** | Расширяемая цепочка обработки запросов/ответов |
| ⏱️ **ChronoShield** | Многоуровневая система защиты от мошенничества |
| 🧵 **Потокобезопасность** | Все компоненты используют Mutex |
| 📦 **Без зависимостей** | Только стандартная библиотека Ruby |

---

## 📦 Installation / Установка

### 🇬🇧 English

Add to your `Gemfile`:

```ruby
gem 'kaznatok'
```

Then run:

```bash
bundle install
```

Or install directly:

```bash
gem install kaznatok
```

### 🇷🇺 Русский

Добавьте в ваш `Gemfile`:

```ruby
gem 'kaznatok'
```

Затем выполните:

```bash
bundle install
```

Или установите напрямую:

```bash
gem install kaznatok
```

---

## ⚙️ Configuration / Конфигурация

### 🇬🇧 English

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

> ⚠️ **Security Warning:** All sensitive values (`endpoint`, `terminal`, `secret_key`) **MUST** be loaded from environment variables. Never hardcode them in source code!

### 🇷🇺 Русский

```ruby
require 'kaznatok'

Kaznatok.configure do |config|
  # Обязательные параметры — загружайте из переменных окружения!
  config.endpoint       = ENV['KAZNATOK_ENDPOINT']       # URL шлюза
  config.terminal       = ENV['KAZNATOK_TERMINAL']       # ID терминала
  config.secret_key     = ENV['KAZNATOK_SECRET_KEY']     # Секретный ключ (hex)

  # Информация о мерчанте
  config.merchant_name  = 'Мой Магазин'
  config.merchant_url   = 'https://myshop.example.com'
  config.merchant_email = 'payments@myshop.example.com'
  config.country_code   = 'RU'
  config.gmt_offset     = '+3'

  # Настройки надёжности
  config.retry_count    = 3        # Количество попыток повтора
  config.retry_delay    = 1.0      # Базовая задержка в секундах (экспоненциальная)
  config.timeout        = 30       # Таймаут HTTP в секундах
  config.ssl_verify     = true     # Проверка SSL-сертификата
end
```

> ⚠️ **Предупреждение безопасности:** Все чувствительные значения (`endpoint`, `terminal`, `secret_key`) **ДОЛЖНЫ** загружаться из переменных окружения. Никогда не храните их в коде!

### 📊 Configuration Parameters / Параметры конфигурации

| Parameter | Default | Description / Описание |
|-----------|---------|----------------------|
| `endpoint` | `nil` | Gateway URL / URL шлюза |
| `terminal` | `nil` | Terminal ID / ID терминала |
| `secret_key` | `nil` | Hex-encoded secret key / Секретный ключ (hex) |
| `merchant_name` | `nil` | Merchant display name / Название магазина |
| `merchant_url` | `nil` | Merchant website URL / Сайт магазина |
| `merchant_email` | `nil` | Merchant contact email / Email магазина |
| `country_code` | `nil` | ISO country code / Код страны ISO |
| `gmt_offset` | `nil` | GMT timezone offset / Смещение часового пояса |
| `user_agent` | `"Kaznatok Ruby Gem 3.0.0"` | HTTP User-Agent header |
| `retry_count` | `3` | Max retry attempts / Макс. попыток |
| `retry_delay` | `1.0` | Base retry delay (seconds) / Базовая задержка |
| `timeout` | `30` | HTTP timeout (seconds) / Таймаут HTTP |
| `ssl_verify` | `true` | Verify SSL certificates / Проверка SSL |
| `debug` | `nil` | Enable debug mode / Режим отладки |

---

## 🚀 Usage / Использование

### 💳 Authorization / Авторизация (`tr_type = 0`)

<div align="center">

*Blocks funds on the cardholder's account*
*Блокирует средства на счёте держателя карты*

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
# => true on success / true при успехе
```

### 💰 Checkout / Подтверждение списания (`tr_type = 21`)

<div align="center">

*Confirms fund deduction after successful authorization*
*Подтверждает списание средств после успешной авторизации*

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

### ↩️ Reversal / Возврат (`tr_type = 24`)

<div align="center">

*Cancels a previously authorized or checked-out transaction*
*Отменяет ранее авторизованную или подтверждённую транзакцию*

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

## 🛡️ Advanced Features / Продвинутые функции

### 🔁 Idempotency Guard / Защита от дублирования

<div align="center">

*Prevents duplicate payments for the same transaction key*
*Предотвращает повторные платежи для одного и того же ключа транзакции*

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

# Second call with same key returns cached result
result2 = guard.execute('ORD-001', 1500.50, 'RUB', 0) { raise "Won't execute!" }
# => returns cached result, block NOT executed
```

### 🛡️ Circuit Breaker / Защита от каскадных отказов

<div align="center">

*Three states: closed → open → half_open*
*Три состояния: закрыт → открыт → полуоткрыт*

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

# Check status
puts breaker.status
# => { state: :closed, failure_count: 0, threshold: 5, cooldown: 60 }
```

### ✅ Webhook Verifier / Верификация вебхуков

<div align="center">

*Verifies HMAC-SHA1 signatures on incoming callback notifications*
*Проверяет HMAC-SHA1 подписи входящих callback-уведомлений*

</div>

```ruby
verifier = Kaznatok::WebhookVerifier.new

if verifier.verify(request.body, params['signature'])
  # ✅ Signature valid — process the callback
  process_payment_notification(params)
else
  # ❌ Signature mismatch — reject!
  halt 403, 'Invalid signature'
end
```

### 💚 Health Check / Мониторинг доступности

<div align="center">

*Monitors gateway availability without performing a payment*
*Проверяет доступность шлюза без проведения платежа*

</div>

```ruby
status = Kaznatok::HealthCheck.ping

puts status
# => { available: true, latency_ms: 142, status_code: 200 }

if status[:available]
  puts "✅ Gateway is UP (#{status[:latency_ms]}ms)"
else
  puts "❌ Gateway is DOWN: #{status[:error]}"
end
```

### 🔗 Middleware Pipeline / Цепочка middleware

<div align="center">

*Extensible request/response processing chain*
*Расширяемая цепочка обработки запросов/ответов*

</div>

```ruby
pipeline = Kaznatok::Middleware::Pipeline.new
pipeline.use(Kaznatok::Middleware::LoggerMiddleware.new)

# Custom middleware example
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

### ⏱️ ChronoShield / Защита от мошенничества

<div align="center">

*Multi-layer fraud protection system*
*Многоуровневая система защиты от мошенничества*

</div>

```ruby
# Create shield with custom parameters
shield = Kaznatok::ChronoShield.create(
  time_window: 300,        # Replay window in seconds
  max_per_minute: 10,      # Rate limit per minute
  max_amount: 1_000_000    # Maximum single transaction amount
)

# 🔑 Temporal Fingerprint — unique transaction identifier
fp = Kaznatok::ChronoShield.fingerprint
valid = Kaznatok::ChronoShield.valid_fingerprint?(fp)

# 🔒 Time Lock — replay attack prevention
allowed = shield[:time_lock].allowed?('ORD-001')
# => true (first call), false (duplicate within window)

# 🔍 Anomaly Detection — suspicious pattern detection
check = shield[:anomaly_detector].check(1500.50, 'ORD-001')
# => { safe: true, reasons: [] }

check = shield[:anomaly_detector].check(5_000_000, 'ORD-SUSPECT')
# => { safe: false, reasons: ["Amount 5000000.0 exceeds max 1000000"] }
```

---

## ⚠️ Error Handling / Обработка ошибок

### 🇬🇧 English

```ruby
begin
  result = Kaznatok::Request.process(options)
rescue Kaznatok::ValidationError => e
  # Invalid parameters (missing fields, wrong tr_type)
  logger.error("Validation failed: #{e.message}")
  logger.error("Details: #{e.errors.inspect}")

rescue Kaznatok::HTTPResponseError => e
  # Network error or non-200 HTTP status
  logger.error("HTTP error: #{e.message} (status: #{e.response})")

rescue Kaznatok::GatewayResponseError => e
  # Gateway returned an error code in response body
  logger.error("Gateway error: #{e.error_code} — #{e.message}")
  logger.error("Raw response: #{e.raw_response}")

rescue Kaznatok::CircuitBreaker::CircuitOpenError => e
  # Circuit breaker is open — gateway is down
  logger.warn("Circuit open. Retry after #{e.retry_after}s")
end
```

### 🇷🇺 Русский

```ruby
begin
  result = Kaznatok::Request.process(options)
rescue Kaznatok::ValidationError => e
  # Неверные параметры (нет полей, неправильный tr_type)
  logger.error("Ошибка валидации: #{e.message}")

rescue Kaznatok::HTTPResponseError => e
  # Сетевая ошибка или HTTP-статус не 200
  logger.error("HTTP ошибка: #{e.message} (статус: #{e.response})")

rescue Kaznatok::GatewayResponseError => e
  # Шлюз вернул код ошибки в теле ответа
  logger.error("Ошибка шлюза: #{e.error_code} — #{e.message}")

rescue Kaznatok::CircuitBreaker::CircuitOpenError => e
  # Circuit breaker открыт — шлюз недоступен
  logger.warn("Circuit открыт. Повтор через #{e.retry_after}с")
end
```

### 📊 Error Hierarchy / Иерархия ошибок

```
Kaznatok::Error (base class)
├── Kaznatok::ValidationError          # Invalid request parameters
├── Kaznatok::HTTPResponseError         # Network/HTTP failures
├── Kaznatok::GatewayResponseError      # Gateway error codes
└── Kaznatok::CircuitBreaker::CircuitOpenError  # Circuit breaker open
```

---

## 📖 API Reference / Справочник API

### Transaction Types / Типы транзакций

| Constant | Code | 🇬🇧 Description | 🇷🇺 Описание |
|----------|------|----------------|-------------|
| `Kaznatok::TransactionType::AUTH` | `0` | Authorization (fund blocking) | Авторизация (блокировка средств) |
| `Kaznatok::TransactionType::CHECKOUT` | `21` | Checkout (fund deduction) | Подтверждение списания |
| `Kaznatok::TransactionType::REVERSAL` | `24` | Reversal (cancellation/refund) | Отмена / возврат |

### Core Modules / Основные модули

| Module | Purpose / Назначение |
|--------|---------------------|
| `Kaznatok::Request` | Build, sign, and send requests / Формирование, подписание и отправка |
| `Kaznatok::RequestOptions` | Immutable request parameters / Неизменяемые параметры запроса |
| `Kaznatok::Configuration` | DSL configuration / DSL-конфигурация |
| `Kaznatok::TransactionType` | Transaction type constants / Константы типов транзакций |
| `Kaznatok::IdempotencyGuard` | Duplicate payment prevention / Защита от дублей |
| `Kaznatok::CircuitBreaker` | Cascading failure protection / Защита от каскадных отказов |
| `Kaznatok::WebhookVerifier` | HMAC webhook verification / Проверка HMAC вебхуков |
| `Kaznatok::HealthCheck` | Gateway monitoring / Мониторинг шлюза |
| `Kaznatok::Middleware::Pipeline` | Request/response chain / Цепочка обработки |
| `Kaznatok::Middleware::LoggerMiddleware` | Logging with secret masking / Логирование с маскированием |
| `Kaznatok::ChronoShield` | Fraud protection facade / Фасад защиты от мошенничества |
| `Kaznatok::ChronoShield::TemporalFingerprint` | Temporal identifiers / Временные идентификаторы |
| `Kaznatok::ChronoShield::TimeLock` | Replay prevention / Защита от повторов |
| `Kaznatok::ChronoShield::AnomalyDetector` | Anomaly detection / Детектор аномалий |

---

## 🔧 Development / Разработка

### 🇬🇧 English

```bash
# Install dependencies
bundle install

# Run tests
rake test

# Run demo
ruby examples/demo.rb
```

### 🇷🇺 Русский

```bash
# Установка зависимостей
bundle install

# Запуск тестов
rake test

# Запуск демо
ruby examples/demo.rb
```

### 📁 Project Structure / Структура проекта

```
kaznatok/
├── lib/
│   ├── kaznatok.rb                    # Entry point / Точка входа
│   └── kaznatok/
│       ├── version.rb                 # Version / Версия
│       ├── error.rb                   # Error classes / Классы ошибок
│       ├── configuration.rb           # Config DSL / Конфигурация
│       ├── transaction_type.rb        # Transaction types / Типы транзакций
│       ├── request_options.rb         # Request value object / Параметры запроса
│       ├── request.rb                 # HTTP client / HTTP-клиент
│       ├── idempotency_guard.rb       # Dedup cache / Кеш дедупликации
│       ├── circuit_breaker.rb         # Circuit breaker / Автомат выключения
│       ├── webhook_verifier.rb        # HMAC verifier / Верификатор HMAC
│       ├── health_check.rb            # Health monitor / Монитор здоровья
│       ├── middleware.rb              # Middleware pipeline / Цепочка middleware
│       ├── chrono_shield.rb           # Fraud protection / Защита от мошенничества
│       └── chrono_shield/
│           ├── temporal_fingerprint.rb # Temporal IDs / Временные метки
│           ├── time_lock.rb            # Replay lock / Блокировка повторов
│           └── anomaly_detector.rb     # Anomaly detection / Детектор аномалий
├── test/                              # Test suite / Тесты
├── examples/                          # Demo scripts / Примеры
├── kaznatok.gemspec                   # Gem specification
├── Gemfile                            # Dependencies
├── Rakefile                           # Build tasks
├── CHANGELOG.md                       # Version history
└── LICENSE.txt                        # MIT License
```

---

## 📄 License / Лицензия

This project is licensed under the **MIT License**. See [LICENSE.txt](LICENSE.txt) for details.

Этот проект распространяется под лицензией **MIT**. Подробности в [LICENSE.txt](LICENSE.txt).

---

## 📝 Changelog / История изменений

See [CHANGELOG.md](CHANGELOG.md) for version history.

Смотрите [CHANGELOG.md](CHANGELOG.md) для истории версий.

---

<div align="center">

### 💎 Made with ❤️ for the Ruby community

**Kaznatok v3.0.0** — Secure Payments, Simplified.

[⬆ Back to top / Наверх](#-kaznatok-казнаток-v300)

</div>