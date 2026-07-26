# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [3.0.0] - 2026-07-26

### Added
- **Kaznatok (КазнаТок)** — полный ребрендинг gem с `azericard` на `kaznatok`
- Все модули перенесены в пространство имён `Kaznatok`
- Новая точка входа `lib/kaznatok.rb`
- Новый gemspec `kaznatok.gemspec`

### Changed
- Пространство имён: `Azericard` → `Kaznatok`
- Валюта по умолчанию в примерах: `AZN` → `RUB`
- Сообщения об ошибках переведены на русский/английский микс
- README полностью переписан для Kaznatok
- Gemfile переключён на `kaznatok.gemspec`

### Deprecated
- Модуль `Azericard` и все файлы `lib/azericard/` устарели и будут удалены в следующей версии

## [2.2.0] - Previous

### Added
- ChronoShield fraud protection system (TemporalFingerprint, TimeLock, AnomalyDetector)
- Circuit Breaker for cascading failure protection
- Idempotency Guard for duplicate payment prevention
- Webhook Verifier with constant-time HMAC comparison
- Health Check endpoint monitoring
- Middleware pipeline for extensible request/response processing
- Comprehensive error hierarchy (ValidationError, HTTPResponseError, GatewayResponseError)

### Changed
- Improved retry logic with exponential backoff
- Thread-safe implementations using Mutex
- Enhanced security: no hardcoded secrets, environment variable enforcement

## [2.0.0] - Previous

### Added
- Modern Ruby interface for AzeriCard payment gateway
- Authorization, Checkout, Reversal transaction support
- HMAC-SHA1 message authentication
- Configurable retry count and delay
- SSL verification toggle
- Request validation with detailed error messages

## [1.0.0] - Initial

### Added
- Basic AzeriCard payment gateway integration