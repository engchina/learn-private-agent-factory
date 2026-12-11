# 第32章　ユーザー・グループと資源の権限を照合する

第8部　運用と修了制作

ログインできることと、注文台帳やフローを利用できることは別の確認です。利用者の立場から画面を見直しましょう。

**始める前に**　役割の異なる研修用ユーザーと、共有用に作った演習リソース。個人アカウントに強い権限を追加せず教材用に実施する。

## Step 1　研修用グループを確認する

1.1　User Management のユーザー一覧で、認証方式、状態、ロールを記録する。

1.2　Manage user groups で研修用の窓口グループとそのメンバーを確認する。

![① 新しい研修用グループが必要なときの作成入口。](../../steps/group-entry.png)

図 32-1　① 新しい研修用グループが必要なときの作成入口。

## Step 2　資源の共有先を照合する

Resource Management → Resource access で演習リソースを選び、Users と Groups の直接共有、およびグループ由来の権限を記録する。

![① Resource type を目的の資源に合わせる。](../../steps/resource-filter.png)

図 32-2（1）　① Resource type を目的の資源に合わせる。

![AobaRulesDec の Users タブ。追加のユーザーに直接アクセス権を付与していない状態。](../../steps/access-none.png)

図 32-2（2）　AobaRulesDec の Users タブ。追加のユーザーに直接アクセス権を付与していない状態。

## Step 3　二つの役割で試す

3.1　別々の研修セッションで、共有したフローの実行、編集画面の利用、未共有リソースの参照可否を確認する。

3.2　想定と異なれば所属グループとアプリロールを突き合わせる。

![画面の Learn more about Access Levels で、閲覧・編集・管理で可能な操作を比較する。](../../steps/access-levels.png)

図 32-3　画面の Learn more about Access Levels で、閲覧・編集・管理で可能な操作を比較する。

## 確認すること

縦軸をユーザー、横軸を「利用・編集・共有」とした表に実測値を記入する。試験終了後は追加した演習用共有を元に戻す。

## 自力演習

個人への直接共有を外してもアクセスが残る理由を一つ挙げる。

## 解答例

所属グループの共有から実効権限を得ている場合がある。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/manage-users.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../../07-admin/ch31/README.md)　｜　[次の章](../ch33/README.md)
