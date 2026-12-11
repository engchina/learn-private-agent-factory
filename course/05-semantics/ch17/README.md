# 第17章　Deep NL2SQLの初回回答を保存する

第5部　業務知識とDeep NL2SQL

「売上」は請求総額、延長料、入金額のどれも指し得ます。回答が流暢でも、どの表と列を足したのか確認します。

**始める前に**　注文・請求の読取権限があり、第3章のデータソースを選べること。比較用Agentにはまだ業務知識グラフを付けない。

**実機確認の範囲**　事前試験ではグラフなしで演習スキーマの既存 PRODUCTS 表に接続し、COUNT(*) の生成SQLと結果10行を確認した。教材の5表を投入した後に行う請求額の初回回答は別の記録欄を使う。

## Step 1　対象スキーマを選ぶ

1.1　Deep NL2SQL → Create agent で研修DBとスキーマを選び、注文・請求に範囲を限定する。

1.2　モデルとペルソナを控える。

![選択した研修スキーマには公開グラフがなく、表の候補は英語のサンプル3表だった。教材の表が現れる位置を確認する。](../../steps/hd-nl-schema.png)

図 17-1　選択した研修スキーマには公開グラフがなく、表の候補は英語のサンプル3表だった。教材の表が現れる位置を確認する。

## Step 2　最初の回答を保存する

2.1　新規会話で「2026年12月の売上を教えて」と入力する。

2.2　曖昧な「売上」を最初から言い換えず、初回の聞き返しまたは回答を実習/記録/SQL比較.csv の「グラフなし」に転記する。

2.3　聞き返された場合にだけ「請求日が12月で、確定分の延長料を合計してください」と返す。

2.4　手元に同じサンプル表がある場合の接続確認は次のとおり。

2.5　Deep NL2SQL → Create agent で研修DB・スキーマ・PRODUCTS だけを選ぶ。

2.6　AobaSampleCount と命名し、大阪の生成モデルを選んで作成する。

2.7　Open agent で「PRODUCTS表に登録されている行数だけを教えてください」と送る。

2.8　大阪の実測は10行だった。

2.9　自分の環境の件数を記録し、請求額の比較には教材表のAgentへ戻る。

![接続確認専用の AobaSampleCount に商品行数を尋ねた。実回答は10行。第17章本題の請求額とは別の測定。](../../steps/hd-sample-count.png)

図 17-2　接続確認専用の AobaSampleCount に商品行数を尋ねた。実回答は10行。第17章本題の請求額とは別の測定。

## Step 3　SQLと活動履歴を読む

3.1　同じ会話で Review SQL Query と Agent activity を開く。

3.2　日付列、合計列、取消の扱いをSQL比較.csvに書く。

3.3　実行されたSQLが見えないときは「取得できず」と記録し、台帳照合で求めた値は検算欄に書く。

3.4　サンプルの会話では Show agent activity panel → Expand all → Run SQL query → SQL と進むと SELECT COUNT(*) AS 行数 FROM PRODUCTS が読めた。

3.5　請求額の試験でも、回答に書かれた数値と実行履歴のSQLを対にして保存する。

![同じ会話の Agent activity → Run SQL query → SQL。実行された文は SELECT COUNT(*) AS 行数 FROM PRODUCTS。](../../steps/hd-sample-sql.png)

図 17-3（1）　同じ会話の Agent activity → Run SQL query → SQL。実行された文は SELECT COUNT(*) AS 行数 FROM PRODUCTS。

![実行履歴のSQL欄を拡大。対象表が PRODUCTS、集計が COUNT(*) であることを照合する。](../../steps/hd-sample-sql-detail.png)

図 17-3（2）　実行履歴のSQL欄を拡大。対象表が PRODUCTS、集計が COUNT(*) であることを照合する。

## 確認すること

売上全体の列は本教材に存在しない。「確定延長料」と定義し直した場合にだけ、12月の基準値1,800円と比較できる。

## 自力演習

返答が1,800円でも満点とできないのはどんな場合か。

## 解答例

質問の定義を確認していない場合、または根拠SQLを示せず偶然金額が一致した場合。

[この章の実習ファイル](../../../実習/記録/SQL比較.csv)

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/deep-nl2sql-agents.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../../04-analysis/ch16/README.md)　｜　[次の章](../ch18/README.md)
