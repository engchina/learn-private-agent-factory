# 第5章　自分のRAGに規約を一冊だけ渡す

第2部　入門

検索対象を一冊に絞ると、不適切な回答の原因が、資料不足なのか検索範囲の広さなのかを切り分けられます。

**始める前に**　生成モデル、埋め込みモデルと第2章の新版ファイルにアクセスできること。

**実機確認の範囲**　大阪の環境で AobaRulesDec を選び、AobaRentalRules を公開して会話画面を開いた。

## Step 1　新版だけを選ぶ

1.1　RAG Agents → Create agent で新版の規約を含むファイルソースを選ぶ。

1.2　選択内容に旧版や採点表が含まれていないか確認する。

![File system で新版だけを選択する。取り込み状態は ingested。](../../steps/hd-rag-one-source.png)

図 5-1　File system で新版だけを選択する。取り込み状態は ingested。

## Step 2　名前とモデルを設定する

2.1　名前を AobaRentalRules とし、説明に「2026年12月版・貸出規約」を記す。

2.2　生成モデルに第1章の設定を選び、検索用モデルの選択欄がある環境では OsakaEmbed4 を指定する。

2.3　確認画面で対象を見直して作成する。

![公開した AobaRentalRules の設定で OsakaGPTOSS120B が選択されている。](../../steps/hd-rag-settings.png)

図 5-2　公開した AobaRentalRules の設定で OsakaGPTOSS120B が選択されている。

## Step 3　公開したAgentを開く

3.1　一覧で AobaRentalRules の状態を確認し、公開後に Open agent から Messages を開く。

3.2　表示名を確かめる。

3.3　次章で質問を送る。

![RAG Agents の一覧から AobaRentalRules の Open agent を選ぶ。](../../steps/hd-rag-chosen.png)

図 5-3　RAG Agents の一覧から AobaRentalRules の Open agent を選ぶ。

## 確認すること

AobaRulesDec だけを使う AobaRentalRules を公開し、対象の会話画面を自分で開ける。

## 自力演習

Agentの説明を「法人特約も回答可能」にするには、何を追加検証するか。

## 解答例

法人特約を対象に加え、法人契約の日額を引用できるか独立した質問で確認する。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/create-knowledge-agent.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../ch04/README.md)　｜　[次の章](../ch06/README.md)
