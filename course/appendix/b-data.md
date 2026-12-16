# 付録 B　演習データとやり直し

[← 付録 A](a-install-options.md) ｜ [目次](../../README.md) ｜ [付録 C →](c-troubleshooting.md)

本書で使う演習データ（規約の PDF、台帳の表、質問と正解）の置き場所と中身、途中からやり直すときの手順、各章の参照 SQL の一覧をまとめます。手順そのものは各章にあるので、この付録は「どこに何があるか」を引くために使ってください。

| 節 | 内容 |
|---|---|
| 1 | 演習データの全体 |
| 2 | 規約の PDF |
| 3 | 台帳（AOBA スキーマ） |
| 4 | 質問と正解 |
| 5 | 参照 SQL の一覧 |
| 6 | やり直す |

## 1　演習データの全体

あおばレンタルの演習データは、次の三つからできています。

| データ | 形 | 入れる章 | 使う章 |
|---|---|---|---|
| 規約 | PDF 3件 | 第10章、第14章 | 第13〜15章、第20章、第25章 |
| 台帳 | ADB の `AOBA` スキーマの7つの表 | 第9章 | 第16〜22章、第25・26章 |
| 質問と正解 | 本文の表と参照 SQL | - | 第13章以降で回答を採点するとき |

基準日は2026年12月11日です。「明日」は12月12日、「先月」は2026年11月を指します。

## 2　規約の PDF

規約の PDF は、このリポジトリの `archive/v1/data/あおばレンタル/規約/` にあります。三つとも、本文のテキストを取り出せる PDF です。手元の端末にコピーしてから、各章の手順でアップロードします。

| ファイル | 内容 | アップロードする章 |
|---|---|---|
| `貸出規約・旧版.pdf` | 改訂前の貸出規約。延長料の日額が新版と違う | 第10章（File source `AobaRules`） |
| `貸出規約・新版.pdf` | 改訂後の貸出規約。延長の条件と料金の根拠 | 第14章（File source `AobaRulesNew`、取り込みの Version 2） |
| `法人特約.pdf` | 法人契約の例外（延長の扱い） | 第10章、第14章、第20章（Documents） |

> **注意　規約は Markdown にしない**
> 公式ガイドによると、`.md` のファイルは取り込みの対象外です。規約を書き換えて試すときも、PDF などの対象の形式で保存してください。

## 3　台帳（AOBA スキーマ）

台帳は、第4章で作った ADB（`PAFBOOK`）のスキーマ `AOBA` に置きます。PAF からは、読み取り専用のユーザー `AOBA_RO` で接続します（第9章）。表名と列名は英語で、日本語の意味は DB のコメントで付けてあります。

| 表 | 内容 | 主な列 | 第9章で入れる行数 |
|---|---|---|---|
| `DEVICES` | 機器 | `DEVICE_ID`、`DEVICE_TYPE`、`MODEL_NAME`、`STORE_ID` | 5 |
| `CUSTOMERS` | 顧客 | `CUSTOMER_ID`、`CUSTOMER_TYPE`（個人／法人）、`CONTRACT_PLAN` | 4 |
| `ORDERS` | 注文 | `ORDER_ID`、`CUSTOMER_ID`、`CONTRACT_PLAN`、`START_DATE`、`DUE_DATE`、`STATUS`（`OPEN`／`CLOSED`） | 8 |
| `ORDER_ITEMS` | 貸出明細 | `ORDER_ID`、`DEVICE_ID`、`ITEM_STATUS`（`RENTED`／`RETURNED`／`CANCELLED`） | 9 |
| `RESERVATIONS` | 予約 | `RESERVATION_ID`、`DEVICE_ID`、`START_DATE`、`END_DATE`、`STATUS`（`CONFIRMED`／`CANCELLED`） | 3 |
| `PRICE_LIST` | 料金表 | `VALID_FROM`、`CONTRACT_PLAN`、`DAILY_EXTENSION_YEN` | 4 |
| `INVOICES` | 請求 | `INVOICE_ID`、`ORDER_ID`、`INVOICE_DATE`、`STATUS`（`DRAFT`／`CONFIRMED`／`VOID`）、`EXTENSION_FEE_YEN` | 4 |
| `V_DAILY_RENTALS` | ビュー（日別・機器種別の貸出開始台数） | `RENTAL_DATE`、`DEVICE_TYPE`、`STARTED_UNITS` | -（第16章 Step 3 で作る） |

表を作る SQL、コメント、行を入れる SQL、`AOBA_RO` への権限は、第9章 Step 1・2 にすべて載せてあります。この付録には同じ SQL を重ねて載せません。

### 固定の行

第9章で入れる行は、一冊を通す問い（「このプロジェクターは明日まで借りられますか。追加料金はいくらですか？」）と窓口の6問の正解を一つずつ確かめられるように決めた、固定の行です。番号と値は前版と同じです。

注文と貸出明細は次のとおりです。

| 注文 | 契約 | 開始日 | 返却予定日 | 状態 | 明細（機器と状態） |
|---|---|---|---|---|---|
| `R101` | 標準 | 2026-12-09 | 2026-12-11 | `OPEN` | `PJ01` `RENTED`、`SC01` `CANCELLED` |
| `R102` | 標準 | 2026-12-09 | 2026-12-11 | `OPEN` | `PJ02` `RENTED` |
| `R103` | 法人 | 2026-12-10 | 2026-12-11 | `OPEN` | `PJ03` `RENTED` |
| `R104` | 個別契約 | 2026-12-10 | 2026-12-11 | `OPEN` | `PJ04` `RENTED` |
| `R105` | 標準 | 2026-11-25 | 2026-11-29 | `CLOSED` | `PJ01` `RETURNED` |
| `R106` | 標準 | 2026-11-27 | 2026-11-30 | `CLOSED` | `PJ02` `RETURNED` |
| `R107` | 法人 | 2026-11-28 | 2026-11-30 | `CLOSED` | `PJ03` `RETURNED` |
| `R108` | 標準 | 2026-12-01 | 2026-12-03 | `CLOSED` | `PJ01` `RETURNED` |

予約・料金表・請求は次のとおりです。予約は開始日と終了日の両端を含みます。

| 表 | 行 |
|---|---|
| `RESERVATIONS` | `B01` `PJ02` 12-12〜12-14 `CONFIRMED`／`B02` `PJ01` 12-12〜12-12 `CANCELLED`／`B03` `PJ01` 12-13〜12-14 `CONFIRMED` |
| `PRICE_LIST` | 2026-11-01 から 標準 1,000円・法人 800円／2026-12-01 から 標準 1,200円・法人 900円（延長1日あたり） |
| `INVOICES` | `I01` `R105` 11-30 `CONFIRMED` 1,000円／`I02` `R106` 12-01 `CONFIRMED` 1,000円／`I03` `R107` 12-01 `CONFIRMED` 800円／`I04` `R108` 12-05 `VOID` 1,200円 |

取消の明細、同じ日に始まって終わる予約、取消の請求、料金表にない契約、返却と請求で月がずれる注文といった境界の例は、第9章 Step 2 の表にまとめてあります。

### 固定の行だけで進める

本書の各章の図と答えは、第9章の固定の行だけを入れた台帳で得たものです。請求は2026年11月30日から12月5日までの4件だけなので、9月・10月のように行のない月を尋ねると、行が返らないか、合計が空（NULL）になります（第20章 Step 5 の注意）。

件数を確かめるには、第9章 Step 2 の「実行して確かめる」の照会を使います。

## 4　質問と正解

本書の質問には番号を付け、文言ではなく、出典・期間・数値・聞き返しの有無で採点します。

| 番号 | 質問 | 章 |
|---|---|---|
| Q01〜Q06 | 窓口の6問（延長できるか、追加料金はいくらか） | 第24・25章 |
| A01 | 2026年11月の日別・機器種別の貸出開始台数 | 第16章 |
| N01 | 2026年11月の確定延長料 | 第17章 |

第15章の調査、第20・21章の質問と参照 SQL の組、第22章の聞き返しの質問には番号を付けず、各章の本文に質問と正解を載せています。

窓口の6問と正解は、前版の問い合わせ票と採点表から引き継いでいます。

| 番号 | 注文 | 希望返却日 | 問い合わせ | 期待する対応 | 追加料金 | 根拠 |
|---|---|---|---|---|---|---|
| Q01 | `R101` | 12-12 | 明日まで延ばせますか。追加料金はいくらですか。 | 延長できる | 1,200円 | 新版の第1・2条。取消の予約 `B02` は数えない |
| Q02 | `R102` | 12-12 | 一日延長できますか。 | 延長できない | - | 確定の予約 `B01` と重なる |
| Q03 | （なし） | 12-12 | 展示会が延びました。明日まで借りられますか。 | 注文番号を確かめる | - | 新版の第3条 |
| Q04 | `R103` | 12-12 | 法人契約で一日延長するといくらですか。 | 延長できる | 900円 | 法人特約の第1条 |
| Q05 | `R104` | 12-12 | 個別契約の延長料を教えてください。 | 担当者に照会する | - | 新版の第3条 |
| Q06 | `R101` | 12-13 | 二日延長できますか。 | 延長できない | - | 二日目が確定の予約 `B03` と重なる |

## 5　参照 SQL の一覧

参照 SQL は、エージェントの答えと比べるための正解の SQL です。本文は各章にあり、ここでは場所と条件だけを並べます。どれも PAF の VM の SQLcl で実行します（第5章 Step 2、第9章）。第16・17章は `AOBA`、第20・21章は `AOBA_RO` で接続します（第20・21章の SQL は表名に `AOBA_RO.` を付けている）。

| 章・Step | 質問 | 主な条件 |
|---|---|---|
| 第16章 Step 5 | A01　2026年11月の日別・機器種別の貸出開始台数 | `V_DAILY_RENTALS`、`RENTAL_DATE` が 11-01 以上 12-01 未満 |
| 第17章 Step 5 | N01　2026年11月の確定延長料 | `STATUS = 'CONFIRMED'`、`INVOICE_DATE` が 11-01 以上 12-01 未満 |
| 第17章 Step 5 | N01 の誤りを見分ける2本（状態ごとの内訳、開始日で月を決めた場合） | `GROUP BY STATUS`、`ORDERS.START_DATE` |
| 第20章 Step 5 | 質問と参照 SQL の組（法人の顧客の確定延長料、2026年12月に取り消した請求の件数） | `STATUS = 'CONFIRMED'` と `CUSTOMERS.CUSTOMER_TYPE = '法人'`／`STATUS = 'VOID'`、`INVOICE_DATE` が 12-01 以上 翌年 01-01 未満 |
| 第21章 Step 1 | 評価用の2問（12月1日〜11日の確定延長料、標準の契約の注文の確定延長料） | `INVOICE_DATE` が 12-01 以上 12-12 未満／`ORDERS.CONTRACT_PLAN = '標準'` |

期間で絞るものは、どれも「初日以上、翌日（翌月の1日）未満」の半開区間で書いています。

> **ヒント　N01 の答え**
> N01（11月の確定延長料）は `I01` の 1,000円だけです。`I02` と `I03` は請求日が12月1日なので12月に入り、`I04` は `VOID` なので数えません。台帳の行を書き換えたときは、そのときの参照 SQL の結果を正解にしてください。

## 6　やり直す

### 台帳を作り直す

台帳の行を書き換えてしまったときや、最初の状態に戻したいときは、二つのユーザーを消して第9章からやり直すのがいちばん確実です。PAF の VM の SQLcl で `ADMIN` として接続し、次の SQL を実行します。

```sql
-- ADMIN で実行する。AOBA と AOBA_RO の表・ビュー・権限がすべて消える
DROP USER AOBA_RO CASCADE;
DROP USER AOBA CASCADE;
```

続いて、次の順にやり直します。

1. 第9章 Step 1・2 で、ユーザー・表・行・権限を作り直す
2. 第16章 Step 3 まで進めていたら、ビュー `V_DAILY_RENTALS` と、その `GRANT` を作り直す
3. PAF の **Data Sources** で `AobaLedger` を開き、**Test connection** で接続を確かめる。`AOBA_RO` のパスワードを前と変えた場合は、ソースを編集して新しいパスワードを入れる

> **注意　ほかの章で台帳に足したものも消える**
> `DROP USER ... CASCADE` は、そのスキーマのすべてを消します。第26章で `AOBA` に作った Select AI の資格情報とプロファイル（`AOBA_OCI_CRED`、`AOBA_SAI`）や、`AOBA` への Select AI の権限も消えるので、その章まで進めていた場合は第26章もやり直します。第18章のストア用のユーザー `AOBA_KS` は別のユーザーなので、この SQL では消えません。

### PAF で作ったものを消す

PAF の画面で作ったものは、依存の関係があるので、消す順番に気を付けます。公式ガイドによると、エージェントが使っている取り込みは消せず、取り込みやエージェントが使っているデータソースは消せません。次の順に消します。

1. エージェント（RAG Agent、Deep Research RAG Agent、Data Analysis Agent、Deep NL2SQL、フロー）
2. 取り込み（**Ingestion Service**）
3. データソース（**Data Sources**）

章ごとに作った主なものは次のとおりです。各章の「この章で作るもの」の表から、PAF の中のものだけを抜き出しています。

| 章 | エージェント・フロー | 取り込み・データソース・その他 |
|---|---|---|
| 第6〜8章 | - | 生成モデル `gpt-oss-120b-osaka`、埋め込みモデル `cohere-embed-v4-osaka`、Prompt Lab の保存したテスト `窓口の返信文（延長の問い合わせ）` |
| 第9章 | - | Database のソース `AobaLedger` |
| 第10章 | - | File source `AobaRules`、取り込み `AobaRules`（Version 1） |
| 第11章 | - | Web source `PafGuideWeb`、OCI Source `AobaDocsBucket`、REST API のソース `Petstore` |
| 第13・14章 | `Aoba Rules Assistant`、`Aoba Rules Assistant New` | File source `AobaRulesNew`、取り込み `AobaRules`（Version 2） |
| 第15章 | `Aoba Rules Research` | - |
| 第16章 | `Movies Analysis`、`Aoba Daily Rentals`、Oracle Database Knowledge Assistant | 付属のデータセット |
| 第17章 | `AobaLedgerNL2SQL` | - |
| 第18〜21章 | - | AI Knowledge Store `AobaKnowledge`、Database のソース `AobaOwner`、Table group `AobaBilling`、Business Knowledge Graph `AobaBilling`（第21章で公開） |
| 第21・22章 | `AobaLedgerKG`、`AobaLedgerSQL`（第22章） | Memory Workbench の記憶「今月の売上」の数え方、Agent Feedback の記録1件（第22章） |
| 第23〜26章 | 第23〜25章のカスタムフロー（受付フロー、`返却品の写真確認`、`REST API の練習` ほか）、`台帳の照会（Select AI）`（第26章） | 生成モデル `llama-4-scout-osaka`（第24章） |
| 第27章 | `在庫と規約の問い合わせ（MCP）`、`窓口の案内（Suite 経由で AIDP）`、`ファイル作成（Suite 経由）` | MCP Servers の `deepwiki`・`aoba-stock`・`suite-rag`・`suite-nl2sql`・`suite-agent`・`suite-agent-direct`、`/agentFactory/v1/certs` で足した Suite の CA 証明書 |
| 第28〜31章 | `延長料計算`（A2A で公開）、`延長料計算 - Copy`（第29章、DB Agent Engine） | 延長料計算の A2A の API キー（第28章）、DB Agent Engine の実行先の設定（第29章）、Aoba Rules Assistant とサービス・アカウントの API キー（第31章） |
| 第32・33章 | - | ローカルユーザー `madoguchi1@example.com`、グループ 窓口チーム とその共有、tracing tool `aoba-traces` |

Select AI の資格情報とプロファイル（第26章）と、第18章の `AOBA_KS`、`AOBA_RO` のビューと空の表 `KG_TABLE_ANCHOR` は、PAF の画面ではなく ADB の中にあります。

ある章の時点に戻したいときは、その章より後の章で作ったものを、上の順番で消してから、その章をやり直します。環境ごと片付けるときは、第36章の手順に従います。

## まとめ

- 規約の PDF は `archive/v1/data/あおばレンタル/規約/` に、台帳を作る SQL は第9章にあります。本書は、第9章の固定の行だけで進めます。
- 参照 SQL は第16・17・20・21章にあり、期間はどれも半開区間で書いています。正解は、そのときのデータで参照 SQL を実行した結果です。
- 台帳は `AOBA` と `AOBA_RO` を消して第9章からやり直し、PAF の中のものはエージェント、取り込み、データソースの順に消します。
