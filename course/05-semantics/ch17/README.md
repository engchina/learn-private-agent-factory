# 第17章　Deep NL2SQLの初回回答を保存する

第5部　業務知識とDeep NL2SQL

「売上」は請求総額、延長料、入金額のどれも指し得ます。回答が流暢でも、どの表と列を足したのか確認します。

**始める前に**　注文・請求の読取権限があり、第3章のデータソースを選べること。比較用Agentにはまだ業務知識グラフを付けない。

## Step 1　対象スキーマを選ぶ

Deep NL2SQL → Create agent で研修DBとスキーマを選び、注文・請求に範囲を限定する。モデルとペルソナを控える。

![① 対象スキーマを選ぶ。](../../steps/nl-schema.png)

図 17-1　① 対象スキーマを選ぶ。

## Step 2　最初の回答を保存する

Messages で「2026年12月の売上を教えて」と尋ねる。確認質問があったらその内容を保存し、回答時の定義を記録する。

## Step 3　SQLと活動履歴を読む

Review SQL Query と Agent activity を開き、対象金額、日付列、取消条件を記録する。SQL Database User で SQL Executor が利用できれば読取SQLを照合する。

## 確認すること

売上全体の列は本教材に存在しない。「確定延長料」と定義し直した場合にだけ、12月の基準値1,800円と比較できる。

## 自力演習

返答が1,800円でも満点とできないのはどんな場合か。

## 解答例

質問の定義を確認していない場合、または根拠SQLを示せず偶然金額が一致した場合。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/deep-nl2sql-agents.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../../04-analysis/ch16/README.md)　｜　[次の章](../ch18/README.md)
