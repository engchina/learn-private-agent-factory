# 付録 D　画面名と用語の対照表

[← 付録 C](c-troubleshooting.md) ｜ [目次](../../README.md) ｜ [付録 E →](e-references.md)

PAF 26.10 の画面は英語です。本書では、画面の名前やボタンを英語の太字で書き、必要なところで（）に日本語の意味を添えています。この付録は、画面の英語、本書での呼び方、使う章を引くための表です。英語の表記は、本書の環境（PAF 26.10）の画面に合わせています。

## 1　左メニューの画面

左のメニューは、五つのグループの見出しの下に画面が並びます（第5章の図 5-4）。

| グループ | 画面 | 本書での呼び方・役割 | 章 |
|---|---|---|---|
| **AGENT FACTORY** | **Getting Started** | はじめの画面。事前構築済みエージェントとカスタムフローの入口 | 5 |
| | **Template Gallery** | テンプレートの一覧。テンプレートからフローを作る | 23 |
| | **My Custom Flows** | 自分のカスタムフローの一覧。エクスポートとインポートもここから | 23〜25、28〜30 |
| **PRE-BUILT AGENTS**（事前構築済みエージェント） | **RAG Agents** | 文書から答えるエージェント | 13、14、31、32 |
| | **Deep Research RAG Agents** | 文書を深く調べて調査メモを作るエージェント | 15 |
| | **Data Analysis Agents** | 表かビューを一つ選んで分析するエージェント | 16 |
| | **Deep NL2SQL** | 自然文の質問を SQL にして台帳に答えるエージェント | 17、21、22 |
| **UTILITIES** | **Agent Builder** | フローをキャンバスで組む画面 | 23〜26 |
| | **Ingestion Service** | 取り込みサービス。データソースの文書を取り込み、版を管理する | 10、14 |

| グループ | 画面 | 本書での呼び方・役割 | 章 |
|---|---|---|---|
| | **Prompt Lab** | プロンプトをモデルで試して比べる画面 | 8 |
| | **Datasets** | PAF に付属するデータセットを取り込む画面 | 16 |
| | **Observability** | オブザーバビリティ。会話のトレースを記録して見る | 33 |
| | **MCP Servers** | MCP サーバーの登録 | 27 |
| | **A2A** | A2A の画面（**A2A Agents**）。公開した受け手の API キーの発行と、外部のエージェントの登録（**External agents**） | 28 |
| | **Agent Feedback** | 利用者が付けたフィードバックの一覧 | 22 |
| **SEMANTIC LAYER TOOLS** | **Knowledge Workbench** | Business Knowledge Graph（業務知識のグラフ）を作り、評価して公開する | 20、21 |
| | **Memory Workbench** | エージェントが保存した記憶を確かめる | 22 |
| | **Annotation Workbench** | 表と列に注釈（意味）を付ける | 19 |

| グループ | 画面 | 本書での呼び方・役割 | 章 |
|---|---|---|---|
| **CONFIGURATION** | **Select AI Framework** | Select AI を使うデータベースの準備の状態を見る | 26 |
| | **DB Agent Engine** | フローをデータベースの中で実行するための設定 | 29 |
| | **Application Settings** | アプリケーションの設定。SMTP、SSO、Proxy、Observability、Agent Memory、Jira などのタブ（管理者だけが開ける） | 33、34 |
| | **User Management** | ユーザー管理。ローカルユーザーと役割、グループ | 32、34 |
| | **Resource Management** | リソースごとに「誰が何をできるか」を見て、権限を付ける（**Resource access**） | 32 |
| | **Data Sources** | データソース。ファイル、データベース、Web、Object Storage、REST API などの接続 | 9〜12 |
| | **Model Management** | モデル管理。**Generative models**（生成モデル）と **Embedding models**（埋め込みモデル）の登録 | 6、7 |

## 2　よく出るボタンと項目

| 画面の表記 | 意味 | 主な章 |
|---|---|---|
| **Test connection** | 接続を確かめる。モデルやデータソースでは、成功するまで保存できない | 6、7、9、27 |
| **Save configuration** | モデルの構成を保存する | 6、7 |
| **Add data source**、**Connect to a data source** | データソースを足す。種類は **Source type** で選ぶ | 9〜12 |
| **Add file source**、**Upload files from your system** | File source を足し、ファイルを上げる | 10、14 |
| **Select data sources**、**Selected data sources** | エージェントや取り込みに使うソースを選ぶ | 10、13、14 |
| **Create knowledge base** | RAG Agent の作成の画面（名前、説明、生成モデル） | 13、14 |
| **Publish agent**、**Publish** | エージェントやフローを公開する | 13、14、16、23、25、28 |
| **New chat** | 新しい会話を始める | 13〜16、23 |
| **Sources** | 回答の根拠にした文書 | 13、14、16 |

| 画面の表記 | 意味 | 主な章 |
|---|---|---|
| **Refresh** | 一覧を読み直す | 10、16、27 |
| **Actions** | 行ごとの操作（表示、共有、編集、削除など） | 6、7、14、27、32〜34 |
| **Playground** | フローを試す画面 | 23、24、28 |
| **Components** | Agent Builder の部品（ノード）の一覧 | 23、24、28 |
| **Chat input**、**Chat output** | フローの入口と出口のノード | 23、24、28 |
| **Import/Export**、**Import Flow**、**Export Selected**、**Export All** | フローのエクスポートとインポート | 23、30 |
| **Integration options** | 公開したエージェントを API や A2A で呼ぶための設定（**API Key**、**Sample Code** など） | 28、31 |
| **Persona**、**Clarification Level** | Deep NL2SQL の答え方（**Business Data User**／**SQL Database User**）と、聞き返しの度合い（**Low**／**Medium**／**High**） | 17、22 |

| 画面の表記 | 意味 | 主な章 |
|---|---|---|
| **Remember this answer** | 聞き返しへの答えを記憶させる | 22 |

公式ガイドによると、Agent Builder の部品は Agents、Language Model、Select AI、Tools、Inputs、Outputs、Data、Processing、Utilities に分かれています。本書の環境の **Components** の一覧では、**AGENTS**、**INPUTS**、**DATA** のように大文字の見出しで表示されました。

## 3　状態の表示

| 表示 | 出る画面 | 意味 | 章 |
|---|---|---|---|
| `connected` | **Data Sources**、**MCP Servers** の **Status** | 接続できている | 9、27 |
| **Connected** | A2A の外部のエージェント、データソース | 接続できている。公式ガイドによると、外部のエージェントは、この状態のときフローで使える | 26、公式ガイド |
| `uploaded` | File source | ファイルを上げた。取り込みが終わったという意味ではない | 14 |
| **Running**、**Completed** | **Ingestion Service** の **Status** | 取り込み中、取り込み済み | 10、14、15 |
| **Active v1**、**Active v2** | **Ingestion Service** | 有効になっている取り込みの版 | 10、14、15 |
| **available**、**importing**、**imported** | **Datasets** | 取り込める、取り込み中、取り込み済み | 16 |
| **Ready** | RAG Agent の作成、**DB Agent Engine** | 使える状態、準備ができている | 13、29 |

| 表示 | 出る画面 | 意味 | 章 |
|---|---|---|---|
| **Configuration required**、**Not tested** | **DB Agent Engine** | 準備が足りない、まだ確かめていない | 29 |
| **AVAILABLE**、**MISSING** | **Select AI Framework** の **Access** | 使える、権限が足りない | 26 |
| **Draft**、**Published** | **My Custom Flows** | まだ公開していない、公開した | 23、25 |
| **Active**、**Default** | **Model Management** | 有効なモデル、既定のモデル | 6、7 |

## 4　役割と権限

| 画面の表記 | 意味 | 章 |
|---|---|---|
| **Administrator** | 管理者。**Application Settings** や **User Management** を開ける | 32、34 |
| **Editor** | エージェントやフローを作る側の役割 | 32 |
| **Viewer** | 共有されたエージェントを使うだけの役割 | 32 |
| **Can manage**、**Can edit**、**Can view** | 共有するときの権限。「Can use」という権限はない | 32 |
| **Owner** | 自分が持ち主であることを示す印 | 6、7、10、23 |

## 5　本書の訳語

本書では、次の言葉を決まった意味で使います。

| 本書の言葉 | 英語（画面・公式ガイド） | 意味 |
|---|---|---|
| データソース | data source | PAF から読む先の接続（ファイル、データベース、Web など） |
| 取り込み、取り込みサービス | ingestion、**Ingestion Service** | 文書を分けて埋め込み、検索できるようにする処理と、その画面 |
| 生成モデル | generative model | 文章を生成するモデル（本書では `gpt-oss-120b-osaka`） |
| 埋め込みモデル | embedding model | 文書と質問をベクトルにするモデル（本書では `cohere-embed-v4-osaka`） |
| 事前構築済みエージェント | pre-built agents | 画面の手順で作れる4種類のエージェント |
| カスタムフロー、フロー | custom flow | Agent Builder でノードをつないで作るエージェント |
| ノード | node（**Components** の部品） | フローの一つひとつの処理 |
| 業務知識 | business knowledge | 「確定延長料」のような会社の言葉の定義 |
| 注釈 | annotation | 表と列に付ける意味の説明 |

| 本書の言葉 | 英語（画面・公式ガイド） | 意味 |
|---|---|---|
| オブザーバビリティ | observability | 会話の処理の記録（トレース）を見て調べること |
| 参照 SQL | reference SQL | 質問の正解を出す SQL。エージェントの答えと比べる |
| 聞き返し | clarification | 質問があいまいなとき、エージェントが利用者に確かめること |

## 6　公式ガイドと画面で名前が違うもの

公式ガイドの説明と、本書の環境の画面とで、呼び名が違うものがあります。本書は画面の表記に合わせています。

| 公式ガイドの名前 | 本書の環境の画面 | 章 |
|---|---|---|
| Configure LLM、LLM Management | **Model Management** | 6、7、付録 A |
| Manage Resources | **Resource Management** | 32 |
| Knowledge Tools（グループの名前） | **SEMANTIC LAYER TOOLS** | 5 |
| Settings、Administration（グループの名前） | **CONFIGURATION** | 5 |
| AI Enrichment | 左メニューに項目がない。本書は **Annotation Workbench** から操作する前提で書いている | 19 |

## 7　26.7 以前の名前

前の版の記事や資料を読むときに、名前の違いに気を付けます。

| 以前の名前 | 26.10 の名前 | 根拠 |
|---|---|---|
| Knowledge Agent（左メニューの Knowledge Agents、フローの Knowledge Agent ノード） | **RAG Agent**（**RAG Agents**） | 26.7 から 26.10 に上げた記事（付録 E の Qiita の記事）で名前が変わったことが確かめられる。公式ガイドの「What's New」には書かれていないが、RAG Agent の作り方のページの URL は今も `create-knowledge-agent.html` |

このほか、コンテナイメージの名前（`database/applied-ai`、第3章）や、付属のデータセットのデータベース（**Applied AI Datasets**、第9章）のように、画面や部品の名前に「Applied AI」が残っているところがあります。

## まとめ

- 左メニューは **AGENT FACTORY**、**PRE-BUILT AGENTS**、**UTILITIES**、**SEMANTIC LAYER TOOLS**、**CONFIGURATION** の五つのグループです。
- 公式ガイドと画面で名前が違うものは、本書は画面の表記に合わせています。
- 古い記事の Knowledge Agent は、26.10 の RAG Agent です。
