# 第27章　公開フローをRESTとPythonから呼ぶ

第6部　フロー開発

モデル提供元のOCI APIキーと、完成したPAFフローを呼ぶ資格情報は用途が異なります。本章ではフローに対する利用者権限を使います。

**始める前に**　第25章で自分が公開した AobaDesk と、そのフローを実行できるPAFローカルアカウントを使用する。受付専用の AobaDeskIntake は第24章の成果として残す。

**実機確認の範囲**　受付版の公開は確認済み。業務版 AobaDesk に対するRESTとSDKの応答は実機での採録待ち。ここでは同一のIDと入力で実行し、各自の返答を記録する。

## Step 1　公開フローの呼出情報を確認する

1.1　My Custom Flows で業務版 AobaDesk を選んで Publish する。

1.2　公開済み一覧で名前を読み返す。

1.3　AobaDesk のチャットから Integration options を開き、Agent ID for SDK、Endpoint URL、API Key の対象が同じフローであることを確認する。

![AobaDesk の Integration options から Endpoint URL を確認する。各自の環境の値を使う。](../../steps/hd-business-endpoint.png)

図 27-1　AobaDesk の Integration options から Endpoint URL を確認する。各自の環境の値を使う。

## Step 2　RESTで一件送る

2.1　API Key で AobaDesk 用の統合キーを用意する。

2.2　展開フォルダーの端末で PAF_BASE_URL に自分のAPIベースURL（末尾 /agentFactory/v1）、PAF_AGENT_ID に取得したIDを設定する。

2.3　PowerShellでは $env:PAF_AGENT_ID="自分のID" の書式を使い、PAF_BASE_URL も同様に設定する。

2.4　Macでは export PAF_AGENT_ID="自分のID" の書式を使う。

2.5　python 実習/連携/呼出例.py rest を実行し、非表示の入力欄で統合キーを渡す。

2.6　結果の message から注文、料金、根拠を記録する。

![API Key の発行入口。Endpoint と ID だけでは外部から呼び出せない。](../../steps/hd-business-api.png)

図 27-2　API Key の発行入口。Endpoint と ID だけでは外部から呼び出せない。

## Step 3　SDKで同じ入力を送る

3.1　PAF 26.10配布キットの applied-ai/kit/sdk から対応する .whl を取得する。

3.2　python -m venv .venv を実行し、Windowsは .venv/Scripts/python.exe、Macは .venv/bin/python を以後の python に使う。

3.3　python -m pip install "取得したwheelのパス" の後、同じ端末で python 実習/連携/呼出例.py sdk を実行する。

3.4　自分のPAFローカルアカウントでログインし、同じ AobaDesk への返答をRESTの返答と比べる。

![同じ業務フローの Agent ID for SDK を選択する。IDの値はマスクした。](../../steps/hd-business-sdk.png)

図 27-3　同じ業務フローの Agent ID for SDK を選択する。IDの値はマスクした。

## 確認すること

UI、REST、SDKで注文R101・追加料金1,200円・規約の根拠が一致する。文章の句読点の違いは許容する。

## 自力演習

HTTP 403が返ったとき、取得したIDとキーがどの公開フローに属するか、どこで確かめるか。

## 解答例

対象リソースに発行されたキーを確認する。意図した公開フローを呼べたことが合格条件である。

[この章の実習ファイル](../../../実習/連携/呼出例.py)

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/agent-factory-sdk.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../ch26/README.md)　｜　[次の章](../ch28/README.md)
