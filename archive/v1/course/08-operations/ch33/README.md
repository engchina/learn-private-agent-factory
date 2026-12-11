# 第33章　一件の遅延をSpanまで追う

第8部　運用と修了制作

返答までの時間には検索、台帳照会、文章生成が含まれます。体感の遅さを個別工程の測定に変えます。

**始める前に**　記録が有効な実行環境と第25章のフロー。質問、開始時刻、使用Agent名を記録する。

**実機確認の範囲**　実行直後の大阪環境には Oracle AI Observability is not configured と表示された。Session・Trace・Span を結び付けた実測値は収集設定が済んだ環境で記録する。

## Step 1　実行時刻から範囲を決める

1.1　AobaDesk の新規会話でQ01を一回だけ送る。

1.2　送信時刻・タイムゾーン・フロー名・質問の先頭を控える。

1.3　Observability → Metrics の時間範囲をその時刻に合わせる。

![管理者の収集設定が未構成のため、実行後も指標を取得できない例。](../../steps/hd-observability-setup.png)

図 33-1　管理者の収集設定が未構成のため、実行後も指標を取得できない例。

## Step 2　該当するTraceを選ぶ

2.1　Sessions で今回の会話を探し、開始時刻とフロー名を突き合わせる。

2.2　その会話に属する実行をTracesで開く。

2.3　実習記録には同じ実行に「実行①」と書く。

![Observability の全景。左のメニューから入り、本文に示した項目を選ぶ。](../../steps/hd-observability-sessions.png)

図 33-2（1）　Observability の全景。左のメニューから入り、本文に示した項目を選ぶ。

![Observability の全景。左のメニューから入り、本文に示した項目を選ぶ。](../../steps/hd-observability-traces.png)

図 33-2（2）　Observability の全景。左のメニューから入り、本文に示した項目を選ぶ。

## Step 3　Spanの時間を比較する

3.1　実行①の Spans で処理名・親子関係・状態・所要時間と単位を記録する。

3.2　最も時間を使った処理を一つ挙げる。

3.3　空なら時間範囲、収集設定、利用権限の順に点検し、新しい実行でもう一度探す。

3.4　取得できなかった測定値は空欄のままにする。

![Observability の全景。左のメニューから入り、本文に示した項目を選ぶ。](../../steps/hd-observability-spans.png)

図 33-3　Observability の全景。左のメニューから入り、本文に示した項目を選ぶ。

## 確認すること

遅い工程の名前・観測時間・入力の特徴を記録する。時間だけで原因を決めず、同条件でもう一度測る。

## 自力演習

一覧が空なら、遅延ゼロと記入してよいか。

## 解答例

記録先、権限、時間帯、対象実行の識別を確認する。空の表示は測定未確認を示す。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/observability.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../ch32/README.md)　｜　[次の章](../ch34/README.md)
