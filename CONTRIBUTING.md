# 🤝 Участие в разработке / Contributing

Спасибо, что решили внести вклад в **Kaznatok (КазнаТок)**! Мы рады любому участию: от сообщений об ошибках до pull request'ов с новыми функциями.

*Thank you for considering contributing to **Kaznatok (КазнаТок)**! We welcome all forms of contribution: from bug reports to feature pull requests.*

---

## 📋 Кодекс поведения / Code of Conduct

Участники проекта должны следовать [Кодексу поведения](CODE_OF_CONDUCT.md). Кратко: будьте уважительны, конструктивны и дружелюбны.

*Project participants must follow the [Code of Conduct](CODE_OF_CONDUCT.md). In short: be respectful, constructive, and friendly.*

---

## 🐛 Сообщения об ошибках / Bug Reports

### 🇷🇺 Русский

Перед созданием issue:
1. Поищите — возможно, проблема уже решена или описана.
2. Используйте шаблон баг-репорта.
3. Укажите:
   - Версию Ruby (`ruby -v`)
   - Версию гема (`gem list kaznatok`)
   - Операционную систему
   - Минимальный воспроизводимый пример
   - Ожидаемое и фактическое поведение
   - Полный трейс ошибки

### 🇬🇧 English

Before creating an issue:
1. Search — the problem may already be solved or reported.
2. Use the bug report template.
3. Provide:
   - Ruby version (`ruby -v`)
   - Gem version (`gem list kaznatok`)
   - Operating system
   - Minimal reproducible example
   - Expected vs actual behavior
   - Full error backtrace

---

## 🚀 Pull Request'ы / Pull Requests

### 🇷🇺 Русский

1. **Форкните** репозиторий и создайте ветку от `main`.
2. **Напишите код** следуя стилю проекта:
   - `frozen_string_literal: true` в каждом файле
   - Явная типизация, избегайте `any`-подобных паттернов
   - Комментарии на русском или английском
   - Никаких захардкоженных секретов — используйте `ENV`
3. **Добавьте тесты** для новой функциональности. Мы используем `minitest`.
4. **Запустите тесты** — все должны проходить:
   ```bash
   bundle exec rake test
   ```
5. **Обновите CHANGELOG.md** в секции `[Unreleased]`.
6. **Создайте PR** с понятным описанием:
   - Что изменено
   - Почему это нужно
   - Как тестировать
   - Ссылки на связанные issues

### 🇬🇧 English

1. **Fork** the repository and create a branch from `main`.
2. **Write code** following the project style:
   - `frozen_string_literal: true` in every file
   - Explicit typing, avoid `any`-like patterns
   - Comments in Russian or English
   - No hardcoded secrets — use `ENV`
3. **Add tests** for new functionality. We use `minitest`.
4. **Run tests** — all must pass:
   ```bash
   bundle exec rake test
   ```
5. **Update CHANGELOG.md** under `[Unreleased]`.
6. **Create PR** with a clear description:
   - What changed
   - Why it's needed
   - How to test
   - Links to related issues

---

## 🧪 Запуск тестов / Running Tests

```bash
# Установка зависимостей / Install dependencies
bundle install

# Запуск всех тестов / Run all tests
bundle exec rake test

# Запуск конкретного теста / Run specific test
ruby -Ilib:test test/request_test.rb
```

---

## 🏗️ Структура кода / Code Structure

```
lib/
├── kaznatok.rb                    # Точка входа / Entry point — require + configure DSL
└── kaznatok/
    ├── version.rb                 # VERSION = "3.0.0"
    ├── error.rb                   # Иерархия ошибок / Error hierarchy
    ├── configuration.rb           # Configuration DSL (struct, defaults)
    ├── transaction_type.rb        # AUTH=0, CHECKOUT=21, REVERSAL=24
    ├── request_options.rb         # Value object для параметров запроса
    ├── request.rb                 # HTTP-клиент с HMAC-подписью и retry-логикой
    ├── idempotency_guard.rb       # Кеш + Mutex для дедупликации
    ├── circuit_breaker.rb         # Три состояния + cooldown
    ├── webhook_verifier.rb        # Constant-time HMAC сравнение
    ├── health_check.rb            # Проверка доступности без платежа
    ├── middleware.rb              # Pipeline + LoggerMiddleware
    ├── chrono_shield.rb           # Фасад / Facade
    └── chrono_shield/
        ├── temporal_fingerprint.rb # Уникальные временные метки
        ├── time_lock.rb            # Защита от replay-атак
        └── anomaly_detector.rb     # Пороговый детектор аномалий
```

---

## 📜 Лицензия / License

Внося вклад, вы соглашаетесь, что ваш код будет распространяться под лицензией **MIT**.

*By contributing, you agree that your code will be distributed under the **MIT License**.*

---

## ❓ Вопросы? / Questions?

Создайте [Issue](https://github.com/Otec999/kaznatok/issues) или свяжитесь с мейнтейнерами.

*Create an [Issue](https://github.com/Otec999/kaznatok/issues) or contact the maintainers.*