# 第28章　A2Aで別の担当Agentを呼ぶ

第6部　フロー開発

受付と在庫照会を別担当にすると、提供側の公開と利用側の登録という二方向の準備が必要になります。

**始める前に**　研修用の公開フローと、A2Aの公開・受入れが許可された相手先。Agent CardのURLを講師から取得する。

**実機確認の範囲**　登録・検出フォームを実機で確認。相手側Agentへの依頼には有効なAgent Cardが必要。

## Step 1　提供側のAgent Cardを確認する

1.1　提供側の A2A → Agent Factory agents で対象の公開フローを確認する。

1.2　準備状態と利用範囲を確認して演習用のA2A公開を有効にし、Agent Cardの場所を控える。

![提供側は Agent Factory agents を開く。](../../steps/a2a-provider.png)

図 28-1　提供側は Agent Factory agents を開く。

## Step 2　利用側で相手を登録する

2.1　利用側の External agents → Add external agent にそのCardを指定し、検出された名称・機能・認証を確認する。

2.2　研修用接続を保存する。

![① Add external agent で相手側の登録を始める。](../../steps/a2a-register.png)

図 28-2（1）　① Add external agent で相手側の登録を始める。

![① Agent Card URL　② 認証方式　③ 入力後に Discover agent を実行する。](../../steps/a2a-discover.png)

図 28-2（2）　① Agent Card URL　② 認証方式　③ 入力後に Discover agent を実行する。

## Step 3　予約照会を委ねる

3.1　利用側のAgent Builderで External Agent を選び、登録済みAgentに「PJ02、2026-12-12の予約を確認」と依頼する。

3.2　提供側がB01を照会可能な構成であることを事前に確認する。

[台帳照合の実習ファイル](../../../実習/台帳を照合.py)　教材ZIPを展開し、ルートで python 実習/台帳を照合.py を起動する。表示されたローカルURLを開き、下図の演習名と入力値で「照合する」を押す。「実行するSQL」を開くと問い合わせ式を読める。

![同梱「台帳照合」の実行画面。① 条件を確認して「照合する」を押す。② 該当行と値を確認する。](../../steps/sheet-booking-PJ02.png)

図 28-3　同梱「台帳照合」の実行画面。① 条件を確認して「照合する」を押す。② 該当行と値を確認する。

## 確認すること

提供側の処理と利用側の応答が一往復として追える。Unavailableなら、公開・検出・認証のどの段階で止まったか記録する。

## 自力演習

提供側にAgentが表示されても、利用側のExternal agentsが空なのは矛盾か。

## 解答例

それぞれ別の登録処理である。外部接続の登録とアクセス権を確認する。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/a2a-agents.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../ch27/README.md)　｜　[次の章](../../07-admin/ch29/README.md)
