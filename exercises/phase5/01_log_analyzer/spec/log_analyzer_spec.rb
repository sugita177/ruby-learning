# frozen_string_literal: true

require_relative '../lib/log_analyzer'

RSpec.describe LogAnalyzer do
  subject(:analyzer) { described_class.new }

  let(:sample_lines) do
    [
      '192.168.1.10 "GET /api/users" 200 40ms',
      '192.168.1.11 "POST /api/orders" 500 300ms',
      'INVALID LOG LINE',
      '192.168.1.12 "GET /api/items" 404 20ms',
      '192.168.1.13 "GET /api/users" 200 60ms'
    ]
  end

  describe '#parse_line' do
    it '正常なログ行を LogEntry に変換すること' do
      entry = analyzer.parse_line('192.168.1.10 "GET /api/users" 200 45ms')
      expect(entry).to eq(
        LogEntry.new(ip: '192.168.1.10', http_method: 'GET', path: '/api/users', status: 200, duration_ms: 45)
      )
    end

    it 'フォーマットに合わない行は nil を返すこと' do
      expect(analyzer.parse_line('invalid line')).to be_nil
    end
  end

  describe '#parse_lines' do
    it '不正行を除外して LogEntry の配列を返すこと' do
      entries = analyzer.parse_lines(sample_lines)
      expect(entries.size).to eq(4)
      expect(entries).to all(be_a(LogEntry))
    end
  end

  describe '#summarize' do
    context 'エントリが存在する場合' do
      let(:entries) { analyzer.parse_lines(sample_lines) }

      it 'リクエスト数・エラー数・ステータス別集計・平均時間・最遅パスを正しく算出すること' do
        summary = analyzer.summarize(entries)
        expect(summary).to eq(
          total_requests: 4,
          error_count: 2,
          status_counts: { 200 => 2, 500 => 1, 404 => 1 },
          avg_duration_ms: 105.0,
          slowest_path: '/api/orders'
        )
      end
    end

    context 'エントリが空の場合' do
      it 'ゼロ値と nil を返すこと' do
        # TODO: analyzer.summarize([]) の戻り値を検証するテストを書いてください
        summary = analyzer.summarize([])
        expect(summary).to eq(
          total_requests: 0,
          error_count: 0,
          status_counts: {},
          avg_duration_ms: 0.0,
          slowest_path: nil
        )
      end
    end
  end

  describe '#to_json_report / #to_csv_report' do
    let(:summary) do
      { total_requests: 2,
        error_count: 1,
        status_counts: { 200 => 1, 500 => 1 },
        avg_duration_ms: 50.0,
        slowest_path: '/err' }
    end

    it 'JSON レポートを生成できること' do
      parsed = JSON.parse(analyzer.to_json_report(summary))
      expect(parsed['total_requests']).to eq(2)
    end

    it 'CSV レポートを生成できること' do
      # TODO: analyzer.to_csv_report(summary) が "status,count\n200,1\n500,1\n" になることを検証してください
      report = analyzer.to_csv_report(summary)
      expect(report).to eq("status,count\n200,1\n500,1\n")
    end
  end
end
