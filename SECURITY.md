# 🔒 Политика безопасности / Security Policy

## 🇷🇺 Русский

### Поддерживаемые версии / Supported Versions

| Версия | Поддержка |
|--------|-----------|
| `3.0.x` | ✅ Активная поддержка |
| `2.x.x` | ❌ Не поддерживается |
| `1.x.x` | ❌ Не поддерживается |

### Сообщение об уязвимости

Если вы обнаружили уязвимость в безопасности **Kaznatok (КазнаТок)**, пожалуйста:

1. **НЕ** создавайте публичный Issue.
2. Отправьте детали на email мейнтейнера.
3. Укажите:
   - Версию гема
   - Описание уязвимости
   - Шаги для воспроизведения
   - Возможные последствия
   - Предлагаемое исправление (если есть)

### Ожидаемое время ответа

- Подтверждение получения: **24–48 часов**
- Первичная оценка: **3–5 рабочих дней**
- Выпуск исправления: **зависит от критичности**

### Критичные области

- **HMAC-подпись** — `Kaznatok::Request#sign`
- **Секретный ключ** — `Kaznatok::Configuration#secret_key`
- **Верификация вебхуков** — `Kaznatok::WebhookVerifier#verify`
- **Защита от повторов** — `Kaznatok::ChronoShield::TimeLock`
- **SSL/TLS** — `Kaznatok::Configuration#ssl_verify`

### Принципы безопасности проекта

1. **Никаких секретов в коде** — все ключи через `ENV`.
2. **Constant-time сравнение** — для верификации подписей.
3. **Минимальные зависимости** — только Ruby stdlib.
4. **Потокобезопасность** — Mutex во всех разделяемых структурах.
5. **Экспоненциальная задержка** — предотвращает DDoS собственного шлюза.

---

## 🇬🇧 English

### Supported Versions

| Version | Support |
|---------|---------|
| `3.0.x` | ✅ Actively supported |
| `2.x.x` | ❌ Unsupported |
| `1.x.x` | ❌ Unsupported |

### Reporting a Vulnerability

If you discover a security vulnerability in **Kaznatok (КазнаТок)**, please:

1. **DO NOT** create a public Issue.
2. Send details to the maintainer's email.
3. Include:
   - Gem version
   - Vulnerability description
   - Steps to reproduce
   - Potential impact
   - Suggested fix (if any)

### Expected Response Time

- Receipt acknowledgment: **24–48 hours**
- Initial assessment: **3–5 business days**
- Fix release: **depends on severity**

### Critical Areas

- **HMAC Signing** — `Kaznatok::Request#sign`
- **Secret Key** — `Kaznatok::Configuration#secret_key`
- **Webhook Verification** — `Kaznatok::WebhookVerifier#verify`
- **Replay Prevention** — `Kaznatok::ChronoShield::TimeLock`
- **SSL/TLS** — `Kaznatok::Configuration#ssl_verify`

### Project Security Principles

1. **No secrets in code** — all keys via `ENV`.
2. **Constant-time comparison** — for signature verification.
3. **Minimal dependencies** — Ruby stdlib only.
4. **Thread safety** — Mutex in all shared structures.
5. **Exponential backoff** — prevents gateway self-DDoS.