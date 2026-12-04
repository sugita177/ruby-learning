# Phase 5: 実践・ツール作成 学習メモ

## 5-1. 実践1（テキスト処理・ログ解析）

### 要点
- **正規表現の名前付きキャプチャ**: `/(?<name>...)/` で名前を付け、`match[:name]` で直感的に取り出せる。文字列全体の先頭・末尾には `^` / `$` ではなく `\A` / `\z` を使う。
- **`String#strip`**: ファイル読み込み時の行末 `\n` や前後の空白を除去してから正規表現にマッチさせる。
- **データ整形パイプライン**: `File.foreach` × `filter_map` × `Data.define` × `tally` / `count` / `max_by` の組み合わせで簡潔に集計できる。
- **`Data.define` のメンバー名衝突**: `:method` のように `Object#method` と衝突する名前は避け、`:http_method` のように具体的な名前を付ける（`Lint/DataDefineOverride`）。
- **Ruby 3.4+ の Bundled Gems**: `csv` などは標準のデフォルト Gem から外れたため、`bundle exec` 下で使う場合は `Gemfile` に `gem "csv"` を明記する必要がある。

### ハマったポイント・メモ
- （必要に応じて追記してください）
