<!--
  ╔═══════════════════════════════════════════════════════════════════════════════╗
  ║                         💎  KAZNATOK  (КАЗНАТОК)  💎                         ║
  ║                   Современный Ruby-клиент платёжного шлюза                    ║
  ╚═══════════════════════════════════════════════════════════════════════════════╝
-->

<div align="center">

<img src="https://img.shields.io/badge/💎_KAZNATOK-v3.0.0-8B0000?style=for-the-badge&logo=ruby&logoColor=white&labelColor=CC0000" alt="Kaznatok v3.0.0" width="420"/>

<br/><br/>

<a href="https://rubygems.org/gems/kaznatok"><img src="https://img.shields.io/gem/v/kaznatok?style=flat-square&logo=rubygems&logoColor=white&label=Gem&color=E9573F" alt="Gem Version"/></a>
<a href="https://www.ruby-lang.org/"><img src="https://img.shields.io/badge/Ruby-≥_2.7.0-CC342D?style=flat-square&logo=ruby&logoColor=white" alt="Ruby"/></a>
<a href="LICENSE.txt"><img src="https://img.shields.io/badge/License-MIT-yellow?style=flat-square&logo=opensourceinitiative&logoColor=white" alt="License"/></a>
<a href="#-разработка"><img src="https://img.shields.io/badge/Tests-Passing-brightgreen?style=flat-square&logo=githubactions&logoColor=white" alt="Tests"/></a>
<a href="#-установка"><img src="https://img.shields.io/badge/Dependencies-Zero-success?style=flat-square&logo=ruby&logoColor=white" alt="Dependencies"/></a>
<a href="https://github.com/Otec999/kaznatok/stargazers"><img src="https://img.shields.io/github/stars/Otec999/kaznatok?style=flat-square&logo=github&logoColor=white&color=f5c542" alt="Stars"/></a>

<br/><br/>

<img src="https://img.shields.io/badge/🔐_Безопасность-HMAC_SHA1-2ea44f?style=for-the-badge&logo=securityscorecard&logoColor=white" alt="Security"/>
<img src="https://img.shields.io/badge/⚡_Скорость-Ноль_зависимостей-blue?style=for-the-badge&logo=fastly&logoColor=white" alt="Speed"/>
<img src="https://img.shields.io/badge/🛡️_Защита-ChronoShield-red?style=for-the-badge&logo=shield&logoColor=white" alt="Fraud Protection"/>
<img src="https://img.shields.io/badge/🌍_Языки-RU_|_EN-8A2BE2?style=for-the-badge&logo=translate&logoColor=white" alt="Languages"/>

<br/><br/>

---

<p align="center">
  <i>Полнофункциональный Ruby gem для безопасной обработки онлайн-платежей<br/>
  через платёжный шлюз <b>КазнаТок</b> с корпоративным уровнем надёжности.<br/><br/>
  <b>Production-ready • Thread-safe • Zero dependencies</b></i>
</p>

---

</div>

<br/>

## 📑 Навигация

<table align="center">
  <tr>
    <td align="center"><a href="#-о-проекте"><b>🌟<br/>О проекте</b></a></td>
    <td align="center"><a href="#-установка"><b>📦<br/>Установка</b></a></td>
    <td align="center"><a href="#️-конфигурация"><b>⚙️<br/>Конфигурация</b></a></td>
    <td align="center"><a href="#-использование"><b>🚀<br/>Использование</b></a></td>
    <td align="center"><a href="#-продвинутые-функции"><b>🛡️<br/>Функции</b></a></td>
    <td align="center"><a href="#-справочник-api"><b>📖<br/>API</b></a></td>
    <td align="center"><a href="#-разработка"><b>🔧<br/>Разработка</b></a></td>
  </tr>
</table>

<br/>

---

## 🌟 О проекте

<table>
<tr>
<td width="50%">

### 🇷🇺 Русский

**КазнаТок** — это готовый к продакшену Ruby gem для интеграции с платёжным шлюзом **Kaznatok (КазнаТок)**. Предоставляет безопасный, хорошо протестированный интерфейс для обработки онлайн-платежей с функциями корпоративной надёжности.

Проект использует **только стандартную библиотеку Ruby** — никаких внешних зависимостей. Все криптографические операции (HMAC-SHA1) выполняются через встроенные модули `openssl` и `digest`.

</td>
<td width="50%">

### 🇬🇧 English

**Kaznatok** is a production-ready Ruby gem for integrating with the **Kaznatok (КазнаТок)** electronic payment gateway. It provides a secure, well-tested interface for processing online payments with enterprise-grade reliability features.

The project uses **only the Ruby standard library** — zero external dependencies. All cryptographic operations (HMAC-SHA1) are performed via built-in `openssl` and `digest` modules.

</td>
</tr>
</table>

<br/>

### ✨ Возможности

<table>
<tr>
<td width="50%">

| | Возможность | Описание |
|:--:|-------------|----------|
| 💳 | **Платёжные операции** | Авторизация, подтверждение списания и возврат средств |
| 🔐 | **HMAC-SHA1 подпись** | Криптографическая аутентификация каждого запроса |
| 🔄 | **Умные повторы** | Экспоненциальная задержка при временных сбоях |
| 🛡️ | **Circuit Breaker** | Защита от каскадных отказов с автовосстановлением |
| 🔁 | **Защита от дублей** | Thread-safe предотвращение повторных платежей |
| ✅ | **Вебхук-верификатор** | Constant-time HMAC проверка callback-уведомлений |

</td>
<td width="50%">

| | Feature | Description |
|:--:|---------|-------------|
| 💳 | **Payment Operations** | Authorization, Checkout, Reversal |
| 🔐 | **HMAC-SHA1 Signing** | Cryptographic authentication per request |
| 🔄 | **Smart Retry** | Exponential backoff for transient failures |
| 🛡️ | **Circuit Breaker** | Cascading failure protection |
| 🔁 | **Idempotency Guard** | Thread-safe duplicate prevention |
| ✅ | **Webhook Verifier** | Constant-time signature verification |

</td>
</tr>
</table>

<table>
<tr>
<td width="50%">

| | Возможность | Описание |
|:--:|-------------|----------|
| 💚 | **Мониторинг** | Проверка доступности шлюза без платежа |
| 🔗 | **Middleware Pipeline** | Расширяемая цепочка запросов/ответов |
| ⏱️ | **ChronoShield** | Многоуровневая антифрод-система |
| 🧵 | **Потокобезопасность** | Все компоненты используют Mutex |
| 📦 | **Без зависимостей** | Только Ruby stdlib |

</td>
<td width="50%">

| | Feature | Description |
|:--:|---------|-------------|
| 💚 | **Health Check** | Gateway monitoring without payment |
| 🔗 | **Middleware Pipeline** | Extensible request/response chain |
| ⏱️ | **ChronoShield** | Multi-layer fraud protection |
| 🧵 | **Thread-Safe** | Mutex in all shared structures |
| 📦 | **Zero Dependencies** | Ruby stdlib only |

</td>
</tr>
</table>

<br/>

---

## 📦 Установка

<div align="center">

<table>
<tr>
<td width="50%" align="center">

### 🇷🇺 Установка

<br/>

```ruby
# Gemfile
gem 'kaznatok'
```

```bash
bundle install
```

```bash
gem install kaznatok
```

</td>
<td width="50%" align="center">

### 🇬🇧 Installation

<br/>

```ruby
# Gemfile
gem 'kaznatok'
```

```bash
bundle install
```

```bash
gem install kaznatok
```

</td>
</tr>
</table>

</div>

<br/>

---

## ⚙️ Конфигурация

<div align="center">

<img src="https://img.shields.io/badge/⚠️_Все_секреты_через_ENV-НИКОГДА_не_хардкодить!-red?style=for-the-badge&logo=securityscorecard&logoColor=white" alt="Security Warning"/>

</div>

<br/>

<table>
<tr>
<td width="50%">

### 🇷🇺 Настройка

```ruby
require 'kaznatok'

Kaznatok.configure do |config|
  # Обязательные параметры — из ENV!
  config.endpoint       = ENV['KAZNATOK_ENDPOINT']
  config.terminal       = ENV['KAZNATOK_TERMINAL']
  config.secret_key     = ENV['KAZNATOK_SECRET_KEY']

  # Информация о мерчанте
  config.merchant_name  = 'Мой Магазин'
  config.merchant_url   = 'https://myshop.example.com'
  config.merchant_email = 'payments@myshop.example.com'
  config.country_code   = 'RU'
  config.gmt_offset     = '+3'

  # Настройки надёжности
  config.retry_count    = 3
  config.retry_delay    = 1.0
  config.timeout        = 30
  config.ssl_verify     = true
end
```

</td>
<td width="50%">

### 🇬🇧 Configuration

```ruby
require 'kaznatok'

Kaznatok.configure do |config|
  # Required — load from ENV!
  config.endpoint       = ENV['KAZNATOK_ENDPOINT']
  config.terminal       = ENV['KAZNATOK_TERMINAL']
  config.secret_key     = ENV['KAZNATOK_SECRET_KEY']

  # Merchant information
  config.merchant_name  = 'My Shop'
  config.merchant_url   = 'https://myshop.example.com'
  config.merchant_email = 'payments@myshop.example.com'
  config.country_code   = 'RU'
  config.gmt_offset     = '+3'

  # Reliability settings
  config.retry_count    = 3
  config.retry_delay    = 1.0
  config.timeout        = 30
  config.ssl_verify     = true
end
```

</td>
</tr>
</table>

<details>
<summary><b>📊 Все параметры конфигурации / All Configuration Parameters</b></summary>

<br/>

| Параметр | По умолчанию | 🇷🇺 Описание | 🇬🇧 Description |
|----------|-------------|-------------|----------------|
| `endpoint` | `nil` | URL шлюза | Gateway URL |
| `terminal` | `nil` | ID терминала | Terminal ID |
| `secret_key` | `nil` | Секретный ключ (hex) | Secret key (hex) |
| `merchant_name` | `nil` | Название магазина | Merchant name |
| `merchant_url` | `nil` | Сайт магазина | Merchant website |
| `merchant_email` | `nil` | Email магазина | Merchant email |
| `country_code` | `nil` | Код страны ISO | ISO country code |
| `gmt_offset` | `nil` | Часовой пояс GMT | GMT offset |
| `retry_count` | `3` | Макс. попыток | Max retries |
| `retry_delay` | `1.0` | Базовая задержка (с) | Base delay (s) |
| `timeout` | `30` | HTTP таймаут (с) | HTTP timeout (s) |
| `ssl_verify` | `true` | Проверка SSL | SSL verification |
| `debug` | `nil` | Режим отладки | Debug mode |

</details>

<br/>

---

## 🚀 Использование

<div align="center">

| Операция | Тип | Код | Назначение |
|:---:|:---:|:---:|---|
| 💳 **Авторизация** | `AUTH` | `0` | Блокировка средств на карте |
| 💰 **Списание** | `CHECKOUT` | `21` | Подтверждение и списание |
| ↩️ **Возврат** | `REVERSAL` | `24` | Отмена транзакции / возврат |

</div>

<br/>

<table>
<tr>
<td width="50%">

### 💳 Авторизация (`tr_type = 0`)

*Блокирует средства на счёте держателя карты*

```ruby
options = Kaznatok::Request.options_for_request(
  amount:   1500.50,
  currency: 'RUB',
  order:    'ORD-20260726-001',
  tr_type:  Kaznatok::TransactionType::AUTH,
  desc:     'Заказ #ORD-20260726-001',
  backref:  'https://myshop.example.com/callback'
)

result = Kaznatok::Request.process(options)
# => true при успехе
```

</td>
<td width="50%">

### 💰 Подтверждение списания (`tr_type = 21`)

*Подтверждает списание после авторизации*

```ruby
options = Kaznatok::Request.options_for_request(
  amount:   1500.50,
  currency: 'RUB',
  order:    'ORD-20260726-001',
  tr_type:  Kaznatok::TransactionType::CHECKOUT,
  rrn:      '123456789012',
  intref:   'ABCDEF123456'
)

result = Kaznatok::Request.process(options)
```

</td>
</tr>
<tr>
<td width="50%">

### ↩️ Возврат (`tr_type = 24`)

*Отменяет ранее проведённую транзакцию*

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

</td>
<td width="50%" align="center" valign="middle">

<br/><br/>

> **🛡️ Все запросы автоматически подписываются HMAC-SHA1**
> 
> **🔄 При сбоях — экспоненциальный backoff до 3 попыток**
>
> **🔁 Каждая транзакция защищена от дублирования**

</td>
</tr>
</table>

<details>
<summary><b>🇬🇧 English Usage Examples</b></summary>

<br/>

```ruby
# Authorization (tr_type = 0)
options = Kaznatok::Request.options_for_request(
  amount: 1500.50, currency: 'RUB', order: 'ORD-20260726-001',
  tr_type: Kaznatok::TransactionType::AUTH,
  desc: 'Order #ORD-20260726-001', backref: 'https://myshop.example.com/callback'
)
Kaznatok::Request.process(options)

# Checkout (tr_type = 21)
options = Kaznatok::Request.options_for_request(
  amount: 1500.50, currency: 'RUB', order: 'ORD-20260726-001',
  tr_type: Kaznatok::TransactionType::CHECKOUT,
  rrn: '123456789012', intref: 'ABCDEF123456'
)
Kaznatok::Request.process(options)

# Reversal (tr_type = 24)
options = Kaznatok::Request.options_for_request(
  amount: 1500.50, currency: 'RUB', order: 'ORD-20260726-001',
  tr_type: Kaznatok::TransactionType::REVERSAL,
  rrn: '123456789012', intref: 'ABCDEF123456'
)
Kaznatok::Request.process(options)
```

</details>

<br/>

---

## 🛡️ Продвинутые функции

<div align="center">

<img src="https://img.shields.io/badge/🔁_Idempotency_Guard-Thread--Safe_Dedup-2ea44f?style=for-the-badge" alt="Idempotency"/>
<img src="https://img.shields.io/badge/🛡️_Circuit_Breaker-Cascading_Failover-red?style=for-the-badge" alt="Circuit Breaker"/>
<img src="https://img.shields.io/badge/✅_Webhook_Verifier-HMAC_Check-blue?style=for-the-badge" alt="Webhook"/>
<img src="https://img.shields.io/badge/⏱️_ChronoShield-Fraud_Protection-purple?style=for-the-badge" alt="ChronoShield"/>

</div>

<br/>

### 🔁 Idempotency Guard — Защита от дублей

> *Предотвращает повторные платежи для одного и того же ключа транзакции*

```ruby
guard = Kaznatok::IdempotencyGuard.new(ttl: 300) # TTL 5 минут

# Первый вызов — выполнит блок
result = guard.execute('ORD-001', 1500.50, 'RUB', 0) do
  options = Kaznatok::Request.options_for_request(
    amount: 1500.50, currency: 'RUB', order: 'ORD-001',
    tr_type: Kaznatok::TransactionType::AUTH,
    desc: 'Заказ', backref: 'https://example.com/callback'
  )
  Kaznatok::Request.process(options)
end

# Второй вызов — вернёт кешированный результат, блок НЕ выполнится!
result2 = guard.execute('ORD-001', 1500.50, 'RUB', 0) { raise "Не вызовется!" }
```

### 🛡️ Circuit Breaker — Защита от каскадных отказов

> *Три состояния: `closed` → `open` → `half_open`*

```ruby
breaker = Kaznatok::CircuitBreaker.new(threshold: 5, cooldown: 60)

begin
  result = breaker.execute { Kaznatok::Request.process(options) }
rescue Kaznatok::CircuitBreaker::CircuitOpenError => e
  puts "⚠️ Шлюз недоступен. Повтор через #{e.retry_after.round(1)}с"
end

# Статус
breaker.status
# => { state: :closed, failure_count: 0, threshold: 5, cooldown: 60 }
```

### ✅ Webhook Verifier — Верификация вебхуков

> *Constant-time HMAC-SHA1 проверка подписи callback-уведомлений*

```ruby
verifier = Kaznatok::WebhookVerifier.new

if verifier.verify(request.body, params['signature'])
  process_payment_notification(params)  # ✅ Подпись верна
else
  halt 403, 'Неверная подпись'          # ❌ Отклоняем
end
```

### 💚 Health Check — Мониторинг доступности

> *Проверка доступности шлюза без проведения платежа*

```ruby
status = Kaznatok::HealthCheck.ping
# => { available: true, latency_ms: 142, status_code: 200 }

puts status[:available] ? "✅ Шлюз доступен (#{status[:latency_ms]}мс)" 
                        : "❌ Шлюз недоступен: #{status[:error]}"
```

### 🔗 Middleware Pipeline — Цепочка обработки

> *Расширяемая цепочка request/response обработки*

```ruby
pipeline = Kaznatok::Middleware::Pipeline.new
pipeline.use(Kaznatok::Middleware::LoggerMiddleware.new)

# Пользовательский middleware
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
```

### ⏱️ ChronoShield — Антифрод-система

> *Многоуровневая защита: Temporal Fingerprint → Time Lock → Anomaly Detector*

```ruby
# Создание щита
shield = Kaznatok::ChronoShield.create(
  time_window: 300,        # Окно защиты от повторов (с)
  max_per_minute: 10,      # Лимит запросов в минуту
  max_amount: 1_000_000    # Макс. сумма одной транзакции
)

# 🔑 Уникальный темпоральный идентификатор
fp = Kaznatok::ChronoShield.fingerprint
Kaznatok::ChronoShield.valid_fingerprint?(fp)  # => true

# 🔒 Защита от replay-атак
shield[:time_lock].allowed?('ORD-001')  # => true / false

# 🔍 Детектор аномалий
shield[:anomaly_detector].check(1500.50, 'ORD-001')
# => { safe: true, reasons: [] }

shield[:anomaly_detector].check(5_000_000, 'ORD-SUSPECT')
# => { safe: false, reasons: ["Сумма превышает максимум"] }
```

<details>
<summary><b>🇬🇧 English Examples</b></summary>

<br/>

```ruby
# Idempotency Guard
guard = Kaznatok::IdempotencyGuard.new(ttl: 300)
result = guard.execute('ORD-001', 1500.50, 'RUB', 0) { Kaznatok::Request.process(options) }
# Second call with same key returns cached result

# Circuit Breaker
breaker = Kaznatok::CircuitBreaker.new(threshold: 5, cooldown: 60)
begin
  result = breaker.execute { Kaznatok::Request.process(options) }
rescue Kaznatok::CircuitBreaker::CircuitOpenError => e
  puts "Gateway unavailable. Retry after #{e.retry_after.round(1)}s"
end

# Webhook Verifier
verifier = Kaznatok::WebhookVerifier.new
verifier.verify(request.body, params['signature'])

# Health Check
Kaznatok::HealthCheck.ping  # => { available: true, latency_ms: 142 }

# ChronoShield
shield = Kaznatok::ChronoShield.create(time_window: 300, max_per_minute: 10, max_amount: 1_000_000)
shield[:anomaly_detector].check(1500.50, 'ORD-001')  # => { safe: true, reasons: [] }
```

</details>

<br/>

---

## ⚠️ Обработка ошибок

<div align="center">

```
Kaznatok::Error
├── Kaznatok::ValidationError          # Неверные параметры запроса
├── Kaznatok::HTTPResponseError         # Сетевые / HTTP ошибки
├── Kaznatok::GatewayResponseError      # Коды ошибок шлюза
└── Kaznatok::CircuitBreaker::CircuitOpenError  # Circuit открыт
```

</div>

<br/>

<table>
<tr>
<td width="50%">

```ruby
# 🇷🇺 Обработка
begin
  result = Kaznatok::Request.process(options)
rescue Kaznatok::ValidationError => e
  logger.error("Ошибка валидации: #{e.message}")
rescue Kaznatok::HTTPResponseError => e
  logger.error("HTTP ошибка: #{e.message}")
rescue Kaznatok::GatewayResponseError => e
  logger.error("Ошибка шлюза: #{e.error_code}")
rescue Kaznatok::CircuitBreaker::CircuitOpenError => e
  logger.warn("Circuit открыт. Повтор через #{e.retry_after}с")
end
```

</td>
<td width="50%">

```ruby
# 🇬🇧 Error Handling
begin
  result = Kaznatok::Request.process(options)
rescue Kaznatok::ValidationError => e
  logger.error("Validation failed: #{e.message}")
rescue Kaznatok::HTTPResponseError => e
  logger.error("HTTP error: #{e.message}")
rescue Kaznatok::GatewayResponseError => e
  logger.error("Gateway error: #{e.error_code}")
rescue Kaznatok::CircuitBreaker::CircuitOpenError => e
  logger.warn("Circuit open. Retry after #{e.retry_after}s")
end
```

</td>
</tr>
</table>

<br/>

---

## 📖 Справочник API

### 🏷️ Типы транзакций

| Константа | Код | 🇷🇺 Описание | 🇬🇧 Description |
|----------|:---:|-------------|----------------|
| `Kaznatok::TransactionType::AUTH` | `0` | Авторизация (блокировка) | Authorization (blocking) |
| `Kaznatok::TransactionType::CHECKOUT` | `21` | Подтверждение списания | Checkout (deduction) |
| `Kaznatok::TransactionType::REVERSAL` | `24` | Отмена / возврат | Reversal (refund) |

### 📦 Основные модули

| Модуль | 🇷🇺 Назначение | 🇬🇧 Purpose |
|--------|---------------|-------------|
| `Kaznatok::Request` | HTTP-клиент с HMAC-подписью | HTTP client with HMAC signing |
| `Kaznatok::RequestOptions` | Value object параметров | Immutable request value object |
| `Kaznatok::Configuration` | DSL-конфигурация | Configuration DSL |
| `Kaznatok::TransactionType` | Константы типов | Transaction type constants |
| `Kaznatok::IdempotencyGuard` | Защита от дублей | Duplicate prevention |
| `Kaznatok::CircuitBreaker` | Защита от каскадных отказов | Cascading failure protection |
| `Kaznatok::WebhookVerifier` | Проверка HMAC вебхуков | HMAC webhook verification |
| `Kaznatok::HealthCheck` | Мониторинг шлюза | Gateway health monitoring |
| `Kaznatok::Middleware::Pipeline` | Цепочка обработки | Request/response pipeline |
| `Kaznatok::Middleware::LoggerMiddleware` | Логирование + маскирование | Logging with secret masking |
| `Kaznatok::ChronoShield` | Фасад антифрод-системы | Fraud protection facade |
| `Kaznatok::ChronoShield::TemporalFingerprint` | Временные идентификаторы | Temporal identifiers |
| `Kaznatok::ChronoShield::TimeLock` | Защита от replay-атак | Replay attack prevention |
| `Kaznatok::ChronoShield::AnomalyDetector` | Детектор аномалий | Anomaly detection |

<br/>

---

## 🔧 Разработка

<table>
<tr>
<td width="50%">

### 🇷🇺 Разработка

```bash
# Установка зависимостей
bundle install

# Запуск всех тестов
rake test

# Запуск конкретного теста
ruby -Ilib:test test/request_test.rb

# Запуск демо
ruby examples/demo.rb
```

</td>
<td width="50%">

### 🇬🇧 Development

```bash
# Install dependencies
bundle install

# Run all tests
rake test

# Run specific test
ruby -Ilib:test test/request_test.rb

# Run demo
ruby examples/demo.rb
```

</td>
</tr>
</table>

<br/>

### 📁 Структура проекта

```
kaznatok/
│
├── 📦 lib/
│   ├── 💎 kaznatok.rb                         # Точка входа / Entry point
│   └── 📁 kaznatok/
│       ├── 🔖 version.rb                       # VERSION = "3.0.0"
│       ├── ⚠️  error.rb                         # Иерархия ошибок / Error hierarchy
│       ├── ⚙️  configuration.rb                 # DSL-конфигурация / Configuration
│       ├── 🏷️  transaction_type.rb              # AUTH=0, CHECKOUT=21, REVERSAL=24
│       ├── 📋 request_options.rb               # Value object параметров
│       ├── 🌐 request.rb                       # HTTP-клиент + HMAC + retry
│       ├── 🔁 idempotency_guard.rb             # Кеш + Mutex дедупликации
│       ├── 🛡️  circuit_breaker.rb               # closed → open → half_open
│       ├── ✅ webhook_verifier.rb              # Constant-time HMAC проверка
│       ├── 💚 health_check.rb                  # Мониторинг без платежа
│       ├── 🔗 middleware.rb                    # Pipeline + Logger
│       ├── ⏱️  chrono_shield.rb                 # Фасад антифрод-системы
│       └── 📁 chrono_shield/
│           ├── 🕐 temporal_fingerprint.rb       # Уникальные временные метки
│           ├── 🔒 time_lock.rb                  # Защита от replay-атак
│           └── 🔍 anomaly_detector.rb           # Детектор аномалий
│
├── 🧪 test/                                     # Тесты / Test suite
│   ├── advanced_features_test.rb
│   ├── chrono_shield_test.rb
│   ├── configuration_test.rb
│   └── request_test.rb
│
├── 📝 examples/demo.rb                          # Демо-скрипт / Demo
├── 💎 kaznatok.gemspec                          # Спецификация гема
├── 📦 Gemfile                                    # Зависимости / Dependencies
├── 🔨 Rakefile                                   # Задачи сборки / Build tasks
├── 📖 README.md                                  # Полное руководство / Full guide
├── 📝 CHANGELOG.md                               # История версий / Version history
├── 🤝 CONTRIBUTING.md                            # Правила участия / Contribution guide
├── 🔒 SECURITY.md                                # Политика безопасности / Security policy
├── 📋 CODE_OF_CONDUCT.md                         # Кодекс поведения / Code of conduct
└── 📄 LICENSE.txt                                # Лицензия MIT / MIT License
```

<br/>

---

## 📊 Статистика проекта

<div align="center">

| Метрика | Значение |
|:---:|:---:|
| 📦 Зависимости | **0** (только Ruby stdlib) |
| 🧪 Тесты | Минitest |
| 🔒 Безопасность | HMAC-SHA1 + Constant-time сравнение |
| 🧵 Потокобезопасность | Mutex на всех разделяемых структурах |
| 📋 Лицензия | MIT |
| 💎 Версия Ruby | ≥ 2.7.0 |
| 🌍 Документация | 🇷🇺 Русский + 🇬🇧 English |

</div>

<br/>

---

## 📄 Лицензия

<div align="center">

```
MIT License • Copyright © 2024–2026 Otec999
```

Полный текст: [LICENSE.txt](LICENSE.txt)

</div>

<br/>

---

## 🔗 Ссылки

<div align="center">

<table>
<tr>
<td align="center"><a href="CHANGELOG.md"><b>📝<br/>История версий</b></a></td>
<td align="center"><a href="CONTRIBUTING.md"><b>🤝<br/>Участие в разработке</b></a></td>
<td align="center"><a href="SECURITY.md"><b>🔒<br/>Безопасность</b></a></td>
<td align="center"><a href="CODE_OF_CONDUCT.md"><b>📋<br/>Кодекс поведения</b></a></td>
<td align="center"><a href="https://rubygems.org/gems/kaznatok"><b>💎<br/>RubyGems</b></a></td>
<td align="center"><a href="https://github.com/Otec999/kaznatok/releases"><b>🏷️<br/>Releases</b></a></td>
</tr>
</table>

</div>

<br/>

---

<div align="center">

<img src="https://img.shields.io/badge/💎_Сделано_с_любовью-для_Ruby_сообщества-CC342D?style=for-the-badge&logo=ruby&logoColor=white" alt="Made with love"/>

<br/><br/>

**Kaznatok v3.0.0** — Безопасные платежи, просто.<br/>
*Secure Payments, Simplified.*

<br/>

[⬆ Наверх](#-kaznatok-казнаток-)

</div>