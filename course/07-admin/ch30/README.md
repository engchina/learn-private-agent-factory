# 第30章　会話の記憶とトレースを確かめる

第7部　管理者実習

記憶は次の会話への入力候補、トレースは過去の実行記録です。同じ会話を題材にして、それぞれの画面で何が分かるか確かめます。

**始める前に**　Agent Memory対応の埋め込み設定と管理者権限。トレースを外部送信する環境では、研修用の収集先を用意する。

## Step 1　記憶用モデルを確認する

Application Settings → Agent Memory で対応する埋め込みモデルを設定する。既存ストアのモデルを変更する場合はベクトル次元の互換性を確認する。AobaDeskのコピーで Agent Settings → Memory を有効にする。

![① 現在の既定モデルを読む。　② 変更するときは Configure を開く。](../../steps/memory-model.png)

図 30-1　① 現在の既定モデルを読む。　② 変更するときは Configure を開く。

## Step 2　別の会話で希望を確かめる

同じ研修ユーザーで「金額は税込の円で表示してください」と伝える。Inspect Memoryで保存内容を確認した後、同じフローの新規会話でQ01を尋ねる。

## Step 3　収集された実行を探す

Application Settings → Observability で利用可能な収集設定を確認し、同じテストを時刻を控えてもう一度実行する。Utilities → Observability で対応する実行を探す。

![① Traces に切り替え、調べる実行を選ぶ。](../../steps/trace-tab.png)

図 30-3　① Traces に切り替え、調べる実行を選ぶ。

## 確認すること

会話に希望を記入したこと、記憶が保存されたこと、次回の会話に反映したことを別々に記録する。演習の個人設定は終了後に対象記録だけを整理する。

## 自力演習

別の研修ユーザーでも同じ希望が現れることを成功条件にしてよいか。

## 解答例

ワークフローの永続記憶はユーザーとフローに対応する。同一ユーザーで開始した新規会話を検証対象にする。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/configure-agent-memory.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../ch29/README.md)　｜　[次の章](../ch31/README.md)
