# 第27章　公開フローをRESTとPythonから呼ぶ

第6部　フロー開発

モデル提供元のOCI APIキーと、完成したPAFフローを呼ぶ資格情報は用途が異なります。本章ではフローに対する利用者権限を使います。

**始める前に**　第25章を公開できる権限、PAFの信頼済みHTTPSホスト、公開Agent ID、対象リソース用の統合キーまたはSDKログイン権限。

**実機確認の範囲**　呼び出しには公開済みの研修用フローと利用権限が必要。

## Step 1　公開フローの呼出情報を確認する

AobaDeskをPublishし、チャットの Integration options でAgent IDと利用できる認証方式を確認する。Sample Code の対象が今回のCustom Workflowかを確かめる。

![① 試す場所は Playground。　② 公開は Publish。図はフローを組む前の状態。](../../steps/builder-play.png)

図 27-1　① 試す場所は Playground。　② 公開は Publish。図はフローを組む前の状態。

## Step 2　RESTで一件送る

「連携/呼出例.py」の説明に従い、まずrestモードでQ01を送る。キーは環境変数から読み、画面や教材に転記しない。エラーなら公開状態、キーの対象Agent、TLSを順に確認する。

## Step 3　SDKで同じ入力を送る

PAFの配布キットに含まれる対応版SDK wheelを仮想環境に導入する。同じスクリプトのsdkモードでPAFユーザーとしてログインし、同じAgent IDと入力で実行する。

## 確認すること

UI、REST、SDKで注文R101・追加料金1,200円・規約の根拠が一致する。文章の句読点の違いは許容する。

## 自力演習

別Agent用のキーで失敗したら、そのAgent IDを入れ替えて解決してよいか。

## 解答例

対象リソースに発行されたキーを確認する。意図した公開フローを呼べたことが合格条件である。

[この章の実習ファイル](../../../実習/連携/呼出例.py)

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/agent-factory-sdk.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../ch26/README.md)　｜　[次の章](../ch28/README.md)
