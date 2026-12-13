<img src="./assets/banner.svg" width="100%" alt="kaznatok">

[English](README_EN.md) · [Русский](README.md) · **Azərbaycan**

<div align="center">

# 💎 Kaznatok (КазнаТок) v3.0.0

### 🏦 Kaznatok ödəniş şlüzü üçün müasir Ruby müştərisi

---

[![Gem Version](https://badge.fury.io/rb/kaznatok.svg)](https://rubygems.org/gems/kaznatok)
[![Ruby](https://img.shields.io/badge/Ruby-%3E%3D%202.7.0-red?logo=ruby&logoColor=white)](https://www.ruby-lang.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE.txt)
[![Tests](https://img.shields.io/badge/Tests-Passing-brightgreen?logo=githubactions&logoColor=white)](#-i̇şlənmə)

**🔐 Təhlükəsizlik • ⚡ Sürət • 🛡️ Fırıldaqçılıqdan qorunma • 🌍 İkidilli sənədlər**

---

</div>

## 📋 Mündəricat

- [Layihə haqqında](#-layihə-haqqında)
- [Quraşdırma](#-quraşdırma)
- [Konfiqurasiya](#️-konfiqurasiya)
- [İstifadə](#-i̇stifadə)
- [Əlavə imkanlar](#️-əlavə-imkanlar)
- [Xətaların işlənməsi](#️-xətaların-işlənməsi)
- [API soraqçası](#-api-soraqçası)
- [İşlənmə](#-i̇şlənmə)
- [Lisenziya](#-lisenziya)
- [Dəyişikliklər](#-dəyişikliklər)
- [İştirak](#-i̇ştirak)
- [Təhlükəsizlik](#-təhlükəsizlik)

---

## 🌟 Layihə haqqında

**Kaznatok** — **Kaznatok (КазнаТок)** ödəniş şlüzü ilə inteqrasiya üçün iş mühitinə hazır Ruby gem-idir. Onlayn ödənişləri korporativ səviyyədə etibarlılıqla emal etmək üçün təhlükəsiz, yaxşı yoxlanılmış interfeys verir.

### ✨ Əsas imkanlar

| İmkan | Təsvir |
|---------|----------|
| 💳 **Ödəniş əməliyyatları** | Avtorizasiya, silinmənin təsdiqi və geri qaytarma |
| 🔐 **HMAC-SHA1 imzası** | Hər sorğunun kriptoqrafik təsdiqi |
| 🔄 **Ağıllı təkrar** | Keçici nasazlıqlarda eksponensial gözləmə |
| 🛡️ **Circuit Breaker** | Avtomatik bərpa ilə kaskad imtinalardan qorunma |
| 🔁 **Idempotency Guard** | Təkrar ödənişi axınlar üçün təhlükəsiz şəkildə kəsir |
| ✅ **Vebhuk yoxlaması** | Callback bildirişlərinin HMAC imzasını sabit vaxtda yoxlayır |
| 💚 **Əlçatanlıq yoxlaması** | Ödəniş keçirmədən şlüzün əlçatanlığını yoxlayır |
| 🔗 **Middleware zənciri** | Sorğu və cavablar üçün genişləndirilə bilən emal zənciri |
| ⏱️ **ChronoShield** | Fırıldaqçılıqdan çoxsəviyyəli qorunma |
| 🧵 **Axınlar üçün təhlükəsiz** | Bütün komponentlər Mutex istifadə edir |
| 📦 **Əlavə asılılıq yoxdur** | Yalnız Ruby-nin standart kitabxanası (`net/http`, `openssl`, `digest`) |

---

## 📦 Quraşdırma

`Gemfile`-inizə əlavə edin:

```ruby
gem 'kaznatok'
```

Sonra icra edin:

```bash
bundle install
```

Və ya birbaşa quraşdırın:

```bash
gem install kaznatok
```

---

## ⚙️ Konfiqurasiya

```ruby
require 'kaznatok'

Kaznatok.configure do |config|
  # Məcburi parametrlər — mühit dəyişənlərindən yükləyin!
  config.endpoint       = ENV['KAZNATOK_ENDPOINT']       # Şlüzün URL-i
  config.terminal       = ENV['KAZNATOK_TERMINAL']       # Terminal ID
  config.secret_key     = ENV['KAZNATOK_SECRET_KEY']     # Gizli açar (hex)

  # Tacir haqqında
  config.merchant_name  = 'My Shop'
  config.merchant_url   = 'https://myshop.example.com'
  config.merchant_email = 'payments@myshop.example.com'
  config.country_code   = 'RU'
  config.gmt_offset     = '+3'

  # Etibarlılıq ayarları
  config.retry_count    = 3        # Təkrar cəhdlərin sayı
  config.retry_delay    = 1.0      # Əsas gecikmə, saniyə (eksponensial)
  config.timeout        = 30       # HTTP taym-aut, saniyə
  config.ssl_verify     = true     # SSL sertifikatının yoxlanması
end
```

> ⚠️ **Təhlükəsizlik xəbərdarlığı:** Həssas dəyərlərin hamısı (`endpoint`, `terminal`, `secret_key`) mühit dəyişənlərindən **YÜKLƏNMƏLİDİR**. Onları heç vaxt kodda saxlamayın!

### 📊 Konfiqurasiya parametrləri

| Parametr | Susmaya görə | Təsvir |
|----------|-------------|----------------------|
| `endpoint` | `nil` | Şlüzün URL-i |
| `terminal` | `nil` | Terminal ID |
| `secret_key` | `nil` | Gizli açar (hex) |
| `merchant_name` | `nil` | Mağazanın göstərilən adı |
| `merchant_url` | `nil` | Mağazanın saytı |
| `merchant_email` | `nil` | Mağazanın e-poçtu |
| `country_code` | `nil` | ISO ölkə kodu |
| `gmt_offset` | `nil` | Saat qurşağının GMT sürüşməsi |
| `user_agent` | `"Kaznatok Ruby Gem 3.0.0"` | HTTP User-Agent başlığı |
| `retry_count` | `3` | Ən çox təkrar cəhd |
| `retry_delay` | `1.0` | Əsas gecikmə (saniyə) |
| `timeout` | `30` | HTTP taym-aut (saniyə) |
| `ssl_verify` | `true` | SSL sertifikatını yoxlamaq |
| `debug` | `nil` | Sazlama rejimi |

---

## 🚀 İstifadə

### 💳 Avtorizasiya (`tr_type = 0`)

<div align="center">

*Kart sahibinin hesabında vəsaiti bloklayır*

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
# => uğurda true
```

### 💰 Silinmənin təsdiqi (`tr_type = 21`)

<div align="center">

*Uğurlu avtorizasiyadan sonra vəsaitin silinməsini təsdiqləyir*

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

### ↩️ Geri qaytarma (`tr_type = 24`)

<div align="center">

*Əvvəl avtorizasiya olunmuş və ya təsdiqlənmiş əməliyyatı ləğv edir*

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

## 🛡️ Əlavə imkanlar

### 🔁 Idempotency Guard

<div align="center">

*Eyni əməliyyat açarı üçün təkrar ödənişin qarşısını alır*

</div>

```ruby
guard = Kaznatok::IdempotencyGuard.new(ttl: 300) # TTL: 5 dəqiqə

result = guard.execute('ORD-001', 1500.50, 'RUB', 0) do
  options = Kaznatok::Request.options_for_request(
    amount: 1500.50, currency: 'RUB', order: 'ORD-001',
    tr_type: Kaznatok::TransactionType::AUTH,
    desc: 'Order', backref: 'https://example.com/callback'
  )
  Kaznatok::Request.process(options)
end

# Eyni açarla ikinci çağırış keşlənmiş nəticəni qaytarır
result2 = guard.execute('ORD-001', 1500.50, 'RUB', 0) { raise "Не выполнится!" }
# => keşlənmiş nəticə qayıdır, blok İCRA OLUNMUR
```

### 🛡️ Circuit Breaker

<div align="center">

*Üç vəziyyət: bağlı → açıq → yarımaçıq*

</div>

```ruby
breaker = Kaznatok::CircuitBreaker.new(threshold: 5, cooldown: 60)

begin
  result = breaker.execute do
    Kaznatok::Request.process(options)
  end
rescue Kaznatok::CircuitBreaker::CircuitOpenError => e
  puts "⚠️ Şlüz əlçatan deyil. #{e.retry_after.round(1)} saniyə sonra yenidən cəhd edin"
end

# Statusa baxış
puts breaker.status
# => { state: :closed, failure_count: 0, threshold: 5, cooldown: 60 }
```

### ✅ Vebhuk yoxlaması

<div align="center">

*Gələn callback bildirişlərinin HMAC-SHA1 imzasını yoxlayır*

</div>

```ruby
verifier = Kaznatok::WebhookVerifier.new

if verifier.verify(request.body, params['signature'])
  # İmza düzgündür — callback emal olunur
  process_payment_notification(params)
else
  # İmza uyğun gəlmir — rədd edilir
  halt 403, 'Invalid signature'
end
```

### 💚 Əlçatanlığın monitorinqi

<div align="center">

*Ödəniş keçirmədən şlüzün əlçatanlığını yoxlayır*

</div>

```ruby
status = Kaznatok::HealthCheck.ping

puts status
# => { available: true, latency_ms: 142, status_code: 200 }

if status[:available]
  puts "✅ Şlüz əlçatandır (#{status[:latency_ms]} ms)"
else
  puts "❌ Şlüz əlçatan deyil: #{status[:error]}"
end
```

### 🔗 Middleware zənciri

<div align="center">

*Sorğu və cavabların genişləndirilə bilən emal zənciri*

</div>

```ruby
pipeline = Kaznatok::Middleware::Pipeline.new
pipeline.use(Kaznatok::Middleware::LoggerMiddleware.new)

# Fərdi middleware nümunəsi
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

### ⏱️ ChronoShield — fırıldaqçılıqdan qorunma

<div align="center">

*Fırıldaqçılıqdan çoxsəviyyəli qorunma*

</div>

```ruby
# Öz parametrlərinizlə sipər yaradın
shield = Kaznatok::ChronoShield.create(
  time_window: 300,        # Təkrarlardan qorunma pəncərəsi, saniyə
  max_per_minute: 10,      # Dəqiqədə sorğu limiti
  max_amount: 1_000_000    # Bir əməliyyatın maksimal məbləği
)

# Temporal Fingerprint — əməliyyatın unikal identifikatoru
fp = Kaznatok::ChronoShield.fingerprint
valid = Kaznatok::ChronoShield.valid_fingerprint?(fp)

# Time Lock — replay hücumundan qorunma
allowed = shield[:time_lock].allowed?('ORD-001')
# => true (ilk çağırış), false (pəncərə daxilində təkrar)

# Anomaly Detector — şübhəli hallar
check = shield[:anomaly_detector].check(1500.50, 'ORD-001')
# => { safe: true, reasons: [] }

check = shield[:anomaly_detector].check(5_000_000, 'ORD-SUSPECT')
# => { safe: false, reasons: ["Сумма 5000000.0 превышает максимум 1000000"] }
```

---

## ⚠️ Xətaların işlənməsi

```ruby
begin
  result = Kaznatok::Request.process(options)
rescue Kaznatok::ValidationError => e
  # Yanlış parametrlər (sahələr çatışmır, tr_type səhvdir)
  logger.error("Yoxlama alınmadı: #{e.message}")
  logger.error("Təfərrüat: #{e.errors.inspect}")

rescue Kaznatok::HTTPResponseError => e
  # Şəbəkə xətası, ya da HTTP statusu 200 deyil
  logger.error("HTTP xətası: #{e.message} (status: #{e.response})")

rescue Kaznatok::GatewayResponseError => e
  # Şlüz cavabın gövdəsində xəta kodu qaytarıb
  logger.error("Şlüz xətası: #{e.error_code} — #{e.message}")
  logger.error("Xam cavab: #{e.raw_response}")

rescue Kaznatok::CircuitBreaker::CircuitOpenError => e
  # Circuit breaker açıqdır — şlüz əlçatan deyil
  logger.warn("Circuit açıqdır. #{e.retry_after} saniyə sonra yenidən cəhd edin")
end
```

### 📊 Xəta iyerarxiyası

```
Kaznatok::Error (əsas sinif)
├── Kaznatok::ValidationError          # Sorğu parametrləri yanlışdır
├── Kaznatok::HTTPResponseError         # Şəbəkə və ya HTTP xətası
├── Kaznatok::GatewayResponseError      # Şlüzün xəta kodları
└── Kaznatok::CircuitBreaker::CircuitOpenError  # Circuit breaker açıqdır
```

---

## 📖 API soraqçası

### Əməliyyat növləri

| Sabit | Kod | Təsvir |
|----------|------|-------------|
| `Kaznatok::TransactionType::AUTH` | `0` | Avtorizasiya (vəsaitin bloklanması) |
| `Kaznatok::TransactionType::CHECKOUT` | `21` | Silinmənin təsdiqi |
| `Kaznatok::TransactionType::REVERSAL` | `24` | Ləğv / geri qaytarma |

### Əsas modullar

| Modul | Təyinat |
|--------|---------------------|
| `Kaznatok::Request` | Sorğunu qurur, imzalayır və göndərir |
| `Kaznatok::RequestOptions` | Dəyişməz sorğu parametrləri |
| `Kaznatok::Configuration` | Konfiqurasiya DSL-i |
| `Kaznatok::TransactionType` | Əməliyyat növü sabitləri |
| `Kaznatok::IdempotencyGuard` | Təkrar ödənişdən qorunma |
| `Kaznatok::CircuitBreaker` | Kaskad imtinalardan qorunma |
| `Kaznatok::WebhookVerifier` | Vebhukun HMAC ilə yoxlanması |
| `Kaznatok::HealthCheck` | Şlüzün monitorinqi |
| `Kaznatok::Middleware::Pipeline` | Sorğu və cavab zənciri |
| `Kaznatok::Middleware::LoggerMiddleware` | Sirlər maskalanmış jurnal |
| `Kaznatok::ChronoShield` | Fırıldaqçılıqdan qorunma fasadı |
| `Kaznatok::ChronoShield::TemporalFingerprint` | Zaman identifikatorları |
| `Kaznatok::ChronoShield::TimeLock` | Təkrarlardan qorunma |
| `Kaznatok::ChronoShield::AnomalyDetector` | Anomaliyaların aşkarlanması |

---

## 🔧 İşlənmə

```bash
# Asılılıqları quraşdırın
bundle install

# Testləri işə salın
rake test

# Nümunəni işə salın
ruby examples/demo.rb
```

### 📁 Layihənin strukturu

```
kaznatok/
├── lib/
│   ├── kaznatok.rb                    # Giriş nöqtəsi
│   └── kaznatok/
│       ├── version.rb                 # Versiya
│       ├── error.rb                   # Xəta sinifləri
│       ├── configuration.rb           # Konfiqurasiya DSL-i
│       ├── transaction_type.rb        # Əməliyyat növləri
│       ├── request_options.rb         # Sorğu parametrləri
│       ├── request.rb                 # HTTP müştərisi
│       ├── idempotency_guard.rb       # Təkrarları ayıran keş
│       ├── circuit_breaker.rb         # Circuit breaker
│       ├── webhook_verifier.rb        # HMAC yoxlayıcısı
│       ├── health_check.rb            # Əlçatanlıq monitoru
│       ├── middleware.rb              # Middleware zənciri
│       ├── chrono_shield.rb           # Fırıldaqçılıqdan qorunma
│       └── chrono_shield/
│           ├── temporal_fingerprint.rb # Zaman identifikatorları
│           ├── time_lock.rb            # Təkrarların kilidi
│           └── anomaly_detector.rb     # Anomaliya detektoru
├── test/                              # Test dəsti
├── examples/                          # Nümunə skriptləri
├── kaznatok.gemspec                   # Gem spesifikasiyası
├── Gemfile                            # Asılılıqlar
├── Rakefile                           # Yığım tapşırıqları
├── CHANGELOG.md                       # Versiya tarixçəsi
├── LICENSE.txt                        # MIT lisenziyası
├── CONTRIBUTING.md                    # İştirak qaydaları
├── SECURITY.md                        # Təhlükəsizlik siyasəti
└── CODE_OF_CONDUCT.md                 # Davranış kodeksi
```

---

## 📄 Lisenziya

Bu layihə **MIT** lisenziyası ilə yayılır. Ətraflı baxın: [LICENSE.txt](LICENSE.txt).

---

## 📝 Dəyişikliklər

Versiya tarixçəsi üçün [CHANGELOG.md](CHANGELOG.md) faylına baxın.

---

## 🤝 İştirak

Töhfələrinizə şadıq. [CONTRIBUTING.md](CONTRIBUTING.md) və [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) fayllarına baxın.

---

## 🔒 Təhlükəsizlik

Zəiflik barədə məlumat vermək üçün [SECURITY.md](SECURITY.md) faylına baxın.

---

<div align="center">

### 💎 Ruby icması üçün ❤️ ilə hazırlanıb

**Kaznatok v3.0.0** — Təhlükəsiz ödəniş, sadəcə.

[⬆ Yuxarı](#-kaznatok-казнаток-v300)

</div>
