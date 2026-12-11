# 第3章　空の Select database を診断する

第1部　初期設定

サンプル用DBが connected でも、Select AI で候補が空になることがあります。画面を二つ並べると確認すべき対象が絞れます。

**始める前に**　第2章の接続名と実際のサービス名を控える。DBのパッケージ権限の確認は演習DB担当者と行う。

## Step 1　登録した接続を調べる

1.1　Data Sources → Database で対象行の詳細を開く。

1.2　ホスト、サービス、接続ユーザーを確認し、講師管理の接続票と照合する。

1.3　認証値は記録しない。

![① DB接続を表示する。　② PDFを扱うときは File sources に切り替える。](../../steps/source-list.png)

図 3-1　① DB接続を表示する。　② PDFを扱うときは File sources に切り替える。

## Step 2　DBを選び三つのタブを確認する

2.1　Select AI Framework の Select database の更新ボタンを押し、候補を開く。

2.2　業務用の接続を選び、Credentials、Profiles、Vector indexes の表示を確認する。

![① 資格情報　② モデルのプロファイル　③ ベクトル索引。いずれも選択したDBが対象。](../../steps/select-tabs.png)

図 3-2　① 資格情報　② モデルのプロファイル　③ ベクトル索引。いずれも選択したDBが対象。

## Step 3　候補が空の理由を絞る

3.1　候補が空なら、同じPDBに同じユーザーで接続できるか、Select AI用パッケージを実行できるかを確認する。

3.2　見えているパッケージだけで実効権限を断定せず、DB担当者に対象ユーザー名を伝える。

![Select database を開き、登録した接続名が候補に現れるかを確認する。](../../steps/select-candidate.png)

図 3-3　Select database を開き、登録した接続名が候補に現れるかを確認する。

## 確認すること

実環境ではWallet接続を追加後に候補が0件から1件になり、3タブが表示された。この演習のために既存データソースを削除する必要はない。

## 自力演習

モデル用プロファイルを作りたい場合、選択直後にどのタブを見るか。

## 解答例

Profiles。先に必要なプロバイダー資格情報が Credentials にあるか確認する。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/select-ai.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../ch02/README.md)　｜　[次の章](../../02-start/ch04/README.md)
