# 第31章　Jira・Confluenceをつなぎ、DB切替を予行する

第7部　管理者実習

問い合わせ票の状態はJira、運用手順はConfluenceに置く場合があります。業務フローから見せる範囲を先に決めます。

**始める前に**　読取が許可された研修用JiraプロジェクトとConfluenceスペース。DB切替は机上演習とする。

**実機確認の範囲**　Jira・Confluenceは接続先を用意して実施する。Change DB は机上演習。

## Step 1　研修用の課題を読む

1.1　Application Settings → Jira config で研修サイトと参照可能プロジェクトを設定する。

1.2　共有に許可した読み取り範囲で、あらかじめ作成された確認用課題のキーと要約が取得できることを試す。

![① Jira config　② Confluence config　③ Change DB。DB切替の机上演習では設定項目を読む。](../../steps/jira-tabs.png)

図 31-1　① Jira config　② Confluence config　③ Change DB。DB切替の机上演習では設定項目を読む。

## Step 2　研修用のページを取り込む

2.1　Confluence config で研修サイトの設定を確認する。

2.2　Data Sources → Confluence で対象スペースを選び、手順ページを取り込む。

2.3　ページ名と引用文を照合する。

![Allowed operations の欄で許可する操作を確認する。](../../steps/confluence-policy.png)

図 31-2　Allowed operations の欄で許可する操作を確認する。

## Step 3　DB切替を机上で予行する

3.1　Change DB を開いて必要な対象情報を読み取る。

3.2　机上表に現行DB、新DB、対象Wallet、切替後に確かめるログイン・資料検索・フロー実行と復旧担当を記入する。

![Change DB にある、切替先の Wallet ZIP を指定する欄。](../../steps/db-switch-wallet.png)

図 31-3　Change DB にある、切替先の Wallet ZIP を指定する欄。

## 確認すること

JiraとConfluenceの照会結果を別々に記録する。Change DBの演習成果は切替計画と確認項目であり、共有環境のDBは切り替えない。

## 自力演習

Confluenceの接続設定を保存しただけで新しいページを答えられるか。

## 解答例

対象ページへのアクセス、ソース選択、取り込み完了、Agent側の参照範囲を確認する。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/configure-jira.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../ch30/README.md)　｜　[次の章](../../08-operations/ch32/README.md)
