# frozen_string_literal: true

require_relative '../lib/kaznatok'

# Конфигурация
Kaznatok.configure do |config|
  config.endpoint       = ENV.fetch('KAZNATOK_ENDPOINT', 'https://gateway.kaznatok.example.com/cgi-bin/cgi_link')
  config.terminal       = ENV.fetch('KAZNATOK_TERMINAL', '12345678')
  config.secret_key     = ENV.fetch('KAZNATOK_SECRET_KEY', '00112233445566778899AABBCCDDEEFF')
  config.merchant_name  = 'Demo Shop'
  config.merchant_url   = 'https://demo.example.com'
  config.merchant_email = 'demo@example.com'
  config.country_code   = 'RU'
  config.gmt_offset     = '+3'
  config.retry_count    = 3
  config.retry_delay    = 1.0
  config.timeout        = 30
end

puts "=== Kaznatok v#{Kaznatok::VERSION} Demo ==="
puts

# --- Authorization ---
puts "--- Authorization (tr_type=0) ---"
begin
  options = Kaznatok::Request.options_for_request(
    amount:   1500.50,
    currency: 'RUB',
    order:    "ORD-#{Time.now.to_i}",
    tr_type:  Kaznatok::TransactionType::AUTH,
    desc:     'Demo payment',
    backref:  'https://demo.example.com/callback'
  )

  puts "  Amount: #{options.amount}"
  puts "  Currency: #{options.currency}"
  puts "  Order: #{options.order}"
  puts "  TR Type: #{options.tr_type} (#{Kaznatok::TransactionType.label(options.tr_type)})"
  puts "  Text to sign: #{options.text_to_sign[0..60]}..."
  puts "  Nonce: #{options.nonce}"
  puts "  Timestamp: #{options.timestamp}"

  # Uncomment to actually send:
  # result = Kaznatok::Request.process(options)
  # puts "  Result: #{result}"
  puts "  (skipped — uncomment process call to send)"
rescue Kaznatok::ValidationError => e
  puts "  Validation error: #{e.message}"
end

puts

# --- Checkout ---
puts "--- Checkout (tr_type=21) ---"
begin
  options = Kaznatok::Request.options_for_request(
    amount:   1500.50,
    currency: 'RUB',
    order:    "ORD-#{Time.now.to_i}",
    tr_type:  Kaznatok::TransactionType::CHECKOUT,
    rrn:      '123456789012',
    intref:   'ABCDEF123456'
  )
  puts "  RRN: #{options.rrn}"
  puts "  INTREF: #{options.intref}"
  puts "  (skipped — uncomment process call to send)"
rescue Kaznatok::ValidationError => e
  puts "  Validation error: #{e.message}"
end

puts

# --- Idempotency Guard ---
puts "--- Idempotency Guard ---"
guard = Kaznatok::IdempotencyGuard.new(ttl: 60)
result1 = guard.execute('ORD-GUARD', 100, 'RUB', 0) { :first }
result2 = guard.execute('ORD-GUARD', 100, 'RUB', 0) { :second }
puts "  First call: #{result1}"
puts "  Second call (cached): #{result2}"
puts "  Cache size: #{guard.size}"

puts

# --- Circuit Breaker ---
puts "--- Circuit Breaker ---"
breaker = Kaznatok::CircuitBreaker.new(threshold: 3, cooldown: 10)
puts "  State: #{breaker.state}"
puts "  Status: #{breaker.status.inspect}"

puts

# --- Webhook Verifier ---
puts "--- Webhook Verifier ---"
verifier = Kaznatok::WebhookVerifier.new
body = '{"order":"ORD-1","status":"approved"}'
sig = verifier.compute_signature(body)
puts "  Body: #{body}"
puts "  Signature: #{sig}"
puts "  Valid: #{verifier.verify(body, sig)}"
puts "  Tampered: #{verifier.verify(body, 'deadbeef')}"

puts

# --- Health Check ---
puts "--- Health Check ---"
puts "  (skipped — requires live gateway)"

puts

# --- Middleware Pipeline ---
puts "--- Middleware Pipeline ---"
pipeline = Kaznatok::Middleware::Pipeline.new
pipeline.use(Kaznatok::Middleware::LoggerMiddleware.new)
puts "  Pipeline size: #{pipeline.size}"

puts

# --- ChronoShield ---
puts "--- ChronoShield ---"
shield = Kaznatok::ChronoShield.create(time_window: 300, max_per_minute: 10, max_amount: 1_000_000)
fp = Kaznatok::ChronoShield.fingerprint
puts "  Fingerprint: #{fp}"
puts "  Valid: #{Kaznatok::ChronoShield.valid_fingerprint?(fp)}"
puts "  TimeLock allowed: #{shield[:time_lock].allowed?('ORD-CS')}"
check = shield[:anomaly_detector].check(500, 'ORD-CS')
puts "  Anomaly check: safe=#{check[:safe]}, reasons=#{check[:reasons].inspect}"

puts
puts "=== Demo complete ==="