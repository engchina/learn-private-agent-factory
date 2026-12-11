# 手を動かして学ぶ Oracle AI Database Private Agent Factory

## あおばレンタルの窓口を、規約検索・Deep NL2SQL・Agent Builder で作る

Oracle AI Database Private Agent Factory（以下 PAF）26.10 を、OCI への導入から運用まで、一冊を順に進めて身につける日本語のハンズオン書籍です。JIS B5 判の PDF として出版できる形で制作します。

> **このブランチは設計段階です。** 本文はまだありません。新しい書籍の設計は [design/](design/README.md) に、前版（全36章）は [archive/v1/](archive/v1/README.md) に保存しています。

## 本書の特徴

- **最初から最後まで一本道**：第1章から順に進めると、章ごとに作ったものが次の章の材料になります。前の章へ戻る指示はありません。
- **すべての Step に実機の画面**：PAF 26.10 の実機で撮影した画面に、操作する箇所を赤枠と番号（①②…）で示します。
- **答えを自分で検算できる**：架空の機器レンタル会社「あおばレンタル」の規約と台帳を使い、エージェントの回答を参照 SQL と条文で照合します。
- **26.10 の新機能を中心に**：Ingestion Service、Deep NL2SQL、Knowledge Workbench、Annotation Workbench、Memory Workbench、Observability、Python SDK、DB Agent Engine を扱います。

## 構成（設計案）

| 部 | 内容 | 章 |
|---|---|---|
| 第1部　環境を作る | OCI Marketplace から PAF を起動し、サインインする | 1〜4 |
| 第2部　モデルとデータをつなぐ | 生成・埋め込みモデル、Prompt Lab、業務DB、規約PDFの取り込み | 5〜9 |
| 第3部　事前構築済みエージェントを使う | RAG Agent、規約の改訂、Deep Research RAG Agent、Data Analysis Agent | 10〜13 |
| 第4部　業務知識で SQL を正しくする | Deep NL2SQL、AI Knowledge Store、Annotation／Knowledge Workbench、評価と公開、聞き返しと記憶 | 14〜19 |
| 第5部　Agent Builder で業務フローを作る | テンプレート、受付フロー、規約と台帳の結合、MCP、REST・SDK、A2A、DB Agent Engine | 20〜26 |
| 第6部　運用・管理 | ユーザーと共有、Observability、アプリケーション設定、保守と片付け | 27〜30 |
| 付録 | Linux／macOS への Quickstart 導入、演習データ、トラブルシューティング、画面名対照表、参考資料 | A〜E |

Step ごとの操作と図の一覧は [design/01-章立て.md](design/01-章立て.md) にあります。

## リポジトリの構成（予定）

```text
README.md          この書籍の入口
design/            新しい書籍の設計（本 PR で追加）
course/            章の原稿（NN-部名/chNN.md）
images/            図版（chNN/NN_名前.png）
data/              演習データ（あおばレンタル）
tools/             撮影・注記・組版の補助スクリプト
verification/      実機で確かめた記録
book/              組版した PDF と print.css
archive/v1/        前版（全36章・112 Step）。内容は変更していない
```
