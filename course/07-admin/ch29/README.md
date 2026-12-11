# 第29章　認証・通知・プロキシを個別に点検する

第7部　管理者実習

窓口の公開前に「誰がログインするか」「通知が届くか」「外へ接続できるか」を一つずつ試します。

**始める前に**　研修管理者、テスト用IdP・メール受信箱・プロキシ。共有環境を変更する前に既存設定と復元手順を管理者と確認する。

**実機確認の範囲**　SSO・SMTP・プロキシの疎通確認には、それぞれの研修用接続先が必要。

## Step 1　別セッションでSSOを試す

1.1　Application Settings → SSO settings で研修用IdPを追加する。

1.2　画面のコールバックURLをIdP側の登録と照合し、既存管理セッションを保ったまま別のテストセッションでログインする。

![SSO登録の先頭でプロバイダーと接続名を指定する。](../../steps/sso-form.png)

図 29-1　SSO登録の先頭でプロバイダーと接続名を指定する。

## Step 2　通知用SMTPを設定する

2.1　SMTP configuration で演習サーバー・ポート・送信元・認証を設定する。

2.2　SMTPを使う演習用通知を発生させ、受信箱の時刻と件名を記録する。

![① Add SMTP server で通知用の接続先を設定する。](../../steps/smtp-entry.png)

図 29-2　① Add SMTP server で通知用の接続先を設定する。

## Step 3　プロキシを通る経路を確認する

3.1　Proxy Settings を開く。

3.2　Allow Insecure Http Urls、Allow User Supplied Proxy、Block Private Outbound Urls の各行を読む。

3.3　講師が許可した接続先のURLについて、どの規則が関係するか記録する。

3.4　共有環境では現在の設定のまま確認する。

![Allow Insecure Http Urls、Allow User Supplied Proxy、Block Private Outbound Urls の行を確認する。](../../steps/proxy-policy.png)

図 29-3　Allow Insecure Http Urls、Allow User Supplied Proxy、Block Private Outbound Urls の行を確認する。

## 確認すること

SSO、通知、疎通の結果を3行に分ける。準備できない外部サービスは未実施として、必要な接続情報を明記する。

## 自力演習

SSO成功だけでモデルへの通信も成功したと言えるか。

## 解答例

モデル通信はPAFホストから別の宛先へ出る。モデル接続テストで独立して確認する。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/configure-sso.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../../06-builder/ch28/README.md)　｜　[次の章](../ch30/README.md)
