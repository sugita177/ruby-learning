# frozen_string_literal: true

# Phase 4-4: デバッグツール入門 ハンズオン課題
#
# このコードには期待通りの金額にならないバグが 2 つ潜んでいます。
# 1. `require 'debug'` と `binding.break` を一時的に入れて実行し、
#    (rdbg) で `n`, `info`, 変数名などを打って変数の値を確認してみてください。
# 2. バグを修正し、デバッグ用の記述（require 'debug' / binding.break）を削除したうえで、
#    期待値と一致すること・RuboCop が通ることを確認してください。

def calculate_cart_total(items, tax_percent: 10)
  subtotal = 0
  items.each do |item|
    subtotal += item[:price] * item[:qty]
  end
  tax_rate = tax_percent / 100.0
  (subtotal * (1 + tax_rate)).round
end

# --- 動作確認用コード ---
cart = [
  { name: 'Ruby Book', price: 2000, qty: 2 }, # 4000
  { name: 'Notebook',  price: 500,  qty: 2 }  # 1000
]

# 小計 5000 + 税10%(500) = 5500 が期待値
p calculate_cart_total(cart, tax_percent: 10) # => 5500 になるよう修正してください
