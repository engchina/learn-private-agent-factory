# 第1章　大阪のモデルを登録し、接続を確かめる

第1部　初期設定

窓口は回答を書くモデルと、規約を探すモデルを使います。まず回答を一文生成し、文章生成だけを独立して確かめましょう。

**始める前に**　Model Management を編集できるユーザーと、演習用に承認された OCI 署名資格情報を用意する。

## Step 1　モデル設定を開く

1.1　左側の Configuration で Model Management を開く。

1.2　Generative models タブを選び、右上の Add configuration を押す。

1.3　右側に設定フォームが開く。

![生成モデル一覧で保存済みの構成を確認する。](../../steps/hd-model-management-generative-models.png)

図 1-1　生成モデル一覧で保存済みの構成を確認する。

## Step 2　モデルの種類と認証を選ぶ

2.1　Model type は Generative model、提供元は OCI GenAI を選ぶ。

2.2　Serving mode を On demand、Authentication を API key にする。

2.3　署名用の入力欄が現れる。

![生成モデル、On demand、API key を選ぶ。](../../steps/hd-model-auth.png)

図 1-2　生成モデル、On demand、API key を選ぶ。

## Step 3　大阪の接続情報を揃える

3.1　名前を OsakaGPTOSS120B、Model ID を openai.gpt-oss-120b、Region を ap-osaka-1 にする。

3.2　Endpoint は https://inference.generativeai.ap-osaka-1.oci.oraclecloud.com を指定する。

3.3　対象コンパートメントと同じプロファイルの User、Tenancy、Finger Print、Key File を設定する。

![大阪のモデルID、リージョン、署名鍵の入力位置。秘密情報を入力する前の画面。](../../steps/hd-model-osaka.png)

図 1-3　大阪のモデルID、リージョン、署名鍵の入力位置。秘密情報を入力する前の画面。

## Step 4　接続を試して保存する

4.1　Test connection を押す。

4.2　成功したら Save configuration を押し、一覧で OsakaGPTOSS120B が Active になったことを確認する。

4.3　失敗した場合はリージョンと署名に使ったプロファイルを照合して再テストする。

4.4　Data Analysis Agents で使う前に、このモデルのアクションメニューから Set as my default LLM を選ぶ。

4.5　一覧でモデル名の横に Default が付く。

![生成モデル一覧で保存済みの構成を確認する。](../../steps/hd-model-management-generative-models.png)

図 1-4　生成モデル一覧で保存済みの構成を確認する。

## Step 5　テスト名とモデルを指定する

5.1　Utilities の Prompt Lab で新規テストを開く。

5.2　Test name に AobaReception と入力し、生成モデルに OsakaGPTOSS120B を選ぶ。

5.3　名前が空のままだと生成時に必須欄の入力を求められる。

![テスト名・モデル・日本語の指示を確認し Generate を押す。](../../steps/hd-prompt-input.png)

図 1-5　テスト名・モデル・日本語の指示を確認し Generate を押す。

## Step 6　一文を生成して結果を読む

6.1　Prompt に「受付済み、とだけ答えてください。」と入力し、Generate を押す。

6.2　生成が終わったら Model Response を読む。

6.3　実機では「受付済み」が返った。

6.4　ここまででPAFから大阪の生成モデルを呼べたことを確認できる。

![大阪のモデルへの実行結果。Model Response に「受付済み」と返った。](../../steps/hd-prompt-result.png)

図 1-6　大阪のモデルへの実行結果。Model Response に「受付済み」と返った。

## Step 7　埋め込みモデルを別に登録する

7.1　Model Management に戻り、Embedding models で別設定を追加する。

7.2　Embedding model、OCI GenAI、API key を選び、名前を OsakaEmbed4、Model ID を cohere.embed-v4.0 とする。

7.3　大阪を指定してテストし、成功後に保存する。

7.4　第9章では取り込み画面の候補にこの名前が現れるかを確認する。

![Model Management の全景。左のメニューから入り、本文に示した項目を選ぶ。](../../steps/hd-model-management-embedding-models.png)

図 1-7　Model Management の全景。左のメニューから入り、本文に示した項目を選ぶ。

## 確認すること

大阪の openai.gpt-oss-120b は Prompt Lab と Agent Builder の Playground で日本語の応答を確認した。cohere.embed-v4.0 は大阪OCI APIで検索入力1,536次元を確認した。PAFでも接続テスト後に OsakaEmbed4 を保存し、同モデルで2件の文書取り込みが Completed になった。

## 自力演習

OCI APIでは成功し、Prompt Labの候補が空のとき、最初にどこを見るか。

## 解答例

Generative models の保存済み一覧と対象ユーザーの利用権限を確認する。CLIの成功はPAFの接続テストの代わりにならない。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/llm-management.html)　｜　[全章の目次](../../../README.md)　｜　[次の章](../ch02/README.md)

[第1章を JIS B5 のPDFで読む](PAF_第01章_生成モデル_JIS-B5.pdf)
