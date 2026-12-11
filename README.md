# はじめての Oracle AI Database Private Agent Factory
## レンタル業務で学ぶ、文書検索・データ分析・エージェント開発の実践36章

「展示会が一日延びました。このプロジェクターは明日まで借りられますか。追加料金はいくらですか？」

あなたは架空の業務機器レンタル会社「あおばレンタル」の業務改善担当です。窓口に届いたこの一件に答えるには、貸出規約で延長の条件を調べ、注文台帳で契約プランを確かめ、次の予約と料金表を照合する必要があります。注文番号が分からなければ、最初の仕事は聞き返すことです。

本コースでは、この窓口を小さな文書検索から作り始めます。修了課題は、**規約の該当箇所、台帳で確認した数値、担当者に確認する事項を添えた回答案**を作り、別の受講者が同じ資料で検算できる状態にすることです。

**対象**　生成AIやSQLを初めて業務で使う方。第1部はブラウザーだけで開始します。SQLは第4部で小さな表の手計算から導入し、Pythonは外部連携の章で使います。

**対象版と進捗**　PAF 26.10 対応。全36章・112 Step。新たに撮影した全景114点を収録し、本文の図は拡大図と規約原本を含め延べ144点です。図のあるStepは109件。第17〜21章の教材DBでの比較試験を含め、実機確認待ちの手順は各章に記しました。

[全36章のJIS B5版（PDF）](book/PAF実践ハンズオン_全36章_JIS-B5.pdf)　｜　[付録A〜C](course/付録.md)

[画面から探す](course/画面から探す.md)　｜　[実機の検証範囲](course/検証記録.md)

### 学び方と環境

新規環境では付録AでPAFを起動します。最初の一周は第1章 → 第2章 Step 2 → 第4章 → 第5章 → 第6章です。規約を登録して自分のRAGを公開したら、同じAgentに質問します。DBの準備は第13章の前、知識ストアは第19章の前に第2章へ戻って実施します。

[日本語の合成教材](data/あおばレンタル/README.md) に、規約の旧版・新版、法人特約、料金表、問い合わせ票、注文・貸出明細・予約・請求の台帳、検算SQLを収録しました。基準日とデータ生成条件を固定し、同じ注文番号を文書・表・会話で追えるようにします。教材に含める境界例は、予約重複、取消済み明細、日付の境界、条件が書かれていない契約です。

### 第1部　初期設定｜最初のエージェントを動かす準備

PAFにサインインし、User Management で自分のロールを、Resource Management で演習用リソースの利用権限を確認します。データベース接続では対象サービスと認証方式を確認し、mTLS必須のADBにはインスタンスWalletを使います。

| 章 | ハンズオン | 完了を判断する証拠 |
|---|---|---|
| 01 | [大阪のモデルを登録し、接続を確かめる](course/01-setup/ch01/README.md) | OCI Generative AI（ap-osaka-1）の openai.gpt-oss-120b を Generative models に登録し、Prompt Lab で短文の応答を確認。埋め込みには Cohere Embed 4（cohere.embed-v4.0）を使い、別の接続で検証し、第9章で検索結果を確認する |
| 02 | [注文DB・規約ファイル・知識ストアを用意する](course/01-setup/ch02/README.md) | Database の接続状態、File sources のファイル、AI knowledge store と対象DBの関連付けを確認。残る7種は下表の用途に従い、利用できる接続先で検証する |
| 03 | [空の Select database を診断する](course/01-setup/ch03/README.md) | 接続名・接続ユーザー・対象PDB・利用可能なパッケージを照合。再読み込み後に対象DBを選択し、利用可能な操作を記録する |

**モデルの検証記録（2026年12月11日）**　大阪の openai.gpt-oss-120b は Prompt Lab と Agent Builder の Playground で日本語の応答を確認した。cohere.embed-v4.0 は大阪OCI APIで検索入力1,536次元を確認した。PAFでも接続テスト後に OsakaEmbed4 を保存し、同モデルで2件の文書取り込みが Completed になった。

### 第2部　入門｜最初の問い合わせに、根拠を添えて答える

| 章 | ハンズオン | 手元に残す結果 |
|---|---|---|
| 04 | [窓口の質問を三つに仕分ける](course/02-start/ch04/README.md) | 「規約は？」「何件？」「どの注文？」を、文書・台帳・聞き返しに分類した受付票 |
| 05 | [自分のRAGに規約を一冊だけ渡す](course/02-start/ch05/README.md) | 新版規約だけを選択し、自分で公開した AobaRentalRules |
| 06 | [自分のRAGで返却期限を尋ねる](course/02-start/ch06/README.md) | 回答・引用元PDF・条文の対応を記す照合メモ |
| 07 | [書かれていない条件を見つける](course/02-start/ch07/README.md) | 回答可能・条件不足・記載なしの3問について、期待する対応と実際の回答を記した判定表 |

### 第3部　文書活用｜改訂された規約から回答を更新する

| 章 | ハンズオン | 手元に残す結果 |
|---|---|---|
| 08 | [検索できない原因を切り分ける](course/03-documents/ch08/README.md) | ファイルの所在、アクセス権、生成・埋め込みモデルを記した接続図 |
| 09 | [規約を再利用できる取り込みにする](course/03-documents/ch09/README.md) | 取り込み完了の記録と、検索して見つけられた特約の一節 |
| 10 | [規約が改訂されたとき取り込みを更新する](course/03-documents/ch10/README.md) | 取り込みバージョン、適用日、改訂前後の同一質問への回答比較 |
| 11 | [Deep Researchで規約と法人特約を読む](course/03-documents/ch11/README.md) | 同じ埋め込みモデルで準備した資料から、原則・例外・出典をまとめた調査メモ |
| 12 | [Prompt Labで回答形式を比較する](course/03-documents/ch12/README.md) | 固定した根拠と質問で指示文だけを変更し、条件の抜けを比較した採点表 |

### 第4部　データ分析｜台帳の数字を自分で確かめる

| 章 | ハンズオン | 手元に残す結果 |
|---|---|---|
| 13 | [注文と明細の数が違う理由を調べる](course/04-analysis/ch13/README.md) | Datasets のサンプルを確認し、教材の注文・明細表で行数と注文数を手計算した結果 |
| 14 | [SQLで貸出中の機器を数える](course/04-analysis/ch14/README.md) | 基準日と状態を指定する SELECT と、小さな明細表から求めた正解値 |
| 15 | [Data Analysis Agentで日別の貸出開始台数を出す](course/04-analysis/ch15/README.md) | 演習用の単一ビューに対する質問、生成SQL、結果表、グラフ |
| 16 | [延長件数と延長率の分母を合わせる](course/04-analysis/ch16/README.md) | 分母と取消の扱いを明示し、参照SQLで照合した二つの指標 |

### 第5部　業務知識と Deep NL2SQL｜「売上」の意味を合わせる

| 章 | ハンズオン | 手元に残す結果 |
|---|---|---|
| 17 | [Deep NL2SQLの初回回答を保存する](course/05-semantics/ch17/README.md) | 許可ビューを限定した Deep NL2SQL Agent と、知識を追加する前のSQL・集計値 |
| 18 | [業務注釈で列を読みやすくする](course/05-semantics/ch18/README.md) | 状態コード、金額の単位、関連表を整理し、実データで確認した注釈 |
| 19 | [Knowledge Workbenchで確定延長料を定義する](course/05-semantics/ch19/README.md) | 対象表、取消除外ルール、質問と参照SQLの組を持つ下書きのトピック |
| 20 | [公開前の知識をEvaluationで検算する](course/05-semantics/ch20/README.md) | 既知の注文と未使用のテスト注文で検算した評価記録と、公開グラフを関連付けた結果 |
| 21 | [「今月」の意味を聞き返す](course/05-semantics/ch21/README.md) | 確認質問、利用者の返答、確定した期間、最終SQLを追える会話記録 |
| 22 | [誤答をフィードバックから追跡する](course/05-semantics/ch22/README.md) | 個人の表示設定と全社の集計ルールを分け、誤答1件を修正して再評価した記録 |

### 第6部　開発｜検索と集計を一つの受付フローに組み込む

| 章 | ハンズオン | 手元に残す結果 |
|---|---|---|
| 23 | [テンプレートから入出力を追う](course/06-builder/ch23/README.md) | テンプレートの複製と、Playground で確認した各ステップの入出力 |
| 24 | [注文番号を確認する受付フローを作る](course/06-builder/ch24/README.md) | 番号あり・なしの二つの入力を試した自作フロー |
| 25 | [規約と台帳を結び、延長可否を答える](course/06-builder/ch25/README.md) | 規約の根拠と台帳の基準日を併記し、空振りも処理できる回答案 |
| 26 | [MCPで在庫確認を依頼する](course/06-builder/ch26/README.md) | 許可した読み取りツールの引数、在庫応答、ツール停止時の応答 |
| 27 | [公開フローをRESTとPythonから呼ぶ](course/06-builder/ch27/README.md) | 同じ受付票を使って画面と外部クライアントの応答を比較した実行例 |
| 28 | [A2Aで別の担当Agentを呼ぶ](course/06-builder/ch28/README.md) | 演習用Agent Cardと、依頼側・受信側から確認した一往復の結果 |

### 第7部　管理者実習｜運用に必要な連携を構成する

共通認証・通知・外部サービスを導入する担当者向けの演習です。第8部のトレース調査に先立ち、記録先を確認します。

| 章 | ハンズオン | 完了を判断する証拠 |
|---|---|---|
| 29 | [認証・通知・プロキシを個別に点検する](course/07-admin/ch29/README.md) | 演習用IdP、メール受信箱、プロキシと除外先を使い、ログイン・通知・疎通を個別に確認する |
| 30 | [会話の記憶とトレースを確かめる](course/07-admin/ch30/README.md) | 設定後の実行をトレースで特定し、対象エージェントのメモリ設定と次のセッションでの応答を照合する |
| 31 | [Jira・Confluenceをつなぎ、DB切替を予行する](course/07-admin/ch31/README.md) | 演習プロジェクトの課題と許可したスペースの文書を1件ずつ取得。Change DB は対象環境・ウォレット・切替後の確認事項を洗い出す机上演習とする |

**検証環境の状態（2026年12月11日）**　OsakaEmbed4 で2件の取り込みが完了し、規約の更新版は Active v2 になりました。Deep Research の回答は単価が一致し、対象日を取り違えました。AobaDeskIntake は公開済みです。知識ストアは接続テスト後、Oracle Text の権限不足で保存が止まりました。

### 第8部　運用と修了制作｜別の担当者が検証・運用できるようにする

| 章 | ハンズオン | 手元に残す結果 |
|---|---|---|
| 32 | [ユーザー・グループと資源の権限を照合する](course/08-operations/ch32/README.md) | User Management と Resource Management で確認した演習用アカウントの権限表 |
| 33 | [一件の遅延をSpanまで追う](course/08-operations/ch33/README.md) | セッションからトレースを開き、検索・モデル・ツールの所要時間を比較した調査票 |
| 34 | [DB Agent Engineの実行条件を確かめる](course/08-operations/ch34/README.md) | 検証用PDBと対応モデルの readiness 結果。対応構成では互換フローのDB内実行記録 |
| 35 | [規約改訂後の回帰テストを行う](course/08-operations/ch35/README.md) | 文書の版、既知の合計値、曖昧な質問、権限外の照会を含むテスト結果と判定理由 |
| 36 | [展示会の延長依頼を引き継ぐ](course/08-operations/ch36/README.md) | 条件の違う3注文の回答案、引用箇所、検算SQL、引き継ぎ票を別の受講者が再現した結果 |

**修了判定**　次の予約がある注文、延長できる注文、注文番号が欠けた依頼を各1件使います。規約の版と適用条件が一致すること、追加料金を参照SQLで再現できること、情報不足なら必要な質問を返せることを確認します。第26・28・34章には、それぞれ演習用MCPサーバー、A2A接続先、対応するDB実行環境が必要です。これらは選択演習とし、修了制作は第25章のフローで完走できる構成にします。

### 画面から引く演習索引

2026年12月11日、管理者画面の左メニュー25件を確認。以下の「タブ」は初期画面で開いて確認したものです。データ作成後・DB選択後・ロール別の画面は「条件付き」と記し、公式ガイドと26.10の調査資料を基に演習を設計しています。章番号から該当する本文を参照できます。

| 左メニュー | タブ・操作と確認課題 | 章 |
|---|---|---|
| Getting Started | Quick start と各作成入口から業務に合う経路を選ぶ | 04 |
| Template Gallery | テンプレートを絞り込み、用途を読み、Builderで開く | 23 |
| My Custom Flows | Create flow、Agent Spec、Import/Export。演習フローを移し、同じ入力を再実行 | 23–27 |
| RAG Agents | 作成、モデルと文書の選択、チャット、引用元照合 | 05–07 |
| Deep Research RAG Agents | 完了した取り込みを選び、調査回答の複数出典を確認 | 09–11 |
| Data Analysis Agents | サンプル取込、作成、結果表・図・SQL照合。条件付きで Messages または可視化を表示 | 13–16 |
| Deep NL2SQL | 対象表・ペルソナ・確認レベルを設定。条件付きの Messages、History、Agent overview、SQL Executor（SQL Database User）で同一注文を確認 | 17–22 |
| Agent Builder | Components、接続、Playground、Publish。条件付きの Agent Settings 内 Memory、Integration options 内 API Key・Sample Code を使う | 23–27、34 |
| Ingestion Service | ソース選択、処理状態、版と更新、下流からの検索 | 09–11 |
| Prompt Lab | モデル選択、Advanced Settings、Generate、Save test、Saved Tests から再試行 | 12 |
| Datasets | 分類・難易度・出所で絞り込み、インポート結果を確認。Add dataset で演習用データを追加 | 13 |
| Observability | **Metrics** で遅延を発見、**Sessions** で会話を絞り、**Traces** で実行を選び、**Spans** で遅い工程を特定 | 33、30 |
| MCP Servers | 接続・認証・テスト、Builderで使用する読み取りツールを選択 | 26 |
| A2A | **Agent Factory agents** でローカル公開状態を確認。**External agents** で相手のAgent Cardを登録し、呼び出しを検証 | 28 |
| Agent Feedback | Deep NL2SQL の回答に付けた評価を検索し、会話スナップショットと修正後のSQLを比較 | 22、35 |
| Knowledge Workbench | グラフ作成後に Overview、Topic、Business Knowledge、Documents、NL/SQL Collection、Evaluation、公開を順に扱う | 19–20 |
| Memory Workbench | タイトル・詳細・対象Agentを指定して保存し、対象レコードと次回応答を照合 | 22、30 |
| Annotation Workbench | スキーマ選択後に Schema、Tables、Views、Table Groups、Packages、Functions、Procedures、Materialized Views を確認。明細列の単位と結合キーを登録 | 18 |
| Select AI Framework | DB選択後に Credentials、Profiles、Vector Indexes、Network ACL Admin の利用条件を確認。プロファイルを検証 | 03、34 |
| DB Agent Engine | Execution target でモデルと実行DBを選び readiness を確認。互換フローの実行結果を比較 | 34 |
| Application Settings | 下表の8タブ。管理設定の前後で利用者側の動作を確認 | 29–31 |
| User Management | Create and manage users と Manage user groups。ローカル・SSO、ロール・状態・所属を確認 | 32、29 |
| Resource Management | Resource access で資源を選択。展開後の Users・Groups で直接共有とグループ経由の実効権限を比較。APIキー管理の表示は権限・環境ごとに確認 | 27、32 |
| Data Sources | 下表の10タブ。保存した接続を利用するAgentまたはWorkbenchまで追う | 02–03、08 |
| Model Management | **Generative models** と **Embedding models**。プロバイダー固有の項目、接続テスト、既定値、利用側のモデル選択を確認 | 01、08 |

#### Application Settings の8タブ

| タブ | 演習で確認すること |
|---|---|
| SSO settings | プロバイダーとコールバック先を照合し、研修ユーザーのログインを確認 |
| SMTP configuration | 演習用SMTPサーバーを設定し、テスト用受信箱で通知の到着を確認 |
| Proxy Settings | 外向き通信の経路と除外先を整理し、対象接続の疎通を確認 |
| Observability | トレース送信先を設定し、Utilities の Observability から対象実行をたどる |
| Agent Memory | 埋め込みモデルを確認し、Agent側のメモリ設定と組み合わせて会話を再検証 |
| Jira config | 接続先、対象プロジェクト、許可操作を決めて演習用課題を照会 |
| Change DB | 対象DB用wallet ZIPの指定欄を確認。切替計画と復旧確認を記入 |
| Confluence config | アプリ側の連携設定を確認し、Data Sources の Confluence で対象文書を絞って検証 |

#### Data Sources の10タブ

| タブ | 教材に使う対象と確認点 |
|---|---|
| Database | 注文台帳。接続状態、接続ユーザー、対象スキーマを照合 |
| Web source | FAQサイト。対象URLと取得範囲を確認 |
| Rest APIs | 在庫照会。認証と返却項目を1件の応答で確認 |
| File sources | 貸出規約PDF。取り込み後に適用条文を検索 |
| SharePoint | 店舗向け文書ライブラリ。参照範囲を確認 |
| Google Drive | 研修用の共有フォルダー。対象ファイルを確認 |
| S3-compatible object storage | 約款アーカイブ。対象バケットと接頭辞を照合 |
| OCI object storage | 教材格納バケット。目的のオブジェクトを読み出す |
| AI knowledge store | Internal または研修用ストア。業務DBを関連付け、Workbenchから確認 |
| Confluence | 運用手順のスペース。取り込み対象のページを確認 |

**第3章の実機確認例**　サンプル接続だけが登録された状態では Select database の候補は0件でした。mTLS必須のADBに対し、Wallet方式で業務ユーザーの接続をテストして保存すると、候補に新規データソースが1件表示されました。選択後に Credentials、Profiles、Vector indexes の3タブを確認しました。Network ACL Admin の表示・操作には環境と権限の確認が必要です。

管理機能と条件付き画面の参照先：[公式ガイドの機能別目次](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/toc.htm)、[Select AI の前提と診断表](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/select-ai.html)、[Deep NL2SQL の操作画面](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/deep-nl2sql-agents.html)、[ユーザーとリソースの権限](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/manage-users.html)。

### 付録

- **A　環境を用意する**　配布済み環境、ローカルQuickstart、OCI Marketplaceの選び方。必要な権限、モデル接続、費用が発生するリソース、終了時の片付け。
- **B　演習をやり直す**　合成データの生成、規約PDFの版管理、参照SQL、初期化手順。成果物を章の開始時点に戻す方法。
- **C　操作に詰まったとき**　モデル接続、取り込み、権限、フローの順に切り分ける確認表。旧版記事と26.10の画面名の対応。

### 各章の書き方

業務担当者の依頼から始め、前提・到達目標・入力例を示します。UI操作は日本語で説明し、メニュー名は英語の実画面に合わせます。操作位置は番号付きの実機画像で示し、SQL・Pythonには実行可能な例と期待結果を添えます。最後に条件を一つ変える自力演習を置き、解答・検算方法・後片付けまで掲載します。モデルが生成する文言は揺れるため、採点には出典、対象期間、集計値、聞き返すべき条件を使います。

### 設計に使った資料（2026年12月11日確認）

- 第2〜3部は簡単な質問を先に試し、検索の仕組みを後から学ぶ順序にしました。通常のRAGと、完了した取り込みを使う調査タスクの前提を区別しています。[Oracle の RAG Agents](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/create-knowledge-agent.html) ／ [Ingestion Service](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/ingestion-service.html) ／ [日本オラクルのQiita組織での入門体験記](https://qiita.com/yushibats/items/74ecee18742efbd4ad36)
- 第5部の順序は、語義を登録する前の結果を記録し、知識を加えた効果を参照SQLで確認できるように設計しました。[Oracle Database Blog の26.10解説](https://blogs.oracle.com/database/announcing-private-agent-factory-26-10-featuring-deep-nl2sql) ／ [Oracle の実装チェックリスト](https://blogs.oracle.com/database/wp-content/uploads/sites/78/2026/11/deep-nl2sql-implementation-checklist.pdf)
- 第6部では文書と数値を併用する業務例を参考にしました。旧版の記事は演習の発想に用い、コンポーネント名と操作は26.10のガイドを基準にします。[日本オラクルのQiita組織の業務分析例](https://qiita.com/shirok/items/ad6a82f1cfe0ebc72f43) ／ [Knowledge Agent Node の実例](https://qiita.com/ssfujita/items/8be112a1d43ab25f0cd9) ／ [A2Aの呼び出し例](https://qiita.com/yuji-arakawa/items/ac606c89728cb4dc2454) ／ [Oracle の Agent Builder](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/agent-builder.html)
- 第6〜8部と付録では、外部から呼び出せるエージェントの種類、実行環境、管理者の準備を確認します。[Python SDK](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/agent-factory-sdk.html) ／ [DB Agent Engine の実行条件](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/in-db-executor.html) ／ [Oracle の導入モード比較](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/prerequisites.html) ／ [Oracle Database Blog の配備・運用解説](https://blogs.oracle.com/database/private-ai-agents-end-to-end-new-ways-to-get-deploy-and-scale-oracle-private-agent-factory)

[全章の図版と実機検証の記録](course/検証記録.md)

[演習DBの初期投入（SQLcl・SQL*Plus用、初回のみ）](実習/演習SQL/00_研修スキーマ準備.sql)

<!-- Claude によるテスト編集（2026-12-12） -->
