# 第10章　規約が改訂されたとき取り込みを更新する

第3部　文書活用

ファイルを更新した時刻、検索可能になった時刻、規約の適用日は異なります。料金の判定には適用日を使います。

**始める前に**　第9章の旧版データを保持する。新版を追加できる演習用ファイルソースを使う。

## Step 1　旧版と新版の差分を読む

旧版第2条と新版第2条を並べて、11月1,000円、12月1,200円という差分と適用日を控える。

![貸出規約・旧版・第2条（配布PDF抜粋）。新版と単価を比較する。](../../steps/old2.png)

図 10-1（1）　貸出規約・旧版・第2条（配布PDF抜粋）。新版と単価を比較する。

![貸出規約・新版・第2条（配布PDF抜粋）。適用日と「1台につき1暦日」を照合する。](../../steps/rule2.png)

図 10-1（2）　貸出規約・新版・第2条（配布PDF抜粋）。適用日と「1台につき1暦日」を照合する。

## Step 2　新版を取り込み直す

2.1　Ingestion Service で AobaRulesHistory の Actions → Edit を押す。

![対象の Actions から Edit を開く。元のソースを維持したまま新版を追加する。](../../steps/ingest-edit.png)

図 10-2（1）　対象の Actions から Edit を開く。元のソースを維持したまま新版を追加する。

2.2　AobaRulesNov のチェックを残して AobaRulesDec を追加する。

2.3　Selected data sources (2) を確認して Next を押す。

![旧版と新版の二件が選択されている。](../../steps/ingest-two.png)

図 10-2（2）　旧版と新版の二件が選択されている。

2.4　埋め込みモデルが OsakaEmbed4 であることを確かめ、次の確認画面で Update ingestion を押す。

![Update ingestion で変更を適用する。](../../steps/ingest-update.png)

図 10-2（3）　Update ingestion で変更を適用する。

## Step 3　更新後の成果物を特定する

3.1　一覧で AobaRulesHistory を展開する。

3.2　旧版だけを取り込んだ Version 1 と、2 sources を含む Version 2 を比較する。

3.3　処理中は新しい版に Active が付くまで待ち、Completed と Active v2 を確認する。

![更新後の実機表示。Version 2、2 sources、Active の三つを照合する。](../../steps/ingest-v2.png)

図 10-3　更新後の実機表示。Version 2、2 sources、Active の三つを照合する。

## 確認すること

旧版と新版を読み分けるため、質問文に対象日を含めた検証対を用意する。

## 自力演習

更新に失敗したとき、利用中のAgentが新版を答えてよいか。

## 解答例

直前の成功済み成果物が使われうる。新版の準備完了と引用を確認するまで新版対応を宣言しない。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/ingestion-service.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../ch09/README.md)　｜　[次の章](../ch11/README.md)
