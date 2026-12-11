# 第10章　規約が改訂されたとき取り込みを更新する

第3部　文書活用

ファイルを更新した時刻、検索可能になった時刻、規約の適用日は異なります。料金の判定には適用日を使います。

**始める前に**　第9章の旧版データを保持する。新版を追加できる演習用ファイルソースを使う。

## Step 1　旧版と新版の差分を読む

旧版第2条と新版第2条を並べて、11月1,000円、12月1,200円という差分と適用日を控える。

![配布原本「貸出規約・旧版」の見出しと条文。枠内の第2条を照合する。](../../steps/doc-old2.png)

図 10-1（1）　配布原本「貸出規約・旧版」の見出しと条文。枠内の第2条を照合する。

![配布原本「貸出規約・新版」の見出しと条文。枠内の第2条を照合する。](../../steps/doc-rule2.png)

図 10-1（2）　配布原本「貸出規約・新版」の見出しと条文。枠内の第2条を照合する。

## Step 2　新版を取り込み直す

2.1　Ingestion Service で AobaRulesHistory の Actions → Edit を押す。

2.2　AobaRulesNov のチェックを残して AobaRulesDec を追加する。

2.3　Selected data sources (2) を確認して Next を押す。

2.4　埋め込みモデルが OsakaEmbed4 であることを確かめ、次の確認画面で Update ingestion を押す。

![既存の v2 を Edit で開いた状態。旧版と新版の2件を照合する。](../../steps/hd-ingest-two.png)

図 10-2　既存の v2 を Edit で開いた状態。旧版と新版の2件を照合する。

## Step 3　更新後の成果物を特定する

3.1　一覧で AobaRulesHistory を展開する。

3.2　旧版だけを取り込んだ Version 1 と、2 sources を含む Version 2 を比較する。

3.3　処理中は新しい版に Active が付くまで待ち、Completed と Active v2 を確認する。

![展開した履歴。Version 2 のソース数、分割条件、OsakaEmbed4 を読み取る。](../../steps/hd-ingestion-versions.png)

図 10-3　展開した履歴。Version 2 のソース数、分割条件、OsakaEmbed4 を読み取る。

## 確認すること

旧版と新版を読み分けるため、質問文に対象日を含めた検証対を用意する。

## 自力演習

更新に失敗したとき、利用中のAgentが新版を答えてよいか。

## 解答例

直前の成功済み成果物が使われうる。新版の準備完了と引用を確認するまで新版対応を宣言しない。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/ingestion-service.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../ch09/README.md)　｜　[次の章](../ch11/README.md)
