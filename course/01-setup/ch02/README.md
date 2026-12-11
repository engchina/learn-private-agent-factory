# 第2章　注文DB・規約ファイル・知識ストアを用意する

第1部　初期設定

同じ会社の資料でも、注文は表、規約はPDFです。さらに、用語や表の関連を保存する領域を用意します。

**始める前に**　演習専用スキーマ、対応するDB接続資格情報、配布教材を用意する。mTLS必須のADBでは対象インスタンスのWalletを使う。

## Step 1　Wallet でDBを登録する

1.1　Data Sources → Add data source → Database を開く。

1.2　名称を Aoba Rental DB とし、Wallet 接続ならZIPを選んでサービス別名を指定する。

1.3　接続ユーザーとパスワードを入力し、Test connection → Add database source を実行する。

![データソース一覧の2件が connected。Suite AIDP Select AI が研修用に登録した接続。](../../steps/hd-adb-connected.png)

図 2-1　データソース一覧の2件が connected。Suite AIDP Select AI が研修用に登録した接続。

## Step 2　規約PDFを分けて登録する

2.1　Data Sources → File sources → Add data source を開く。

2.2　Source type が File Source であることを確認する。

2.3　Source name に AobaRulesDec、Description に「研修用の架空資料。2026年12月版。」と入力する。

2.4　Upload files from your system で 貸出規約・新版.pdf を選ぶ。

2.5　ファイル名を確認して Add file source を押す。

2.6　旧版は AobaRulesNov、法人特約は AobaCorporateTerms として別々に登録し、各ファイルの Completed を確認する。

![教材3件の名称と uploaded を照合する。索引作成の完了は第9章で確かめる。](../../steps/hd-files-done.png)

図 2-2（1）　教材3件の名称と uploaded を照合する。索引作成の完了は第9章で確かめる。

![同じ画面の名前列と状態列を横に並べた拡大。上から新版、法人特約、旧版。](../../steps/hd-files-done-columns.png)

図 2-2（2）　同じ画面の名前列と状態列を横に並べた拡大。上から新版、法人特約、旧版。

## Step 3　知識ストアとDBを対応づける

3.1　Data Sources → AI Knowledge Stores から追加画面を開く。

3.2　名前に AobaKnowledge、説明に「研修用の業務知識」、タイプに Oracle を指定する。

3.3　研修DBの Wallet、サービス名と接続資格情報を入力し、Test connection を押す。

3.4　Link database sources で第1ステップで登録した接続を選んで保存する。

3.5　実機では接続テストに成功し、保存時に CTXAPP と CTXSYS.CTX_DDL の EXECUTE 権限を求められた。

3.6　同じエラーの場合はDB管理者に表示内容を渡し、付与後に保存を再試行する。

3.7　一覧に AobaKnowledge が現れたことを確認して第18章へ進む。

![Data Sources の全景。左のメニューから入り、本文に示した項目を選ぶ。](../../steps/hd-data-sources-ai-knowledge-store.png)

図 2-3　Data Sources の全景。左のメニューから入り、本文に示した項目を選ぶ。

## 確認すること

DB一覧の接続名・状態、ファイル名、知識ストアとDBの組を記録する。DBの登録が成功しても表の中身は別途投入する。

## 自力演習

OCI Object Storageに規約を置いた場合、どのタブを使うか。今回のPDF版と違う前提を一つ挙げる。

## 解答例

OCI object storage を選ぶ。対象バケットとオブジェクトの読み取り権限が必要になる。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/database.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../ch01/README.md)　｜　[次の章](../ch03/README.md)
