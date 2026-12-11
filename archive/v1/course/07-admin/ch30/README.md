# 第30章　会話の記憶とトレースを確かめる

第7部　管理者実習

記憶は次の会話への入力候補、トレースは過去の実行記録です。同じ会話を題材にして、それぞれの画面で何が分かるか確かめます。

**始める前に**　Agent Memory対応の埋め込み設定と管理者権限。トレースを外部送信する環境では、研修用の収集先を用意する。

## Step 1　記憶用モデルを確認する

1.1　Application Settings → Agent Memory を開く。

1.2　Default embedding model と構成後の制限を読む。

1.3　構成済みならモデル名を記録してStep 2に進む。

1.4　専用環境の初回構成では選択したモデルを後から変更できない点を確認してから Configure を使う。

![Application Settings の全景。左のメニューから入り、本文に示した項目を選ぶ。](../../steps/hd-application-settings-agent-memory.png)

図 30-1　Application Settings の全景。左のメニューから入り、本文に示した項目を選ぶ。

## Step 2　別の会話で希望を確かめる

2.1　Memory Workbench → Store memory を開く。

2.2　Memory title は「研修用・金額の表示」、Memory detail は「あおばレンタルの研修では金額を税込の円で表示してください。」とする。

2.3　Agent は研修用の AobaResearchRules を選び Store memory を押す。

2.4　一覧で件数とタイトルを確認する。

2.5　会話での再利用を調べるには、同じユーザーで同じAgentの新規会話を開き、保存した希望が反映されたかを別に記録する。

![AobaResearchRules の記憶に、教材の金額表示の希望が1件ある。](../../steps/hd-memory-ready.png)

図 30-2　AobaResearchRules の記憶に、教材の金額表示の希望が1件ある。

## Step 3　収集された実行を探す

3.1　Application Settings → Observability で利用可能な収集設定を確認し、同じテストを時刻を控えてもう一度実行する。

3.2　Utilities → Observability で対応する実行を探す。

![Application Settings の全景。左のメニューから入り、本文に示した項目を選ぶ。](../../steps/hd-application-settings-observability.png)

図 30-3　Application Settings の全景。左のメニューから入り、本文に示した項目を選ぶ。

## 確認すること

会話に希望を記入したこと、記憶が保存されたこと、次回の会話に反映したことを別々に記録する。演習の個人設定は終了後に対象記録だけを整理する。

## 自力演習

別の研修ユーザーでも同じ希望が現れることを成功条件にしてよいか。

## 解答例

ワークフローの永続記憶はユーザーとフローに対応する。同一ユーザーで開始した新規会話を検証対象にする。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/configure-agent-memory.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../ch29/README.md)　｜　[次の章](../ch31/README.md)
