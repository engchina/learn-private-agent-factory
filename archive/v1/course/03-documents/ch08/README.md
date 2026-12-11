# 第8章　検索できない原因を切り分ける

第3部　文書活用

Agentが法人料金を答えられなくても、モデル故障とは限りません。成功する質問を一つ残して原因を狭めます。

**始める前に**　第6章の動作品と、参照対象に含めていない法人特約を用いる。

**実機確認の範囲**　2ソースを選んで AobaContractRules を公開した。第25章の業務草稿に接続すると、R103の質問に900円（税込）・法人特約第1条と返った。

## Step 1　法人特約を含む別のAgentを用意する

1.1　AobaRentalRules の文書一覧で新版だけが選ばれていることを確かめる。

1.2　法人料金の根拠も必要になったときは、RAG Agents → Create agent → File system で AobaRulesDec と AobaCorporateTerms の2件を選ぶ。

1.3　旧版 AobaRulesNov を外したまま Next を押し、AobaContractRules と名付ける。

1.4　説明に『新版規約と法人特約を照合し、延長料金の根拠を日本語で回答する』と書き、OsakaGPTOSS120B を選ぶ。

![新版と法人特約の2件を選ぶ。旧版は未選択のまま進む。](../../steps/hd-rag-two-sources.png)

図 8-1（1）　新版と法人特約の2件を選ぶ。旧版は未選択のまま進む。

![法人向けAgentの名前と大阪の生成モデルの入力例。](../../steps/hd-contract-model.png)

図 8-1（2）　法人向けAgentの名前と大阪の生成モデルの入力例。

## Step 2　対象を照合して公開する

2.1　Next を押し、確認画面で2件の資料、名前とモデルを照合して Publish agent を押す。

2.2　一覧で AobaRentalRules と AobaContractRules の両方を探す。

2.3　R103について法人契約で1日延長した場合の日額を尋ねる。

2.4　法人特約第1条の900円と照合する。

2.5　会話欄が表示されない環境では第25章の Playground から同じ規約Agentを使う。

![対象を見直して Publish agent を押す。](../../steps/hd-contract-publish.png)

図 8-2（1）　対象を見直して Publish agent を押す。

![公開後、単独規約版と法人特約を含む版が別々に一覧に並ぶ。](../../steps/hd-contract-ready.png)

図 8-2（2）　公開後、単独規約版と法人特約を含む版が別々に一覧に並ぶ。

## Step 3　モデルの接続状態を確認する

3.1　Model Management で生成と埋め込みを分けて接続状態を確認する。

3.2　モデル名を変える前に、検索対象の不足だけで説明できるか判断する。

![生成モデル一覧で保存済みの構成を確認する。](../../steps/hd-model-management-generative-models.png)

図 8-3　生成モデル一覧で保存済みの構成を確認する。

## 確認すること

「標準料金は引用可、法人特約は未選択」と書ければ、追加すべき資料が特定できる。

## 自力演習

別ユーザーだけが資料を選べない場合、次に何を見るか。

## 解答例

Resource Management で対象ソースの個人・グループ共有を確認する。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/ai-knowledge-store.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../../02-start/ch07/README.md)　｜　[次の章](../ch09/README.md)
