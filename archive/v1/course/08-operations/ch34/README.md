# 第34章　DB Agent Engineの実行条件を確かめる

第8部　運用と修了制作

第3章ではDBを選べることを確認しました。今回はDB自身が互換フローを実行できるかを調べます。

**始める前に**　DB内実行対応のPDB、互換モデル、管理者が用意したDB権限とネットワーク。既存DB接続の成功だけでは不足する。

**実機確認の範囲**　大阪の openai.gpt-oss-120b と演習用DBを選び、readiness を実行した。生成用手続きと UTL_HTTP は利用可能だったが、モデル資格情報の作成・エンドポイントのアクセスには管理者設定が必要だった。

## Step 1　DBの資格情報とプロファイルを照合する

1.1　Select AI Framework で対象DBを選び、CredentialsとProfilesの対象モデルを照合する。

1.2　Vector indexesとネットワークACL関連機能は必要な権限と用途がある場合に確認する。

![選択した研修DBの Profiles を確認する。](../../steps/hd-select-profiles.png)

図 34-1　選択した研修DBの Profiles を確認する。

## Step 2　実行先の準備状態を確認する

2.1　DB Agent Engine でモデルとExecution databaseを選び、Check readiness を実行する。

2.2　モデルが候補にない、権限不足、到達不能を別々に記録し、必要な項目だけをDB担当者に引き渡す。

![大阪のモデルと研修用DBを選んで readiness を実行。各チェックの結果を個別に読む。](../../steps/hd-db-readiness.png)

図 34-2　大阪のモデルと研修用DBを選んで readiness を実行。各チェックの結果を個別に読む。

## Step 3　小さな入力で試す

3.1　準備が完了したら、Agent Builderで演習フローのコピーを開く。

3.2　DB実行に対応する構成を選び、同じ実行DBを指定し、最小入力で試す。

3.3　互換性エラーなら示されたノードと実行対象を控える。

![AobaDesk の DB Agent Engine スイッチと説明。準備確認後に専用の演習フローで切り替える。](../../steps/hd-engine-builder.png)

図 34-3　AobaDesk の DB Agent Engine スイッチと説明。準備確認後に専用の演習フローで切り替える。

## 確認すること

対象PDB・モデルの組とreadiness結果、実行結果を別々に残す。環境確認時にはモデル候補0件でreadiness未実行だった。

## 自力演習

実行先だけを別のPDBに変えたとき、以前の合格記録を使えるか。

## 解答例

対象の組が変わるため再チェックが必要。利用可能なパッケージ・権限・外向き通信を再確認する。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/in-db-executor.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../ch33/README.md)　｜　[次の章](../ch35/README.md)
