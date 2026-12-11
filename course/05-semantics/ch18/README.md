# 第18章　業務注釈で列を読みやすくする

第5部　業務知識とDeep NL2SQL

「状態」はどの表にもあり得ます。貸出明細の取消と請求の取消を、異なる意味として記述しましょう。

**始める前に**　第2章で登録したDBの接続利用権と、第13章で自分のスキーマに作成した表を用意する。注釈を一元管理するときはDBにAI Knowledge Storeを関連付ける。

**実機確認の範囲**　大阪の画面ではスキーマ候補が0件。表グループの保存は未検証。Oracle Textの権限エラーを確認したのは第2章の知識ストア保存時。

## Step 1　対象の表と列を選ぶ

1.1　Annotation Workbench で研修用DBと表の所有スキーマを選ぶ。

1.2　パッケージ導入を求められたら、専用スキーマの CREATE SESSION・TABLE・VIEW・SEQUENCE・PROCEDURE 権限と表領域の割当てを確認し、Install packages の完了を待つ。

1.3　Tables → 請求 → 延長料円 を開き「確定した請求行の税込延長料」と入力して Save description を押す。

1.4　UNITS に「日本円」を追加する。

![Annotation Workbench の全景。左のメニューから入り、本文に示した項目を選ぶ。](../../steps/hd-annotation-workbench.png)

図 18-1　Annotation Workbench の全景。左のメニューから入り、本文に示した項目を選ぶ。

## Step 2　状態の値とキーを説明する

2.1　状態の許容値に「確定」「取消」とそれぞれの意味を記述する。

2.2　注文番号には注文表と関連するキーであることを記す。

[台帳照合の実習ファイル](../../../実習/台帳を照合.py)　教材ZIPを展開し、ルートで python 実習/台帳を照合.py を起動する。表示されたローカルURLを開き、下図の演習名と入力値で「照合する」を押す。「実行するSQL」を開くと問い合わせ式を読める。

![教材「台帳照合」　請求の状態と金額を読む。入力条件と結果表を見比べる。](../../steps/hd-sheet-invoice.png)

図 18-2　教材「台帳照合」　請求の状態と金額を読む。入力条件と結果表を見比べる。

## Step 3　グループの構成を確認する

3.1　Schema Dashboard から Create table group を開く。

3.2　AobaBillingTables と入力し、注文・請求の2表を選んで Submit。

3.3　Table Groups から開き直して2表を照合する。

3.4　No schemas found のときはデータソースの利用権と所有スキーマを確認し、データソース一覧を更新する。

3.5　大阪の画面ではストア構成の確認も案内された。

## 確認すること

SELECTでI04を調べ、注釈を付けたあとも元行の状態は取消、金額は1,200円であることを確認する。

## 自力演習

「確定行だけを請求月で合計する」はどこに整理するか。

## 解答例

個別列の単位に加え、第19章のトピックに集計ルールとして登録すると定義を共有できる。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/annotation-workbench.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../ch17/README.md)　｜　[次の章](../ch19/README.md)
