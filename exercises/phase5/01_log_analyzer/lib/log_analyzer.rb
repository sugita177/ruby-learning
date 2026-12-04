# frozen_string_literal: true

require 'csv'
require 'json'

# 解析済み1行ログを表すイミュータブルな値オブジェクト
LogEntry = Data.define(:ip, :http_method, :path, :status, :duration_ms)

class LogAnalyzer
  # 例: 192.168.1.10 "GET /api/users" 200 45ms
  LOG_PATTERN = /\A(?<ip>\S+) "(?<http_method>\w+) (?<path>\S+)" (?<status>\d{3}) (?<duration_ms>\d+)ms\z/
  EMPTY_SUMMARY = {
    total_requests: 0,
    error_count: 0,
    status_counts: {},
    avg_duration_ms: 0.0,
    slowest_path: nil
  }.freeze

  # 1行をパースして LogEntry を返す（フォーマット外なら nil）
  def parse_line(line)
    # TODO: LOG_PATTERN.match(line.strip) を使い、マッチしたら LogEntry.new(...) を返してください
    # （status と duration_ms は .to_i で整数に変換してください）
    match = LOG_PATTERN.match(line.strip)
    return nil unless match

    LogEntry.new(match[:ip], match[:http_method], match[:path], match[:status].to_i, match[:duration_ms].to_i)
  end

  # 複数行（配列や File.foreach）から不正行を除いた LogEntry の配列を返す
  def parse_lines(lines)
    # TODO: filter_map を使って実装してください
    lines.filter_map { |line| parse_line(line) }
  end

  # LogEntry の配列を集計してハッシュで返す
  # 期待するキー:
  # - total_requests: 総件数 (Integer)
  # - error_count: status >= 400 の件数 (Integer)
  # - status_counts: { 200 => 3, 404 => 1, ... } (tally を活用)
  # - avg_duration_ms: duration_ms の平均 (entries が空なら 0.0、それ以外は round(1))
  # - slowest_path: 最も duration_ms が大きいエントリの path (空なら nil)
  def summarize(entries)
    # TODO: Enumerable のメソッドを組み合わせて実装してください
    return EMPTY_SUMMARY if entries.empty?

    {
      total_requests: entries.size,
      error_count: entries.count { it.status >= 400 },
      status_counts: entries.map(&:status).tally,
      avg_duration_ms: (entries.sum(&:duration_ms).to_f / entries.size).round(1),
      slowest_path: entries.max_by(&:duration_ms).path
    }
  end

  # summary ハッシュを整形済み JSON 文字列にする
  def to_json_report(summary)
    # TODO: JSON.pretty_generate を使って実装してください
    JSON.pretty_generate(summary)
  end

  # summary[:status_counts] を CSV 文字列（ヘッダ: status,count）にする
  def to_csv_report(summary)
    # TODO: CSV.generate を使って実装してください
    CSV.generate do |csv|
      csv << %w[status count]
      summary[:status_counts].each do |status, count|
        csv << [status, count]
      end
    end
  end
end
