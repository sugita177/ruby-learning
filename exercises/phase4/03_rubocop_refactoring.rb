# frozen_string_literal: true

# Phase 4-3: RuboCop による静的解析とスタイル矯正 ハンズオン課題
#
# このファイルにはわざと RuboCop に指摘される書き方が含まれています。
# 1. まず `rubocop` で指摘を確認する
# 2. `rubocop -a` で自動修正できるものを直す
# 3. 残った指摘を手動で Ruby らしくリファクタリングし、no offenses detected にする！
#    （※メソッド名を変えた場合は、末尾の動作確認コードも合わせて更新してください）

def adult?(age, _unused_flag)
  age >= 20
end

def sum_positives(numbers)
  numbers.select(&:positive?).sum
end

def default_tags
  %w[ruby rails rspec]
end

# --- 動作確認用コード ---
puts '=== 1. is_adult? (adult? にリファクタリング推奨) ==='
p adult?(20, true) # => true
p adult?(18, true) # => false

puts "\n=== 2. sum_positives ==="
p sum_positives([-5, 10, 0, 20, -1]) # => 30

puts "\n=== 3. default_tags ==="
p default_tags # => ["ruby", "rails", "rspec"]
