# 付録 E　参考資料

[← 付録 D](d-glossary.md) ｜ [目次](../../README.md) ｜ [目次](../../README.md)

本書を書くときに参照した資料です。どれも2026年12月に開けることを確かめました。本文の手順は、本書の環境（no.1-production-ready-suite で配備した PAF 26.10）で確かめたことと、公式ガイド（26.10）を基準にしています。ブログや Qiita の記事は、構成や注意点の参考にしました。古い版の記事は、画面の名前が今と違うことがあります（付録 D の「26.7 以前の名前」）。

## 1　公式ガイド

Oracle AI Database Private Agent Factory の公式ガイドです（Agent Factory User's Guide, Release 26.10, G62158-02, November 2026）。英語のページです。

| 分野 | ページ | 本書の章 |
|---|---|---|
| 全体 | [目次](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/toc.htm)、[Introduction](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/introduction.html)、[Architecture and Security](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/architecture-security.html)、[What's New in Release 26.10](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/whats-new.html)、[Known Issues](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/known-issues.html)、[FAQs and Troubleshooting](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/faq.html) | 1、付録 C・D |
| 導入 | [Prerequisites and Installation Modes](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/prerequisites.html)、[Database Preparation and Grants](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/database-setup.html)、[Download Kit](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/download-kit.html)、[Set Up on Linux](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/setup-linux.html)、[Set Up on macOS](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/setup-mac-os.html)、[Deploy from a Container Image](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/deploy-from-image.html)、[Install from OCI Marketplace](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/install-oci-marketplace.html) | 3〜5、付録 A |
| モデルとプロンプト | [Configure LLM](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/llm-management.html)、[Prompt Lab](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/prompt-lab.html) | 6〜8 |
| データソースと取り込み | [Database](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/database.html)、[File Source](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/file-source.html)、[Web Source](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/web-source.html)、[OCI Object Storage](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/oci-object-storage.html)、[REST API](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/openapi.html)、[SharePoint](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/sharepoint.html)、[Confluence](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/confluence.html)、[Google Drive](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/google-drive.html)、[S3-Compatible Object Storage](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/s3-object-storage.html)、[Ingestion Service](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/ingestion-service.html) | 9〜12 |
| 事前構築済みエージェント | [RAG Agent](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/create-knowledge-agent.html)、[Deep Research RAG Agent](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/deep-data-research-agent.html)、[Data Analysis Agent](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/create-data-analysis-agent.html)、[Datasets](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/use-datasets.html) | 13〜16 |
| Deep NL2SQL と業務知識 | [Deep NL2SQL](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/deep-nl2sql-agents.html)、[AI Knowledge Store](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/ai-knowledge-store.html)、[Annotation Workbench](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/annotation-workbench.html)、[AI Enrichment](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/ai-enrichment.html)、[Knowledge Workbench](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/knowledge-workbench.html)、[Memory Workbench](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/memory-workbench.html) | 17〜22 |
| Agent Builder | [Build and Publish Agents](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/agent-builder.html)、[Agent Builder Nodes](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/agent-builder-components.html)、[Sample Workflows](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/create-agent.html)、[Template Gallery](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/template-gallery.html)、[Configure Select AI Framework](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/select-ai.html) | 23〜26 |
| 連携 | [Configure MCP Server](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/add-mcp-server.html)、[Build Your Own MCP Server](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/build-your-own-mcp-server.html)、[Third-Party MCP Servers](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/mcp-server-resource.html)、[A2A Agents](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/a2a-agents.html)、[DB Agent Engine](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/in-db-executor.html)、[Export and Import Workflows](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/export-import-flow.html)、[REST APIs](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/rest-api-integration.html)、[Python SDK](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/agent-factory-sdk.html)、[Python SDK API Reference](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/agent-factory-sdk-api-reference.html) | 27〜31 |
| 運用 | [Manage Identity and Access](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/manage-users.html)、[Observability](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/observability.html)、[SSO](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/configure-sso.html)、[SMTP](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/configure-smtp.html)、[Proxy](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/configure-proxy.html)、[Agent Memory](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/configure-agent-memory.html)、[Jira](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/configure-jira.html)、[Upgrade](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/upgrade-app.html)、[Lifecycle Management](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/lifecycle-management.html)、[CLI](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/manage-agent-factory-cli.html)、[Collect Diagnostics](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/collect-diagnostics.html)、[Manage Certificates](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/import-certificates.html)、[Scale on a Single Host](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/scale-agent-factory.html)、[Private Subnet](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/setup-private-subnet.html) | 32〜36 |

## 2　Oracle Blogs

| 記事 | 日付 | 本書での使い方 |
|---|---|---|
| [Announcing Private Agent Factory 26.10, featuring Deep NL2SQL](https://blogs.oracle.com/database/announcing-private-agent-factory-26-10-featuring-deep-nl2sql) | 2026年10月26日 | 26.10 の新機能と、第4部の位置付け |
| [Deep NL2SQL を搭載した Private Agent Factory 26.10 を発表](https://blogs.oracle.com/oracle4engineer/ja-ann-pa-factory-26-10)（上の記事の日本語訳） | 2026年10月30日 | 用語の日本語の表記（取り込みサービス、オブザーバビリティなど） |
| [Deep NL2SQL の導入のチェックリスト（PDF、英語）](https://blogs.oracle.com/database/wp-content/uploads/sites/78/2026/11/deep-nl2sql-implementation-checklist.pdf) | 2026年11月 | 第4部 |
| [Private AI Agents, End to End: New Ways to Get, Deploy, and Scale Oracle Private Agent Factory](https://blogs.oracle.com/database/private-ai-agents-end-to-end-new-ways-to-get-deploy-and-scale-oracle-private-agent-factory) | 2026年12月9日 | 導入方法の整理（付録 A） |
| [Private Agent Factory の紹介](https://blogs.oracle.com/oracle4engineer/ja-intro-private-agent-factory)（日本語訳） | 2026年4月21日 | 第1章の機能の地図。26.10 より前の版の記事 |

## 3　LiveLabs

| ワークショップ | 本書での使い方 |
|---|---|
| [The Private Agent Factory: Turn Data into Action](https://livelabs.oracle.com/ords/r/dbpm/livelabs/view-workshop?wid=4336)（約4時間） | 自分のテナンシーを使わずに試す方法として、付録 A で紹介 |

## 4　Qiita の記事

日本オラクルの Qiita の組織に載っている記事です。記事の題名ではなく、内容で並べています。

| 内容 | 筆者 | 版 | 投稿日 | 本書での使い方 |
|---|---|---|---|---|
| [Autonomous AI Database をリポジトリにして PAF を構築する](https://qiita.com/shirok/items/283df4e144ad785ad99b) | shirok | 26.4 | 2026-08-18 | 第2・6・36章の参考（自分の IP だけを許す規則、片付けの順） |
| [26.7 から 26.10 への版の上げ方](https://qiita.com/shirok/items/1bcbbca66f02ffb718ce) | shirok | 26.7→26.10 | 2026-11-24 | 第35章、付録 D（Knowledge Agent から RAG Agent への名前の変更） |
| [Select AI（NL2SQL）を画面で設定してエージェントを作る](https://qiita.com/yushibats/items/38f702c584c057a0650c) | yushibats | 25.3 | 2026-04-02 | 第26章 |
| [PAF のリリースと最初の試用](https://qiita.com/yushibats/items/cb29c3208ac188dad5f1) | yushibats | 記載なし | 2026-01-13 | 第1章 |
| [まず無料で触ってみる](https://qiita.com/yushibats/items/74ecee18742efbd4ad36) | yushibats | 25.3 | 2026-03-29 | 題材の発想 |
| [Lakehouse と PAF で業務データを分析する例](https://qiita.com/shirok/items/ad6a82f1cfe0ebc72f43) | shirok | 26.7 | 2026-08-25 | 題材の発想 |
| [Knowledge Agent ノードの実例](https://qiita.com/ssfujita/items/8be112a1d43ab25f0cd9) | ssfujita | 26.4・26.7 | 2026-10-03 | 第5部の題材の発想、付録 D |
| [カスタムフローを A2A で呼ぶ例](https://qiita.com/yuji-arakawa/items/ac606c89728cb4dc2454) | yuji-arakawa | 26.7 | 2026-10-13 | 第28章 |

## 5　no.1-production-ready-suite と Oracle AI Data Platform

本書の環境を作るスタック（第2〜4章）と、第6部の連携で使う Oracle AI Data Platform（AIDP）の資料です。

| 資料 | 本書での使い方 |
|---|---|
| [no.1-production-ready-suite のリポジトリ](https://github.com/engchina/no.1-production-ready-suite)（README） | 第2〜5章（配備の前に用意するもの、Deploy to Oracle Cloud） |
| [外部の MCP クライアントから RAG / NL2SQL / Agent を使う（API キー）](https://github.com/engchina/no.1-production-ready-suite/blob/main/platform/docs/mcp-api-keys.md) | 第27章（利用者ごとの API キー） |
| [AIDP の連載の目次（36回）](https://qiita.com/engchina/items/7d9b69205f7565d13155)（2026-12-06） | 第4・27章 |
| [第9回　Agent を Deploy して Chat と A2A の endpoint を OCI 署名で呼ぶ](https://qiita.com/engchina/items/8fb81205fd8031da527f)（2026-11-29） | 第27章 |
| [第21回　Production Ready Agent から AIDP の Agent を A2A で呼ぶ](https://qiita.com/engchina/items/4397c6227dba58814630)（2026-11-30） | 第27章 |
| [第32回　Production Ready Suite との連携の中間まとめ](https://qiita.com/engchina/items/6f290b27f05a180109c6)（2026-12-06） | 第27・28章 |
| [第35回　AIDP の Agent から Production Ready Suite を MCP で呼ぶ](https://qiita.com/engchina/items/13c270be505c9ac3af71)（2026-12-06） | 第27章 |
| [第36回　Production Ready Agent から AIDP の Agent を A2A で呼ぶ（サーバー編）](https://qiita.com/engchina/items/428475e6ad9978c7674b)（2026-12-06） | 第27章 |

## まとめ

- 手順の基準は、本書の環境で確かめたことと、公式ガイド（26.10）です。
- ブログ、LiveLabs、Qiita の記事は、構成や注意点の参考にしました。版が古い記事は、画面の名前に気を付けて読みます。
