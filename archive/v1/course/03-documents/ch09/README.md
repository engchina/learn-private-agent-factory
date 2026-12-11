# 第9章　規約を再利用できる取り込みにする

第3部　文書活用

Deep Research RAG は完了した取り込みを利用します。ファイル名が一覧に出ただけでは資料を選べない場合があります。

**始める前に**　旧版・新版・法人特約のファイルを識別できるように準備し、OsakaEmbed4 を選択できること。

**実機確認の範囲**　実機で2件の取り込みを作成。OsakaEmbed4 (OCI) を使い、どちらも Completed を確認した。

## Step 1　初回の取り込み対象を選ぶ

1.1　Ingestion Service → Create new ingestion を開く。

1.2　初回は旧版規約だけを含むソースを選び、AobaRulesHistory と名づける。

![旧版 AobaRulesNov を選び、選択件数が1件になったところ。](../../steps/hd-ingest-nov.png)

図 9-1　旧版 AobaRulesNov を選び、選択件数が1件になったところ。

## Step 2　分割条件を記録して開始する

2.1　Ingestion name に AobaRulesHistory、説明に「研修用の貸出規約・旧版」と入力する。

2.2　Split by は Characters、Maximum chunk size は 500、Split condition は Recursively、Normalize は All とする。

2.3　Preparation strategy は Vector indexing。

2.4　Embedding model を OsakaEmbed4 (OCI) に切り替える。

2.5　Next を押し、Review ingestion に OsakaEmbed4 と表示されたら Create ingestion を押す。

![分割は500文字・再帰的、Normalize は All。埋め込みには OsakaEmbed4 を選ぶ。](../../steps/hd-ingest-settings.png)

図 9-2　分割は500文字・再帰的、Normalize は All。埋め込みには OsakaEmbed4 を選ぶ。

## Step 3　法人特約を別に取り込む

3.1　同じ提供元・モデルで法人特約用の AobaCorporate を作成する。

3.2　各取り込みが COMPLETED となり、利用可能な成果物ができたことを確認する。

![2件とも Completed。版は AobaCorporate が v1、AobaRulesHistory が v2。](../../steps/hd-ingestion-done.png)

図 9-3　2件とも Completed。版は AobaCorporate が v1、AobaRulesHistory が v2。

## 確認すること

二つの取り込みの名前、モデル、完了時刻を記録する。途中の EMBEDDING や INDEXING は完了扱いにしない。

## 自力演習

旧版の文章が何を根拠に検索されるか、第2条の確認用質問を用意する。

## 解答例

「2026年11月中の標準契約1台1日の延長料は？」とし、期待値を1,000円にする。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/ingestion-service.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../ch08/README.md)　｜　[次の章](../ch10/README.md)
