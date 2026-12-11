# 第1章　大阪のモデルを登録し、接続を確かめる

第1部　初期設定

窓口は回答を書くモデルと、規約を探すモデルを使います。まず回答を一文生成し、文章生成だけを独立して確かめましょう。

**始める前に**　Model Management を編集できるユーザーと、演習用に承認された OCI 署名資格情報を用意する。

## Step 1　モデル設定を開く

左側の Configuration で Model Management を開く。Generative models タブを選び、右上の Add configuration を押す。右側に設定フォームが開く。

![① 左メニューの Model Management を開く。](../../steps/model-nav.png)

図 1-1（1）　① 左メニューの Model Management を開く。

![① Generative models を選ぶ。隣は埋め込みモデル用。](../../steps/model-list.png)

図 1-1（2）　① Generative models を選ぶ。隣は埋め込みモデル用。

![① Add configuration で新しい設定を開く。](../../steps/model-add.png)

図 1-1（3）　① Add configuration で新しい設定を開く。

## Step 2　モデルの種類と認証を選ぶ

Model type は Generative model、提供元は OCI GenAI を選ぶ。Serving mode を On demand、Authentication を API key にする。署名用の入力欄が現れる。

![① 回答を生成する Generative model を選ぶ。](../../steps/model-type.png)

図 1-2（1）　① 回答を生成する Generative model を選ぶ。

![① On demand を選ぶ。　② 認証は API key を選ぶ。](../../steps/model-choices.png)

図 1-2（2）　① On demand を選ぶ。　② 認証は API key を選ぶ。

## Step 3　大阪の接続情報を揃える

名前を OsakaGPTOSS120B、Model ID を openai.gpt-oss-120b、Region を ap-osaka-1 にする。Endpoint は https://inference.generativeai.ap-osaka-1.oci.oraclecloud.com を指定する。対象コンパートメントと同じプロファイルの User、Tenancy、Finger Print、Key File を設定する。

![生成モデル設定。Model ID の綴りを照合する。](../../steps/genkey.png)

図 1-3　生成モデル設定。Model ID の綴りを照合する。

## Step 4　接続を試して保存する

Test connection を押す。成功したら Save configuration を押し、一覧で OsakaGPTOSS120B が Active になったことを確認する。失敗した場合はリージョンと署名に使ったプロファイルを照合して再テストする。

![① Test connection を実行する。　② テスト後に Save configuration を押す。図はテスト前。](../../steps/model-test.png)

図 1-4（1）　① Test connection を実行する。　② テスト後に Save configuration を押す。図はテスト前。

![① 保存した設定名を確認する。　② Active を確認する。](../../steps/model-active.png)

図 1-4（2）　① 保存した設定名を確認する。　② Active を確認する。

## Step 5　テスト名とモデルを指定する

Utilities の Prompt Lab で新規テストを開く。Test name に AobaReception と入力し、生成モデルに OsakaGPTOSS120B を選ぶ。名前が空のままだと生成時に必須欄の入力を求められる。

![① 必須の Test name に AobaReception を入力する。](../../steps/lab-test-name.png)

図 1-5（1）　① 必須の Test name に AobaReception を入力する。

![① 保存した生成モデルを選ぶ。](../../steps/lab-model.png)

図 1-5（2）　① 保存した生成モデルを選ぶ。

## Step 6　一文を生成して結果を読む

Prompt に「受付済み、とだけ答えてください。」と入力し、Generate を押す。生成が終わったら Model Response を読む。実機では「受付済み」が返った。ここまででPAFから大阪の生成モデルを呼べたことを確認できる。

![① 短い日本語の確認文を入力する。](../../steps/lab-question.png)

図 1-6（1）　① 短い日本語の確認文を入力する。

![① Generate を押してモデルに入力を送る。](../../steps/lab-generate.png)

図 1-6（2）　① Generate を押してモデルに入力を送る。

![① 返答が「受付済み」になったことを読む。](../../steps/lab-answer.png)

図 1-6（3）　① 返答が「受付済み」になったことを読む。

## Step 7　埋め込みモデルを別に登録する

Model Management に戻り、Embedding models で別設定を追加する。Embedding model、OCI GenAI、API key を選び、名前を OsakaEmbed4、Model ID を cohere.embed-v4.0 とする。大阪を指定してテストし、成功後に保存する。第9章では取り込み画面の候補にこの名前が現れるかを確認する。

![① Embedding provider の選択値を OCI GenAI にする。](../../steps/embed-provider.png)

図 1-7（1）　① Embedding provider の選択値を OCI GenAI にする。

![埋め込みモデル設定。Model ID は cohere.embed-v4.0。](../../steps/embedkey.png)

図 1-7（2）　埋め込みモデル設定。Model ID は cohere.embed-v4.0。

## 確認すること

大阪の openai.gpt-oss-120b はPAFの保存済み一覧で Active を確認し、Prompt Lab から「受付済み」という応答を確認した。cohere.embed-v4.0 は大阪OCIの推論APIで文書入力・検索入力とも HTTP 200、検索入力で1,536次元を確認した。PAF経由の埋め込み・取り込みは未検証。

## 自力演習

OCI APIでは成功し、Prompt Labの候補が空のとき、最初にどこを見るか。

## 解答例

Generative models の保存済み一覧と対象ユーザーの利用権限を確認する。CLIの成功はPAFの接続テストの代わりにならない。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/llm-management.html)　｜　[全章の目次](../../../README.md)　｜　[次の章](../ch02/README.md)

[第1章を JIS B5 のPDFで読む](PAF_第01章_生成モデル_JIS-B5.pdf)
