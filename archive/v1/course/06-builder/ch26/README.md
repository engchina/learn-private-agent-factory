# 第26章　MCPで在庫確認を依頼する

第6部　フロー開発

在庫サービスを利用する場合も、注文台帳とは別に「いつの情報か」を扱います。接続できなかったときは担当者に引き継ぎます。

**始める前に**　Step 1 はPAFから Microsoft Learn の公開MCPへのHTTPS接続が可能な環境を使う。Step 2 はPython 3.10以降と教材フォルダーを使い、外部の在庫サービスを用意せずに実行できる。

**実機確認の範囲**　大阪PAFで文書サービスの接続テストと保存まで実施した。在庫ツールは読者のPCと同じローカル構成で3回呼び出し、予約番号まで照合した。PAFから教材の在庫サーバーへの呼び出しは別の実習となる。

## Step 1　公開MCPをPAFに接続して保存する

1.1　MCP Servers → Add MCP server を押す。

1.2　Server name は AobaDocsPractice、Server URL は https://learn.microsoft.com/api/mcp、Authentication mode は Direct を選ぶ。

1.3　Test connection を押し、MCP connection successful を読んでから Add MCP server を押す。

1.4　一覧に名前と状態が表示される。

1.5　自社の接続先では指定された Basic Authentication、Bearer Token、OAuth、Auth Request を選ぶ。

1.6　OAuth の Authorization code は管理者の共有接続と利用者別サインインを区別する。

1.7　Client credentials はサービス自身の資格情報で接続する。

![MCP Servers の登録フォーム。サーバー名・URL・Direct を入力して接続を試す。](../../steps/hd-mcp-direct.png)

図 26-1（1）　MCP Servers の登録フォーム。サーバー名・URL・Direct を入力して接続を試す。

![AobaDocsPractice のテストに MCP connection successful が表示された。](../../steps/hd-mcp-direct-result.png)

図 26-1（2）　AobaDocsPractice のテストに MCP connection successful が表示された。

![接続テストが成功したことを確認してから右下の Add MCP server を押す。](../../steps/hd-mcp-direct-result-detail.png)

図 26-1（3）　接続テストが成功したことを確認してから右下の Add MCP server を押す。

![保存後の一覧。登録名 AobaDocsPractice と接続状態を確認する。](../../steps/hd-mcp-saved.png)

図 26-1（4）　保存後の一覧。登録名 AobaDocsPractice と接続状態を確認する。

![Authorization code を選んだときの接続主体の選択欄。](../../steps/hd-mcp-oauth.png)

図 26-1（5）　Authorization code を選んだときの接続主体の選択欄。

![Client credentials の設定欄。利用するサービスの管理者から値を受け取る。](../../steps/hd-mcp-client.png)

図 26-1（6）　Client credentials の設定欄。利用するサービスの管理者から値を受け取る。

## Step 2　教材の在庫ツールを3回呼び出す

2.1　教材を展開したディレクトリで python -m venv .venv を実行する。

2.2　Windows は .venv/Scripts/python.exe、macOS は .venv/bin/python を以下の python に使う。

2.3　python -m pip install "mcp>=1,<2" でライブラリを入れ、python 実習/連携/在庫MCP.py を起動して待つ。

2.4　もう一つの端末を同じフォルダーで開き、同じ仮想環境の python 実習/連携/MCPを試す.py を実行する。

2.5　公開ツール check_booking に続いて、一日目のPJ01は予約なし、PJ02はB01、翌日のPJ01はB03と出る。

2.6　3行の末尾が「一致」になることを確認する。

2.7　終了時はサーバー側で Ctrl+C を押す。

**MCPクライアントで確認した実行結果**

| 機器 | 照会日 | 実際の予約番号 | 判定 |
|---|---|---|---|
| PJ01 | 2026-12-12 | なし | 一致 |
| PJ02 | 2026-12-12 | B01 | 一致 |
| PJ01 | 2026-12-13 | B03 | 一致 |

## Step 3　接続失敗と予約なしを区別する

3.1　接続先の名前が誤っている場合を試す。

3.2　Add MCP server に戻り、試験名を AobaUnavailable、URL を https://aoba-training.invalid/mcp、Authentication mode を Direct として Test connection を押す。

3.3　エラーの Unable to resolve destination host を確認し、Cancel で閉じる。

3.4　利用者への回答には「予約状況を照会できないため、延長可否は担当者が確認します」と記載する。

3.5　自分の在庫サービスをPAFから呼ぶ場合は、PAFホストから到達できる認証付きHTTPSのURLを別名で登録する。

3.6　Agent Builder の Tools から MCP server を追加し、在庫サーバーと check_booking を選ぶ。

3.7　equipment と requested_date はStep 2と同じ値を使う。

3.8　公開文書用の AobaDocsPractice は在庫ツールを提供しない。

3.9　在庫サービスがない場合はここで第27章に進む。

![テスト用の無効な名前で、400 Bad Request と Unable to resolve destination host が出た。](../../steps/hd-mcp-failed.png)

図 26-3　テスト用の無効な名前で、400 Bad Request と Unable to resolve destination host が出た。

## 確認すること

ツール名・入力・取得結果を記録する。外部ツールの実データが教材と異なる場合は差異を記載し、回答を捏造しない。

## 自力演習

空き状況を取得できない場合の一文を書く。

## 解答例

「予約状況を照会できていないため、延長可否は担当者が確認します。」

[この章の実習ファイル](../../../実習/連携/在庫MCP.py)

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/add-mcp-server.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../ch25/README.md)　｜　[次の章](../ch27/README.md)
