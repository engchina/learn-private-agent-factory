# 手を動かして学ぶ Oracle AI Database Private Agent Factory

## あおばレンタルの窓口を、規約検索・Deep NL2SQL・Agent Builder で作る

Oracle AI Database Private Agent Factory（以下 PAF）26.10 を、PAF に触れたことがない人が、環境を作るところから運用まで一冊を順に進めて身につける日本語のハンズオン書籍です。原稿は Markdown で書き、JIS B5 判の PDF（[book/learn-private-agent-factory-ja.pdf](book/learn-private-agent-factory-ja.pdf)）に組みます。

全36章と付録 A〜E の本文と図は、2026年12月に新しく作った環境（PAF 26.10.1.0.0）で操作して確かめました。用意できない社外サービスと、環境を壊す操作（SSO の切り替え、版の更新、片付け）は解説にしています。章立てと設計は [design/](design/README.md) に、前版（全36章）は [archive/v1/](archive/v1/README.md) にあります。

教材の概要は、Qiita の紹介記事「[機器レンタルの窓口で学ぶ Oracle AI Database Private Agent Factory](https://qiita.com/engchina/items/67235938bb665f6f11ec)」にもまとめています。

## はじめに

本書は、[no.1-production-ready-suite](https://github.com/engchina/no.1-production-ready-suite) の OCI Resource Manager のスタックで PAF の環境を新しく作るところから始めます。そのあと、架空の機器レンタル会社「あおばレンタル」の窓口を題材に、モデルとデータの接続、事前構築済みエージェント、Deep NL2SQL と業務知識、Agent Builder のフロー、MCP・A2A・DB Agent Engine・REST・Python SDK との連携、ユーザー管理と観測と保守までを、公式ガイド 26.10 の項目に沿ってひととおり扱います。

- **最初から最後まで一本道**：第1章から順に進めると、章ごとに作ったものが次の章の材料になります。前の章へ戻る指示はありません。
- **操作する Step には実機の画面**：新しく作った環境の画面に、操作する箇所を赤枠と番号（①②…）で示します。図は全部で284枚です。
- **答えを自分で検算できる**：あおばレンタルの規約と台帳を使い、エージェントの回答を参照 SQL と条文で照合します。
- **用意できない社外サービスは画面で説明**：SharePoint、Confluence、Google Drive、Jira などは、公式ガイドに沿って入力フォームまでを示します。

## 本書の使い方

章の冒頭に「この章の前提」と、前の章で作ったものの名前を書きます。Step の番号どおりに操作し、図の①②…の順に画面を操作してください。生成 AI の回答の文言は実行のたびに変わります。図の文言と一致しなくても、出典・数値・聞き返しが正解と合っていれば正しく動いています。

## 本書の環境

| 項目 | 内容 |
|---|---|
| 用意するもの | 大阪リージョン（`ap-osaka-1`）を使える OCI テナンシー（VM・ADB などの費用がかかる。第36章で片付け方を説明）、Oracle アカウント（第3章）、SSH と `curl` が使える端末 |
| 構築 | no.1-production-ready-suite のスタックで、ADB・Suite・PAF と、第6部で使う Oracle AI Data Platform・MCP の入口の API Gateway を大阪リージョンに配備する |
| PAF | Oracle Container Registry のコンテナイメージ `database/applied-ai` の 26.10.1.0.0（2026年12月に撮影） |
| 生成モデル | OCI Generative AI（大阪）の openai.gpt-oss-120b（第24章の画像を読む処理だけ meta.llama-4-scout-17b-16e-instruct） |
| 埋め込みモデル | OCI Generative AI の cohere.embed-v4.0 |
| 業務データ | あおばレンタルの台帳（第9章で ADB に作るスキーマ AOBA）と規約 PDF（付録 B） |

詳しくは [design/03-環境と前提.md](design/03-環境と前提.md) を見てください。

## 目次

### 第1部　環境を作る（no.1-production-ready-suite）

- [第1章　Private Agent Factory でできることを知る](course/01-environment/ch01.md)
- [第2章　OCI テナンシーを準備する](course/01-environment/ch02.md)
- [第3章　Oracle Container Registry で PAF のイメージを使えるようにする](course/01-environment/ch03.md)
- [第4章　Suite のスタックで ADB・Suite・PAF を配備する](course/01-environment/ch04.md)
- [第5章　初期化を見届けて、PAF にサインインする](course/01-environment/ch05.md)

### 第2部　モデルとデータをつなぐ

- [第6章　大阪の生成モデルを登録する](course/02-models-data/ch06.md)
- [第7章　埋め込みモデルを選ぶ](course/02-models-data/ch07.md)
- [第8章　Prompt Lab で窓口の返信文を試す](course/02-models-data/ch08.md)
- [第9章　業務データを入れ、Database のデータソースにする](course/02-models-data/ch09.md)
- [第10章　規約 PDF を取り込み、Ingestion Service で管理する](course/02-models-data/ch10.md)
- [第11章　Web・OCI Object Storage・REST API をデータソースにする](course/02-models-data/ch11.md)
- [第12章　社外サービスのデータソース（解説）](course/02-models-data/ch12.md)

### 第3部　事前構築済みエージェントを使う

- [第13章　RAG Agent で規約に答えさせる](course/03-prebuilt-agents/ch13.md)
- [第14章　規約の改訂を回答に反映する](course/03-prebuilt-agents/ch14.md)
- [第15章　Deep Research RAG Agent で規約と法人特約を調べる](course/03-prebuilt-agents/ch15.md)
- [第16章　Datasets と Data Analysis Agent で数字を見る](course/03-prebuilt-agents/ch16.md)

### 第4部　Deep NL2SQL を業務知識で育てる

- [第17章　Deep NL2SQL を業務知識なしで動かす](course/04-deep-nl2sql/ch17.md)
- [第18章　AI Knowledge Store を作る](course/04-deep-nl2sql/ch18.md)
- [第19章　Annotation Workbench と AI Enrichment で表と列に意味を付ける](course/04-deep-nl2sql/ch19.md)
- [第20章　Knowledge Workbench で「確定延長料」を定義する](course/04-deep-nl2sql/ch20.md)
- [第21章　評価して公開し、回答の変化を確かめる](course/04-deep-nl2sql/ch21.md)
- [第22章　聞き返し・記憶・フィードバックを使う](course/04-deep-nl2sql/ch22.md)

### 第5部　Agent Builder で業務フローを作る

- [第23章　テンプレートとサンプルから Agent Builder を読む](course/05-agent-builder/ch23.md)
- [第24章　注文番号を確かめる受付フローを作る](course/05-agent-builder/ch24.md)
- [第25章　規約検索と台帳照会を一つのフローにまとめる](course/05-agent-builder/ch25.md)
- [第26章　Select AI Framework と Select AI ノードを使う](course/05-agent-builder/ch26.md)

### 第6部　つなぐ・持ち運ぶ

- [第27章　MCP サーバーをつなぐ](course/06-integration/ch27.md)
- [第28章　A2A で別の担当エージェントを呼ぶ](course/06-integration/ch28.md)
- [第29章　DB Agent Engine でフローを DB の中で動かす](course/06-integration/ch29.md)
- [第30章　フローをエクスポート・インポートする](course/06-integration/ch30.md)
- [第31章　公開したエージェントを REST と Python から呼ぶ](course/06-integration/ch31.md)

### 第7部　運用・管理

- [第32章　ユーザー・グループとエージェントの共有](course/07-operations/ch32.md)
- [第33章　Observability で一件の遅い応答を追う](course/07-operations/ch33.md)
- [第34章　管理者の設定（SSO・プロキシ・記憶・Jira）](course/07-operations/ch34.md)
- [第35章　保守する（診断・証明書・版の更新）](course/07-operations/ch35.md)
- [第36章　片付ける](course/07-operations/ch36.md)

### 付録

- [付録 A　ほかの導入方法](course/appendix/a-install-options.md)
- [付録 B　演習データとやり直し](course/appendix/b-data.md)
- [付録 C　困ったときは](course/appendix/c-troubleshooting.md)
- [付録 D　画面名と用語の対照表](course/appendix/d-glossary.md)
- [付録 E　参考資料](course/appendix/e-references.md)

## リポジトリの構成

```text
README.md          この書籍の入口
design/            書籍の設計（章立て、環境、規約、ビルドと検証）
course/            章の原稿（NN-部名/chNN.md、appendix/）
images/            図版（chNN/NN_名前.png）
data/              演習データ（あおばレンタル）
tools/             骨子の生成、組版、検査、撮影の補助スクリプト
book/              組版した B5 判の PDF と print.css
archive/v1/        前版（全36章・112 Step）。内容は変更していない
```

## PDF の作り方

```bash
uv run --with markdown --with playwright python tools/publish.py
```

Chrome と Noto Sans／Serif CJK JP が要ります（Chrome の場所は `BOOK_CHROMIUM` で指定できます）。プルリクエストでは GitHub Actions が同じ手順で PDF を組み、リンクと版面を検査します。
