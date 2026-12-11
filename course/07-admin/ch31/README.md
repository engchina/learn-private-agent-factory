# 第31章　Jira・Confluenceをつなぎ、DB切替を予行する

第7部　管理者実習

問い合わせ票の状態はJira、運用手順はConfluenceに置く場合があります。業務フローから見せる範囲を先に決めます。

**始める前に**　読取が許可された研修用JiraプロジェクトとConfluenceスペース。DB切替は机上演習とする。

**実機確認の範囲**　Jira・Confluenceは接続先を用意して実施する。Change DB は机上演習。

## Step 1　研修用の課題を読む

1.1　Application Settings → Jira config で研修サイトと参照可能プロジェクトを設定する。

1.2　共有に許可した読み取り範囲で、あらかじめ作成された確認用課題のキーと要約が取得できることを試す。

1.3　Application Settings → Jira Config を開き、Allowed Base URLs、Allowed Operations、Allowed Projects、Allowed Read Fields、Allowed Update Fields を順に読む。

1.4　演習用の案件を読むために必要な項目だけを書き出す。

![Jira Config で許可する操作・プロジェクト・読取／更新項目の範囲を確認する。](../../steps/hd-jira-policy.png)

図 31-1　Jira Config で許可する操作・プロジェクト・読取／更新項目の範囲を確認する。

## Step 2　研修用のページを取り込む

2.1　Confluence config で研修サイトの設定を確認する。

2.2　Data Sources → Confluence で対象スペースを選び、手順ページを取り込む。

2.3　ページ名と引用文を照合する。

2.4　Confluence Config の Allowed operations、Allowed space IDs or keys、Allowed page IDs を読む。

2.5　研修ページを参照できる範囲と書き込みの可否を分けて記録する。

![Confluence Config のポリシー。許可する操作、スペース、ページを限定できる。](../../steps/hd-confluence-policy.png)

図 31-2　Confluence Config のポリシー。許可する操作、スペース、ページを限定できる。

## Step 3　DB切替を机上で予行する

3.1　Change DB を開いて必要な対象情報を読み取る。

3.2　机上表に現行DB、新DB、対象Wallet、切替後に確かめるログイン・資料検索・フロー実行と復旧担当を記入する。

![Application Settings の全景。左のメニューから入り、本文に示した項目を選ぶ。](../../steps/hd-application-settings-change-db.png)

図 31-3　Application Settings の全景。左のメニューから入り、本文に示した項目を選ぶ。

## 確認すること

JiraとConfluenceの照会結果を別々に記録する。Change DBの演習成果は切替計画と確認項目であり、共有環境のDBは切り替えない。

## 自力演習

Confluenceの接続設定を保存しただけで新しいページを答えられるか。

## 解答例

対象ページへのアクセス、ソース選択、取り込み完了、Agent側の参照範囲を確認する。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/configure-jira.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../ch30/README.md)　｜　[次の章](../../08-operations/ch32/README.md)
