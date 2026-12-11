# 第2章　注文DB・規約ファイル・知識ストアを用意する

第1部　初期設定

同じ会社の資料でも、注文は表、規約はPDFです。さらに、用語や表の関連を保存する領域を用意します。

**始める前に**　演習専用スキーマ、対応するDB接続資格情報、配布教材を用意する。mTLS必須のADBでは対象インスタンスのWalletを使う。

## Step 1　Wallet でDBを登録する

Data Sources → Add data source → Database を開く。名称を Aoba Rental DB とし、Wallet 接続ならZIPを選んでサービス別名を指定する。接続ユーザーとパスワードを入力し、Test connection → Add database source を実行する。

![① DB接続を表示する。　② PDFを扱うときは File sources に切り替える。](../../steps/source-list.png)

図 2-1（1）　① DB接続を表示する。　② PDFを扱うときは File sources に切り替える。

![① 対象のADBに合わせて Wallet を選ぶ。](../../steps/source-type.png)

図 2-1（2）　① 対象のADBに合わせて Wallet を選ぶ。

![① 対象DBの Wallet ZIP を選ぶ。](../../steps/wallet-upload.png)

図 2-1（3）　① 対象DBの Wallet ZIP を選ぶ。

![① 接続を試す。　② 成功後に Add database source で登録する。](../../steps/source-actions.png)

図 2-1（4）　① 接続を試す。　② 成功後に Add database source で登録する。

## Step 2　規約PDFを分けて登録する

File sources 用に追加画面を開き、教材の「規約/貸出規約・新版.pdf」を登録する。旧版と法人特約は識別できる別ソースとして準備する。回答を採点するCSVは登録対象から外す。

![① File system に切り替え、下の検索欄で資料を探す。](../../steps/rag-files.png)

図 2-2　① File system に切り替え、下の検索欄で資料を探す。

## Step 3　知識ストアとDBを対応づける

AI knowledge store で演習に使えるストアを選び、業務DBとの関連を確認する。Knowledge Workbench のグラフ作成で同じストアとDBを選べるようにする。

![① 知識ストア　② 対象DB　③ 埋め込みモデル。図の初期値を使うかは研修環境に合わせて判断する。](../../steps/graph-config.png)

図 2-3　① 知識ストア　② 対象DB　③ 埋め込みモデル。図の初期値を使うかは研修環境に合わせて判断する。

## 確認すること

DB一覧の接続名・状態、ファイル名、知識ストアとDBの組を記録する。DBの登録が成功しても表の中身は別途投入する。

## 自力演習

OCI Object Storageに規約を置いた場合、どのタブを使うか。今回のPDF版と違う前提を一つ挙げる。

## 解答例

OCI object storage を選ぶ。対象バケットとオブジェクトの読み取り権限が必要になる。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/database.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../ch01/README.md)　｜　[次の章](../ch03/README.md)
