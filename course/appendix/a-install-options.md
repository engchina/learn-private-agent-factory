# 付録 A　ほかの導入方法

[← 第36章](../07-operations/ch36.md) ｜ [目次](../../README.md) ｜ [付録 B →](b-data.md)

本書の本文は、no.1-production-ready-suite（以下 Suite）のスタックで作った環境で進めました（第2〜5章）。PAF には、そのほかにも導入の方法があります。この付録では、公式ガイド 26.10 に書かれている導入方法の要点と、本書の Suite のスタックとの違いをまとめます。手を動かす章ではないので、Step の形にはしていません。

> **注意　この付録は公式ガイドの要約です**
> この付録の手順は、本書の環境では試していません。公式ガイド 26.10 の「Get Started」「Set Up」の各ページ（付録 E）に沿ってまとめたものです。実際に導入するときは、その時点の公式ガイドを読みながら進めてください。

## この付録で扱うこと

| 節 | 内容 |
|---|---|
| 1 | 導入方法を比べる |
| 2 | どの方法にも共通する前提 |
| 3 | キットで入れる（Linux・macOS、Quickstart と Production） |
| 4 | コンテナイメージを自分で動かす |
| 5 | OCI Marketplace のスタックで入れる |
| 6 | 本書の Suite のスタックとの違い |
| 7 | そのほかの入手方法と、試すだけのとき |

## 1　導入方法を比べる

第1章の図 1-3 で見た導入方法を、もう少し細かく比べます（図 A-1）。

![PAF の導入方法の比較表。Marketplace のスタック、キットの Quickstart と Production、コンテナイメージ、Suite のスタックを、動く場所、リポジトリのデータベース、画面の入口、秘密の値の渡し方、向く用途で比べている](../../images/appendix/A-01_install-compare.svg)

*図 A-1　PAF の導入方法の比較。右端の Suite のスタックが本書の方法で、スタックは内部でコンテナイメージの方法を使う。*

| 方法 | 公式ガイドのページ | ひとことで |
|---|---|---|
| キット（Quickstart） | Download Kit、Set Up on Linux／macOS | 手元のホストにキットを展開し、インストーラーで入れる。データベースもコンテナで用意される |
| キット（Production） | 同上 | 同じキットで、用意した Oracle AI Database 26ai をリポジトリにして入れる |
| コンテナイメージ | Deploy from a Container Image | Oracle Container Registry のイメージを、`podman run` で自分で動かす |
| OCI Marketplace のスタック | Install from OCI Marketplace | Marketplace の「Agent Factory」から Resource Manager のスタックで VM を作る |
| Suite のスタック（本書） | （Suite の README） | ADB・Suite・PAF をまとめて作る。PAF の部分はコンテナイメージの方法 |

公式ガイドは、Quickstart を「評価、デモ、手元での開発」向けとし、本番の配備の代わりには使わないように書いています。複数の人やチームが使う環境は Production にします。

## 2　どの方法にも共通する前提

### ホストとコンテナの実行環境

キットとコンテナイメージの方法では、コンテナの実行環境に **Podman と Podman Compose** を使います。公式ガイドが挙げる対応 OS は次のとおりです。

- Oracle Linux 8・9（x86_64 と ARM64）
- Ubuntu 24.04 LTS
- Red Hat Enterprise Linux 9.8・10.1
- macOS（Apple シリコンと Intel）

インストールと配備は、root ではない一般のユーザーで行い、Podman は rootless で使います。キットを展開する作業用のディレクトリ（staging directory）は NFS の上に置きません。

### ディスク・メモリー・ポート

| 項目 | Quickstart | Production |
|---|---|---|
| ディスク | 約 30 GB | 約 10 GB |
| メモリー | 約 10 GB | 約 8 GB |
| 使うポート | 8080、1521、11434 | 8080 |

8080 番が PAF の画面、1521 番が Quickstart のデータベース（Oracle AI Database 26ai Free）、11434 番が Ollama です。インストールの前に、これらのポートが空いていることを確かめます。

### リポジトリのデータベース

Quickstart 以外では、PAF の設定を保存するリポジトリのデータベースを自分で用意します。公式ガイドの「Database Preparation and Grants」の要点は次のとおりです。

- PAF のリポジトリ専用の DB ユーザー（ガイドでは `<DB_USER>`）を作り、ほかの業務データと混ぜない。本書でも、リポジトリの `AGENT_FACTORY_APP_USER` と業務データの `AOBA` を分けました（第5・9章）
- 読み取り専用の相棒のユーザー `AAI_RO_<DB_USER>` を作る（`CREATE SESSION` が要る）
- 初期化パラメータ `max_string_size` を `EXTENDED` にする（Production の場合）
- `CREATE JOB`、`SELECT ON SYS.V_$PARAMETER`、Oracle Text の `CTXAPP` と `EXECUTE ON CTXSYS.CTX_DDL` などの権限を付ける

`max_string_size` は、`<DB_USER>` で次の SQL を実行して確かめます。

```sql
SELECT value FROM sys.v_$parameter WHERE name = 'max_string_size';
```

`EXTENDED` でないときの変更の手順（データベースの再起動を伴う）は、Set Up on Linux／macOS と FAQ に載っています。

> **注意　Autonomous Database では `SYS.V_$PARAMETER` と書く**
> 公式ガイドの Known Issues によると、Autonomous Database では `GRANT SELECT ON V$PARAMETER` が受け付けられないことがあります。PAF は `SYS.V_$PARAMETER` への権限で準備を確かめるので、`GRANT SELECT ON SYS.V_$PARAMETER TO <DB_USER>;` と書きます。

### モデル

どの方法でも、生成モデルの接続先と資格情報が要ります。公式ガイドは、生成モデル・埋め込みモデルとも OCI Generative AI をいちばんに勧めています。埋め込みモデルは、指定しなければ同梱のローカルのモデル `multilingual-e5-base` が既定になります（本書の第7章で `cohere-embed-v4-osaka` に替えたものです）。

## 3　キットで入れる（Linux・macOS、Quickstart と Production）

### キットを入手して展開する

キットは、oracle.com の Private Agent Factory のダウンロードのページから、ホストの CPU に合うものを選び、使用許諾を読んで入手します。

| ホスト | 選ぶキット |
|---|---|
| Linux の ARM64、Apple シリコンの Mac | ARM 64 ビット用 |
| Linux の x86-64、Intel の Mac | x86-64 用 |

新しい空のディレクトリを作り、キットをコピーして展開します。

```bash
mkdir -p <作業用ディレクトリ>
cp <ダウンロードしたキット>.tar.gz <作業用ディレクトリ>/
cd <作業用ディレクトリ>
tar -xzf <ダウンロードしたキット>.tar.gz
```

> **注意　キットのファイル名はページによって違う**
> 公式ガイドの Download Kit のページは `oracle_agent_factory_<アーキテクチャ>_26.10.0.tar.gz` という名前を、Set Up on Linux／macOS のページは `applied_ai.tar.gz`・`applied_ai_arm64.tar.gz` という名前を書いています。実際にダウンロードしたファイルの名前で展開してください。以前の導入やアップグレードで使った作業用ディレクトリは使い回しません。

社内のネットワークでプロキシが要るときは、インストーラーを動かす前に `http_proxy`・`https_proxy`・`no_proxy`（と大文字の同名の変数）を設定します。

### インストーラーを実行する

作業用ディレクトリで、対話式のインストーラーを実行します。以前に入れたことがあるときだけ、先に `--reset` を付けて実行します。

```bash
bash interactive_install.sh --reset   # 以前に入れたことがあるときだけ
bash interactive_install.sh
```

インストーラーは、プロキシの有無、Linux の種類、`/tmp` の空き、コンテナレジストリの資格情報（Oracle Container Registry のトークン）などを順に尋ね、最後に導入のモードを尋ねます。

| モード | データベースの手作業 | 入るもの |
|---|---|---|
| **1) prod**（Production） | あり。インストーラーが出す SQL を SYSDBA で実行し、DB ユーザーと `AAI_RO_` ユーザーを作る | 用意した Oracle AI Database 26ai（PDB）につなぐ PAF |
| **2) quickstart** | なし | データベースもコンテナで用意される、すぐ試せる PAF |

Quickstart で生成モデルに Ollama を使うときは、Ollama はインストーラーでは入らないので、ホストに自分で入れて動かしておきます。

### ブラウザーで初期設定をする

インストーラーが終わると、PAF の URL が表示されます。既定は次の形です。

```text
https://<ホスト名>:8080/agentFactory/
```

既定の証明書は自己署名なので、ブラウザーに警告が出ます。開いたホストが自分のホストであることを確かめてから先へ進みます（本書の第5章では、警告を読み飛ばさずに済むよう CA 証明書を端末に信頼させました）。

画面では、次の順に初期設定をします。

1. **Configure User**：管理者のメールアドレスとパスワードを決める
2. **Configure Database Connection**（Production だけ）：Basic、Connection String、Wallet のどれかで接続し、**Test Connection** を押す
3. **Install Components**：**Install** を押し、数分待つ
4. **Configure LLM**：生成モデルを登録し、**Test Connection** のあとに保存する。埋め込みモデルもここで選べる
5. **Finish Installation** のあと、サインインする

### 入れたあとの操作

キットで入れた PAF は、作業用ディレクトリの `make` で操作します（公式ガイドの Manage Lifecycle）。

| やりたいこと | コマンド |
|---|---|
| ホストを再起動したあとに PAF を起動する | `make start` |
| 止める・再起動する | `make stop`、`make restart` |
| PAF のコンテナのログを見る | `make logsaai` |
| 診断用のログを ZIP にまとめる | `make diagnose` |

アップグレードしたあとは、新しい作業用ディレクトリでこれらのコマンドを実行します。古い作業用ディレクトリで実行すると、状態が食い違うことがあります。

## 4　コンテナイメージを自分で動かす

Oracle Container Registry の `database/applied-ai` のイメージを、自分で `podman run` して動かす方法です。本書の Suite のスタックも、PAF の VM の中でこのイメージを動かしています。そのため、本書でも第3章で、Oracle アカウントで使用条件を受諾し、Auth Token を用意しました。

公式ガイドの「Deploy from a Container Image」の流れは次のとおりです。

1. リポジトリのデータベース（PDB）に、PAF の DB ユーザーと `AAI_RO_<DB_USER>` を作る（`AAI_RO_` のユーザーは同じパスワードにする）
2. データを置く Podman のボリュームを作る
3. 管理者のパスワードと DB のパスワードを、Podman の secret として登録する
4. 秘密でない設定を `runtime.env` ファイルに書く（モード、管理者のユーザー名、DB の接続方式とホスト・ポート・サービス名など）
5. ボリューム、`runtime.env`、secret を付けて `podman run` する
6. `podman logs -f` で初期化（bootstrap）を見届け、終わってから `https://<ホスト>:8080` を開く

ボリュームと secret を作る部分は、ガイドでは次の形です。値は置き換え字で示します。

```bash
podman volume create agentfactory_selfcontained_mount
printf '%s' '<管理者のパスワード>' | podman secret create agent_factory_admin_password -
printf '%s' '<DB のパスワード>' | podman secret create agent_factory_db_password -
```

ADB のように Wallet で接続するデータベースでは、`runtime.env` で Wallet の接続方式を選び、Wallet の ZIP も secret として渡します。同じボリュームで新しいコンテナを起動すれば、前の配備の続きとして使えます。最初からやり直すときは、コンテナとボリュームを消し、DB ユーザーも新しく作るか、消して作り直します。

> **ヒント　本書の第5章との対応**
> 第5章 Step 1 で `podman logs paf` を見たのは、この方法の手順 6 にあたります。Suite のスタックでは、DB ユーザーの作成からコンテナの起動までを PAF の VM が初回の起動で行います。違いは第6節にまとめます。

## 5　OCI Marketplace のスタックで入れる

OCI Marketplace の「Agent Factory」の掲載から、Resource Manager のスタックで PAF の VM を作る方法です。スタックは VM を作り、ネットワークとデータベースへの接続を構成し、OCI Vault からシークレットを読みます。

### 先に用意するもの

スタックは、IAM ポリシー、動的グループ、Vault、鍵、シークレットを作りません。テナンシーの管理者と相談して、先に次のものを用意します。

- 有効な暗号鍵を持つ OCI Vault
- PAF の VM に一致する動的グループと、その動的グループに選んだ Vault の `secret-bundles` を読ませるポリシー
- Vault のシークレット：PAF 管理者のパスワード、アプリケーションの DB パスワード、（スタックに ADB を作らせるときは）ADB の ADMIN のパスワード
- 既にある ADB を使うときは、PAF 専用の DB ユーザーとその権限（第2節）

Oracle Container Registry の認証トークンは要りません。イメージは OCI Container Registry から取得されます。

### スタックの入力

| 枠 | 主な入力 |
|---|---|
| Compute | コンパートメント、可用性ドメイン、シェイプ（Flex なら OCPU とメモリー）、ブートボリューム（100 GB 以上）、SSH 公開鍵（ED25519 だけ） |
| Network | 既にある VCN とサブネットを使うか、新しい VCN を作るか。新しい VCN では、VM をパブリックかプライベートのサブネットに置き、ADB はプライベートで作られる |
| Application and Database | 既にある ADB を選ぶか、新しい ADB を作るか。PAF の DB ユーザーとパスワードのシークレット |
| Vault and Application Access | Vault、各シークレット、PAF 管理者のユーザー名、アプリケーションのポート（既定 8080）、接続を許す CIDR |

フォームの入力には、シークレットの OCID だけを入れます。パスワードやトークンそのものを、変数、タグ、ログに書かないように公式ガイドは注意しています。接続を許す CIDR に `0.0.0.0/0` を入れるのは短い試験のときだけにし、ふだんは会社の NAT や VPN の範囲に絞ります。

### 配備したあと

Plan と Apply のあと、スタックの **Outputs** でアプリケーションの URL（パブリックな VM なら `https://<VM のパブリック IP>:<ポート>/agentFactory/installation`）を控えます。Apply のあとも cloud-init とコンテナの準備に数分かかるので、VM を何度も再起動せずに待ちます。サインインしたら、**Model Management** で生成モデルを登録し、既定のモデルにします。

> **注意　Marketplace のスタックの制限**
> 公式ガイドによると、Wallet を使う mTLS のデータベースはこのスタックでは使えません。既定の証明書は自己署名で、OS のパッチ、脆弱性への対応、証明書、アクセスの管理は利用者の責任です。

## 6　本書の Suite のスタックとの違い

本書の Suite のスタックは、第4節のコンテナイメージを、OCI の上でデータベースごと再現できるように配備するものです。おもな違いを表にします。

| 観点 | キット・コンテナイメージ・Marketplace（公式ガイド） | Suite のスタック（本書） |
|---|---|---|
| 作るもの | PAF だけ（Marketplace は VM・ネットワーク・ADB も作れる） | ADB、Suite の VM、PAF の VM をまとめて作る（第4章） |
| 画面の入口 | `https://<ホスト>:8080/agentFactory/` | Nginx が 443 番で受け、`https://<PAF のホスト>/agentFactory/`（第5章） |
| 証明書 | 既定は自己署名 | PAF の VM が自作の CA で発行し、CA 証明書を端末に信頼させる（第5章） |
| イメージの取得 | キットとコンテナイメージは Oracle Container Registry の資格情報が要る。Marketplace は要らない | Oracle Container Registry の Auth Token をスタックに入れる（第3章） |
| 秘密の値 | インストーラー、Podman の secret、OCI Vault のシークレット | スタックの変数で渡し、PAF の VM の cloud-init に入る（第4章の注意） |
| リポジトリの DB ユーザー | 自分で作る（キットの Production、コンテナイメージ、既存の ADB を使う Marketplace） | PAF の VM が初回の起動で、ADMIN で作る（第5章） |
| 版の上げ方 | 公式ガイドの Upgrade Agent Factory | 第35章 |

どの方法でも、PAF の画面に入ってからの操作（第6章以降）は同じです。ただし、画面の URL のポートと証明書の扱いは方法によって違うので、本文の `https://<PAF のホスト>/agentFactory/` は、自分の環境の URL に読み替えてください。

## 7　そのほかの入手方法と、試すだけのとき

Oracle Blogs の記事「Private AI Agents, End to End」（2026年12月9日）は、上の方法のほかに、Oracle Base Database Cloud@Customer の上で動かす方法と、Oracle AI Database Operator 2.3.0 の `AgentFactory` カスタムリソースで Kubernetes に配備する方法を挙げています。本書では扱いません。

自分の環境を作らずに、まず画面を触ってみたいときは、Oracle LiveLabs のワークショップ「The Private Agent Factory: Turn Data into Action」（所要時間の目安は4時間）があります。リンクは付録 E にまとめました。

## まとめ

- PAF の導入方法には、キット（Quickstart・Production）、コンテナイメージ、OCI Marketplace のスタックがあり、本書の Suite のスタックはコンテナイメージを OCI の上でデータベースごと配備するものです。
- どの方法でも、リポジトリ専用の DB ユーザーと `AAI_RO_` ユーザー、`max_string_size` の `EXTENDED`、必要な権限、モデルの接続先が前提になります。
- 画面の入口のポートと証明書の扱いが方法ごとに違うので、本文の URL は自分の環境に読み替えます。
