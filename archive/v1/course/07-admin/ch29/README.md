# 第29章　認証・通知・プロキシを個別に点検する

第7部　管理者実習

窓口の公開前に「誰がログインするか」「通知が届くか」「外へ接続できるか」を一つずつ試します。

**始める前に**　研修管理者、テスト用IdP・メール受信箱・プロキシ。共有環境を変更する前に既存設定と復元手順を管理者と確認する。

**実機確認の範囲**　SSO・SMTP・プロキシの疎通確認には、それぞれの研修用接続先が必要。

## Step 1　別セッションでSSOを試す

1.1　Application Settings → SSO settings で研修用IdPを追加する。

1.2　画面のコールバックURLをIdP側の登録と照合し、既存管理セッションを保ったまま別のテストセッションでログインする。

![Application Settings の全景。左のメニューから入り、本文に示した項目を選ぶ。](../../steps/hd-application-settings-sso-settings.png)

図 29-1　Application Settings の全景。左のメニューから入り、本文に示した項目を選ぶ。

## Step 2　通知用SMTPを設定する

2.1　SMTP configuration で演習サーバー・ポート・送信元・認証を設定する。

2.2　SMTPを使う演習用通知を発生させ、受信箱の時刻と件名を記録する。

![Application Settings の全景。左のメニューから入り、本文に示した項目を選ぶ。](../../steps/hd-application-settings-smtp-configuration.png)

図 29-2　Application Settings の全景。左のメニューから入り、本文に示した項目を選ぶ。

## Step 3　プロキシを通る経路を確認する

3.1　Proxy Settings を開き、Allow Insecure Http Urls、Allow User Supplied Proxy、Block Private Outbound Urls の現在値を読む。

3.2　自分のテスト用接続がどの規則に該当するかを書き出す。

3.3　共有環境では現在値を記録する。

![Application Settings の全景。左のメニューから入り、本文に示した項目を選ぶ。](../../steps/hd-application-settings-proxy-settings.png)

図 29-3　Application Settings の全景。左のメニューから入り、本文に示した項目を選ぶ。

## 確認すること

SSO、通知、疎通の結果を3行に分ける。準備できない外部サービスは未実施として、必要な接続情報を明記する。

## 自力演習

SSO成功だけでモデルへの通信も成功したと言えるか。

## 解答例

モデル通信はPAFホストから別の宛先へ出る。モデル接続テストで独立して確認する。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/configure-sso.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../../06-builder/ch28/README.md)　｜　[次の章](../ch30/README.md)
