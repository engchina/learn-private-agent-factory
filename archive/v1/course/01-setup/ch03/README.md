# 第3章　空の Select database を診断する

第1部　初期設定

サンプル用DBが connected でも、Select AI で候補が空になることがあります。画面を二つ並べると確認すべき対象が絞れます。

**始める前に**　第2章の接続名と実際のサービス名を控える。DBのパッケージ権限の確認は演習DB担当者と行う。

## Step 1　登録した接続を調べる

1.1　Data Sources → Database で自分が登録した接続行を開く。

1.2　第2章で選んだサービスとスキーマの組を確認する。

1.3　図に Suite AIDP Select AI と出る箇所は、自分の Aoba Rental DB に読み替える。

![選択を開くと Suite AIDP Select AI が候補に出る。教材では自分の研修用接続を選ぶ。](../../steps/hd-select-db-option.png)

図 3-1　選択を開くと Suite AIDP Select AI が候補に出る。教材では自分の研修用接続を選ぶ。

## Step 2　DBを選び三つのタブを確認する

2.1　Select AI Framework の Select database の更新ボタンを押し、候補を開く。

2.2　業務用の接続を選び、Credentials、Profiles、Vector indexes の表示を確認する。

![DB選択後の Credentials。資格情報が0件でもデータベース自体は選択済み。](../../steps/hd-select-credentials.png)

図 3-2（1）　DB選択後の Credentials。資格情報が0件でもデータベース自体は選択済み。

![選択した研修DBの Profiles を確認する。](../../steps/hd-select-profiles.png)

図 3-2（2）　選択した研修DBの Profiles を確認する。

![Vector indexes。RAGでDB側のベクトル索引を使うときに確認する。](../../steps/hd-select-indexes.png)

図 3-2（3）　Vector indexes。RAGでDB側のベクトル索引を使うときに確認する。

## Step 3　候補が空の理由を絞る

3.1　候補が空なら、同じPDBに同じユーザーで接続できるか、Select AI用パッケージを実行できるかを確認する。

3.2　見えているパッケージだけで実効権限を断定せず、DB担当者に対象ユーザー名を伝える。

3.3　大阪では Suite AIDP Select AI を実際に選択でき、Access は Partial access (5/6) だった。

3.4　内訳の Network ACL に DBMS_NETWORK_ACL_ADMIN の不足が表示された。

3.5　DB候補が空の段階と、選んだ後のパッケージ確認を区別する。

![Access の内訳。大阪の演習ユーザーでは Network ACL のパッケージ確認が Missing。](../../steps/hd-select-access.png)

図 3-3　Access の内訳。大阪の演習ユーザーでは Network ACL のパッケージ確認が Missing。

## 確認すること

実環境ではWallet接続を追加後に候補が0件から1件になり、3タブが表示された。この演習のために既存データソースを削除する必要はない。

## 自力演習

モデル用プロファイルを作りたい場合、選択直後にどのタブを見るか。

## 解答例

Profiles。先に必要なプロバイダー資格情報が Credentials にあるか確認する。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/select-ai.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../ch02/README.md)　｜　[次の章](../../02-start/ch04/README.md)
