# 第30章　会話の記憶とトレースを確かめる

第7部　管理者実習

記憶は次の会話への入力候補、トレースは過去の実行記録です。同じ会話を題材にして、それぞれの画面で何が分かるか確かめます。

**始める前に**　Agent Memory対応の埋め込み設定と管理者権限。トレースを外部送信する環境では、研修用の収集先を用意する。

## Step 1　記憶用モデルを確認する

1.1　Application Settings → Agent Memory を開き、Default embedding model と設定上部の注意書きを読む。

1.2　この画面は設定後に選択モデルを変更できないと明記している。

1.3　研修環境の管理者が初期設定を済ませた場合のみ、演習フローのコピーで Agent Settings → Memory を有効にする。

![① 現在の既定モデルを読む。　② 変更するときは Configure を開く。](../../steps/memory-model.png)

図 30-1（1）　① 現在の既定モデルを読む。　② 変更するときは Configure を開く。

![Agent Memory のモデルを一度構成すると変更できない、という画面上の注意を読む。](../../steps/memory-fixed.png)

図 30-1（2）　Agent Memory のモデルを一度構成すると変更できない、という画面上の注意を読む。

## Step 2　別の会話で希望を確かめる

2.1　Memory Workbench → Store memory を開く。

2.2　Memory title は「研修用・金額の表示」、Memory detail は「あおばレンタルの研修では金額を税込の円で表示してください。」とする。

2.3　Agent は研修用の AobaResearchRules を選び Store memory を押す。

2.4　一覧で件数とタイトルを確認する。

2.5　会話での再利用を調べるには、同じユーザーで同じAgentの新規会話を開き、保存した希望が反映されたかを別に記録する。

![実機で保存した「研修用・金額の表示」。保存前は0件、保存後は1件。](../../steps/memory-one.png)

図 30-2　実機で保存した「研修用・金額の表示」。保存前は0件、保存後は1件。

## Step 3　収集された実行を探す

3.1　Application Settings → Observability で利用可能な収集設定を確認し、同じテストを時刻を控えてもう一度実行する。

3.2　Utilities → Observability で対応する実行を探す。

![① Traces に切り替え、調べる実行を選ぶ。](../../steps/trace-tab.png)

図 30-3　① Traces に切り替え、調べる実行を選ぶ。

## 確認すること

会話に希望を記入したこと、記憶が保存されたこと、次回の会話に反映したことを別々に記録する。演習の個人設定は終了後に対象記録だけを整理する。

## 自力演習

別の研修ユーザーでも同じ希望が現れることを成功条件にしてよいか。

## 解答例

ワークフローの永続記憶はユーザーとフローに対応する。同一ユーザーで開始した新規会話を検証対象にする。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/configure-agent-memory.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../ch29/README.md)　｜　[次の章](../ch31/README.md)
