# 第1章　大阪のモデルを登録し、接続を確かめる

第1部　初期設定

窓口は回答を書くモデルと、規約を探すモデルを使います。まず回答を一文生成し、文章生成だけを独立して確かめましょう。

**始める前に**　Model Management を編集できるユーザーと、演習用に承認された OCI 署名資格情報を用意する。

## Step 1　モデル設定を開く

1.1　左側の Configuration で Model Management を開く。

![① 左メニューの Model Management を開く。](../../steps/model-nav.png)

図 1-1（1）　① 左メニューの Model Management を開く。

1.2　Generative models タブを選び、右上の Add configuration を押す。

![① Generative models を選ぶ。隣は埋め込みモデル用。](../../steps/model-list.png)

図 1-1（2）　① Generative models を選ぶ。隣は埋め込みモデル用。

![① Add configuration で新しい設定を開く。](../../steps/model-add.png)

図 1-1（3）　① Add configuration で新しい設定を開く。

1.3　右側に設定フォームが開く。

## Step 2　モデルの種類と認証を選ぶ

2.1　Model type は Generative model、提供元は OCI GenAI を選ぶ。

![① 回答を生成する Generative model を選ぶ。](../../steps/model-type.png)

図 1-2（1）　① 回答を生成する Generative model を選ぶ。

2.2　Serving mode を On demand、Authentication を API key にする。

![① On demand を選ぶ。　② 認証は API key を選ぶ。](../../steps/model-choices.png)

図 1-2（2）　① On demand を選ぶ。　② 認証は API key を選ぶ。

2.3　署名用の入力欄が現れる。

## Step 3　大阪の接続情報を揃える

3.1　名前を OsakaGPTOSS120B、Model ID を openai.gpt-oss-120b、Region を ap-osaka-1 にする。

3.2　Endpoint は https://inference.generativeai.ap-osaka-1.oci.oraclecloud.com を指定する。

3.3　対象コンパートメントと同じプロファイルの User、Tenancy、Finger Print、Key File を設定する。

![生成モデル設定。Model ID の綴りを照合する。](../../steps/genkey.png)

図 1-3　生成モデル設定。Model ID の綴りを照合する。

## Step 4　接続を試して保存する

4.1　Test connection を押す。

![① Test connection を実行する。　② テスト後に Save configuration を押す。図はテスト前。](../../steps/model-test.png)

図 1-4（1）　① Test connection を実行する。　② テスト後に Save configuration を押す。図はテスト前。

4.2　成功したら Save configuration を押し、一覧で OsakaGPTOSS120B が Active になったことを確認する。

![① 保存した設定名を確認する。　② Active を確認する。](../../steps/model-active.png)

図 1-4（2）　① 保存した設定名を確認する。　② Active を確認する。

4.3　失敗した場合はリージョンと署名に使ったプロファイルを照合して再テストする。

## Step 5　テスト名とモデルを指定する

5.1　Utilities の Prompt Lab で新規テストを開く。

5.2　Test name に AobaReception と入力し、生成モデルに OsakaGPTOSS120B を選ぶ。

![① 必須の Test name に AobaReception を入力する。](../../steps/lab-test-name.png)

図 1-5（1）　① 必須の Test name に AobaReception を入力する。

![① 保存した生成モデルを選ぶ。](../../steps/lab-model.png)

図 1-5（2）　① 保存した生成モデルを選ぶ。

5.3　名前が空のままだと生成時に必須欄の入力を求められる。

## Step 6　一文を生成して結果を読む

6.1　Prompt に「受付済み、とだけ答えてください。」と入力し、Generate を押す。

![① 短い日本語の確認文を入力する。](../../steps/lab-question.png)

図 1-6（1）　① 短い日本語の確認文を入力する。

![① Generate を押してモデルに入力を送る。](../../steps/lab-generate.png)

図 1-6（2）　① Generate を押してモデルに入力を送る。

6.2　生成が終わったら Model Response を読む。

6.3　実機では「受付済み」が返った。

![① 返答が「受付済み」になったことを読む。](../../steps/lab-answer.png)

図 1-6（3）　① 返答が「受付済み」になったことを読む。

6.4　ここまででPAFから大阪の生成モデルを呼べたことを確認できる。

## Step 7　埋め込みモデルを別に登録する

7.1　Model Management に戻り、Embedding models で別設定を追加する。

7.2　Embedding model、OCI GenAI、API key を選び、名前を OsakaEmbed4、Model ID を cohere.embed-v4.0 とする。

![① Embedding provider の選択値を OCI GenAI にする。](../../steps/embed-provider.png)

図 1-7（1）　① Embedding provider の選択値を OCI GenAI にする。

![埋め込みモデル設定。Model ID は cohere.embed-v4.0。](../../steps/embedkey.png)

図 1-7（2）　埋め込みモデル設定。Model ID は cohere.embed-v4.0。

7.3　大阪を指定してテストし、成功後に保存する。

![接続テスト成功後に有効になった Save configuration を押す。](../../steps/embed-save.png)

図 1-7（3）　接続テスト成功後に有効になった Save configuration を押す。

![Embedding models の保存済み一覧に OsakaEmbed4 が現れる。](../../steps/embed-active.png)

図 1-7（4）　Embedding models の保存済み一覧に OsakaEmbed4 が現れる。

7.4　第9章では取り込み画面の候補にこの名前が現れるかを確認する。

## 確認すること

大阪の openai.gpt-oss-120b は Prompt Lab と Agent Builder の Playground で日本語の応答を確認した。cohere.embed-v4.0 は大阪OCI APIで検索入力1,536次元を確認した。PAFでも接続テスト後に OsakaEmbed4 を保存し、同モデルで2件の文書取り込みが Completed になった。

## 自力演習

OCI APIでは成功し、Prompt Labの候補が空のとき、最初にどこを見るか。

## 解答例

Generative models の保存済み一覧と対象ユーザーの利用権限を確認する。CLIの成功はPAFの接続テストの代わりにならない。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/llm-management.html)　｜　[全章の目次](../../../README.md)　｜　[次の章](../ch02/README.md)

[第1章を JIS B5 のPDFで読む](PAF_第01章_生成モデル_JIS-B5.pdf)
