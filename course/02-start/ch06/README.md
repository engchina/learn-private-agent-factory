# 第6章　自分のRAGに規約を一冊だけ渡す

第2部　入門

検索対象を一冊に絞ると、不適切な回答の原因が、資料不足なのか検索範囲の広さなのかを切り分けられます。

**始める前に**　生成モデル、埋め込みモデルと第2章の新版ファイルにアクセスできること。

**実機確認の範囲**　AobaRulesDec を選択し、AobaRentalRules を公開して会話画面を開いた。第2条は同梱の規約原本で照合する。

## Step 1　新版だけを選ぶ

1.1　RAG Agents → Create agent で新版の規約を含むファイルソースを選ぶ。

1.2　選択内容に旧版や採点表が含まれていないか確認する。

![① 自習用の新規作成は Create agent から始める。](../../steps/rag-list.png)

図 6-1（1）　① 自習用の新規作成は Create agent から始める。

![① File system に切り替え、下の検索欄で資料を探す。](../../steps/rag-files.png)

図 6-1（2）　① File system に切り替え、下の検索欄で資料を探す。

![新版の AobaRulesDec の行を選ぶ。](../../steps/rag-selected.png)

図 6-1（3）　新版の AobaRulesDec の行を選ぶ。

## Step 2　名前とモデルを設定する

2.1　名前を AobaRentalRules とし、説明に「2026年12月版・貸出規約」を記す。

2.2　生成モデルに第1章の設定を選び、検索用モデルの選択欄がある環境では OsakaEmbed4 を指定する。

2.3　確認画面で対象を見直して作成する。

![Agent name、Description、Generative Model の三欄を埋める。](../../steps/rag-config.png)

図 6-2（1）　Agent name、Description、Generative Model の三欄を埋める。

![作成した AobaRentalRules の会話画面を開く。](../../steps/rag-messages.png)

図 6-2（2）　作成した AobaRentalRules の会話画面を開く。

## Step 3　標準契約の日額を尋ねる

3.1　準備完了後にチャットを開き、「標準契約のプロジェクターを1日延長すると税込いくらですか」と入力する。

3.2　引用元から第2条を開く。

![貸出規約・新版・第2条（配布PDF抜粋）。適用日と「1台につき1暦日」を照合する。](../../steps/rule2.png)

図 6-3　貸出規約・新版・第2条（配布PDF抜粋）。適用日と「1台につき1暦日」を照合する。

## 確認すること

新版の金額は1台1暦日1,200円。注文に確定予約があるかはまだ照会していない。

## 自力演習

Agentの説明を「法人特約も回答可能」にするには、何を追加検証するか。

## 解答例

法人特約を対象に加え、法人契約の日額を引用できるか独立した質問で確認する。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/create-knowledge-agent.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../ch05/README.md)　｜　[次の章](../ch07/README.md)
