# frozen_string_literal: true

module Kaznatok
  # Константы типов транзакций платёжного шлюза КазнаТок.
  module TransactionType
    AUTH     = 0   # Авторизация (блокировка средств)
    CHECKOUT = 21  # Подтверждение списания
    REVERSAL = 24  # Отмена/возврат

    LABELS = {
      AUTH     => 'Authorization',
      CHECKOUT => 'Checkout',
      REVERSAL => 'Reversal'
    }.freeze

    ALL = [AUTH, CHECKOUT, REVERSAL].freeze

    # Возвращает человекочитаемое название типа транзакции.
    def self.label(tr_type)
      LABELS[tr_type] || "Unknown(#{tr_type})"
    end

    # Проверяет валидность типа транзакции.
    def self.valid?(tr_type)
      ALL.include?(tr_type)
    end
  end
end