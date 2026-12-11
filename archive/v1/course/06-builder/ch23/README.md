# 第23章　テンプレートから入出力を追う

第6部　フロー開発

完成済みのフローを複製し、まず一つのメッセージがどこを通るかを追います。外部サービスの接続を必要としない例から始めます。

**始める前に**　Template Gallery と Agent Builder を編集できる研修用アカウント、利用可能な生成モデル。

## Step 1　テンプレートを検索する

1.1　Template Gallery の候補から、入力→生成→出力が分かるものを選ぶ。

1.2　名称と使用ノードを記録してBuilderで開き、研修用の別名で保存する。

![Template Gallery の全景。左のメニューから入り、本文に示した項目を選ぶ。](../../steps/hd-template-gallery.png)

図 23-1　Template Gallery の全景。左のメニューから入り、本文に示した項目を選ぶ。

## Step 2　入出力をたどる

2.1　モデルの未設定ノードに第1章のモデルを指定する。

2.2　Playgroundで「注文R101の延長について相談します」と送り、入力から出力までの接続を指でたどる。

![受付版の三つのノード。左の Output から中央の Prompt、中央の Message から右の Message へ線をたどる。](../../steps/hd-intake-wired.png)

図 23-2　受付版の三つのノード。左の Output から中央の Prompt、中央の Message から右の Message へ線をたどる。

## Step 3　保存したフローを開き直す

3.1　My Custom Flowsに戻り、保存したフローを再度開く。

3.2　Import/Export が使える場合は演習用フローの書き出し内容を確認し、別名で読み込んだコピーを同じ入力で試す。

3.3　持ち運ぶ練習は My Custom Flows で自分の下書きを選び、Import/Export からエクスポートする。

3.4　別環境に取り込む前に必要なモデル・接続・対象Agent名を控え、インポートしたコピーで再指定する。

3.5　Agent Spec は外部仕様に対応する別の入口。

![My Custom Flows の受付版。Published、Clone、Edit の位置を確認する。](../../steps/hd-flow-intake.png)

図 23-3　My Custom Flows の受付版。Published、Clone、Edit の位置を確認する。

## 確認すること

各ノードが受け取る値と返す値を1行ずつ説明できる。適当なテンプレートがなければ第24章の最小構成で代替する。

## 自力演習

文書がつながっていないフローが規約を引用したら、その引用を採用してよいか。

## 解答例

引用元を確認できないため採用しない。第25章で根拠を取得する経路を追加する。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/template-gallery.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../../05-semantics/ch22/README.md)　｜　[次の章](../ch24/README.md)
