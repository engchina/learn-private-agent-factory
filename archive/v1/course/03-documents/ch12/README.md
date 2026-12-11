# 第12章　Prompt Labで回答形式を比較する

第3部　文書活用

「丁寧に回答して」だけでは、未確認の予約を見落とすことがあります。根拠を固定し、指示文の効果だけを調べます。

**始める前に**　生成モデルを選べること。第11章で照合済みの短い根拠文を用意する。

**実機確認の範囲**　同じモデルで指示を変えて二回生成した。初回は確定予約の有無で説明が分かれ、二回目は料金・確認事項・根拠の三項目が返った。図と自分の回答を照合する。

## Step 1　指示を加えずに一度生成する

1.1　Prompt Lab で Test name を AobaBaseline とし、大阪の生成モデルを選ぶ。

1.2　「根拠：標準契約のプロジェクターは1日1,200円。確定予約と重なると延長できません。質問：明日まで延長できますか。」と入力し、Generate を押す。

1.3　応答が予約の有無を条件に分けているかを読み、Save test で一回目を保存する。

![Prompt Lab の全景。左のメニューから入り、本文に示した項目を選ぶ。](../../steps/hd-prompt-lab.png)

図 12-1　Prompt Lab の全景。左のメニューから入り、本文に示した項目を選ぶ。

## Step 2　回答の順序を指定して再生成する

2.1　Max Tokens と Top P を前回と同じ値に保つ。

2.2　同じ根拠と質問の末尾に「料金／確認が必要な情報／根拠の順に、各項目を一行ずつ日本語で答えてください。予約照会が済むまでは可否を断定しないでください。」と加え、Generate を押す。

2.3　Latest と Previous で回答の構成を比べる。

![Advanced Settings で Max Tokens と Top P を確認する。](../../steps/hd-prompt-advanced.png)

図 12-2　Advanced Settings で Max Tokens と Top P を確認する。

## Step 3　二つの試行を保存して採点する

3.1　二回目の条件に AobaStructured と名前を付け、Save test を押す。

3.2　既存テストの更新になる場合は New test で同じ入力・設定を複製して保存する。

3.3　Saved Tests から二件を開き、料金、条件、追加質問に各1点を付ける。

![Saved Tests に AobaStructured と AobaBaseline が並び、保存後に再度開ける。](../../steps/hd-prompt-both.png)

図 12-3　Saved Tests に AobaStructured と AobaBaseline が並び、保存後に再度開ける。

## 確認すること

改善の根拠は文章の長さではなく、1,200円・確定予約・注文番号という必要事項がそろうこと。

## 自力演習

質問に「R102」と書けば、生成モデルだけで受付可否を確定できるか。

## 解答例

予約台帳の照会結果が必要。番号を知ることと予約を検証することは別である。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/prompt-lab.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../ch11/README.md)　｜　[次の章](../../04-analysis/ch13/README.md)
