# 第25章　規約と台帳を結び、延長可否を答える

第6部　フロー開発

同じ1,200円の注文でも、次の予約が入っていれば延長できません。手順を「注文照合→予約判定→料金→出典」に固定します。

**始める前に**　第24章の受付フロー、AobaRentalRules、研修用DB接続を用意する。第13章の初期投入を済ませ、AOBA_DESK が8行になることを確認する。

**実機確認の範囲**　AobaDeskIntake を複製し AobaDesk と命名した。RAG Agent に AobaRentalRules を指定して中央の Tools に結線し保存した。草稿のPlaygroundでR101の標準日額を尋ね、1,200円（税込）・規約第2条という応答を得た。予約競合の照会と統合判定の検証には台帳ツールも必要。

## Step 1　台帳と規約のツールを組み込む

1.1　My Custom Flows で AobaDeskIntake の操作メニューから Clone を選ぶ。

1.2　複製を開き、名前を AobaDesk に変更する。

1.3　元の受付版を閉じ、作業先が AobaDesk であることを確認する。

1.4　Data Analysis Agents → Create agent で第2章の接続と AOBA_DESK を選び、AobaDeskLedger として作成・公開する。

1.5　AobaDesk のキャンバスで Tools から Data Analysis Agent と RAG Agent を追加する。

1.6　前者に AobaDeskLedger、後者に AobaRentalRules を選ぶ。

1.7　それぞれの Tool 出力を中央の Agent の Tools 入力に結ぶ。

1.8　Chat input → Agent → Chat output の受付用の配線も残す。

1.9　部品を追加するときは左の部品のつまみをキャンバスへドラッグし、見出しが RAG Agent または Data Analysis Agent になったことを確認する。

![受付版の下書きが別行にできる。コピーの Edit から名前を変更する。](../../steps/hd-flow-copy.png)

図 25-1（1）　受付版の下書きが別行にできる。コピーの Edit から名前を変更する。

![複製した業務版 AobaDesk。編集先の名前を確認する。](../../steps/hd-flow-business.png)

図 25-1（2）　複製した業務版 AobaDesk。編集先の名前を確認する。

![業務版に AobaRentalRules を選択した RAG Agent を追加し、Tool 出力を中央の Tools に接続した状態。](../../steps/hd-business-rag.png)

図 25-1（3）　業務版に AobaRentalRules を選択した RAG Agent を追加し、Tool 出力を中央の Tools に接続した状態。

## Step 2　判定の順序を指定する

2.1　Custom instructions に次の文を入力する。

2.2　「注文番号と希望返却日が不足したら先に尋ねる。揃ったら台帳ツールで注文と希望日に一致する行を調べる。規約ツールで適用条項を検索する。確定予約と重なるときは予約番号を説明する。追加料金が未確定なら担当者に照会し、見積もりは保留する。回答には注文番号、対象日、判定、根拠を含める。」RAG Agent ノードの選択を第8章の AobaContractRules に変更して保存する。

![業務草稿の RAG Agent は AobaContractRules を参照する。](../../steps/hd-business-contract.png)

図 25-2　業務草稿の RAG Agent は AobaContractRules を参照する。

## Step 3　二日目の予約まで確かめる

3.1　Playground を開き「基準日は2026年12月11日。R101を12月12日まで延長したい。税込の追加料金と根拠を教えてください」と送る。

3.2　ツール呼出の注文番号と希望日、返った1行、最終回答を写す。

3.3　Q02ではR102と12月12日、Q06ではR101と12月13日を入力し、新しい会話で比較する。

3.4　Q01は1,200円、Q02はB01、Q06は2日目のB03が照合点。

3.5　差が出たら第13章のビューとStep 2の指示を順に確認し、同じ入力でもう一度試す。

![AobaDesk の規約ツールを接続した草稿への質問と実回答。R101の標準日額1,200円、根拠は第2条。予約照会はこの実行の対象外。](../../steps/hd-business-rate.png)

図 25-3（1）　AobaDesk の規約ツールを接続した草稿への質問と実回答。R101の標準日額1,200円、根拠は第2条。予約照会はこの実行の対象外。

![規約に関する実回答の拡大。日額と引用した条項を原本で照合する。](../../steps/hd-business-rate-detail.png)

図 25-3（2）　規約に関する実回答の拡大。日額と引用した条項を原本で照合する。

![R103の実回答。1日900円（税込）、法人特約第1条。予約確認は別工程。](../../steps/hd-business-corp.png)

図 25-3（3）　R103の実回答。1日900円（税込）、法人特約第1条。予約確認は別工程。

**教材の照合値　希望日ごとの判定**

| 注文 | 希望日 | 予約競合 | 判定 |
|---|---|---|---|
| R101 | 12月12日 | 0件 | 1,200円 |
| R101 | 12月13日 | 1件 | 延長不可 |
| R102 | 12月12日 | 1件 | 延長不可 |

## 確認すること

Q01、Q02、Q06で注文・希望日・根拠が一致したら、AobaDesk を Publish する。My Custom Flows の一覧で業務版の名前と Published を確認する。ここから第35章へ直接進める。

## 自力演習

R104で予約競合がないとき、何を回答するか。

## 解答例

個別契約のため金額は担当者照会。NULLを0円として見積もらない。

[この章の実習ファイル](../../../実習/演習SQL/25_窓口照会.sql)

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/agent-builder-components.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../ch24/README.md)　｜　[次の章](../ch26/README.md)
