# 第24章　注文番号を確認する受付フローを作る

第6部　フロー開発

欠けている番号をモデルが補ってしまうと別注文への回答になります。この段階では番号と希望日を取り出すことに集中します。

**始める前に**　Agent Builder と生成モデル。受付だけを担当する AobaDesk フローを新規作成する。

**実機確認の範囲**　3ノードを実機で結び、注文番号のない質問に聞き返すことを確認した。フロー名は AobaDeskIntake。

## Step 1　三つの部品を二本の線で結ぶ

1.1　Agent Builder の空のキャンバスで Components から Chat input、Agent、Chat output を左右に並べる。

![① Chat Input と入力し、下の検索結果から部品を選ぶ。](../../steps/builder-search.png)

図 24-1（1）　① Chat Input と入力し、下の検索結果から部品を選ぶ。

1.2　Agent の Select LLM to use で OsakaGPTOSS120B (oci) を選ぶ。

1.3　Chat input の Output を Agent の Prompt 左側の青い端子へドラッグする。

![Chat input の Output から、Agent の Prompt 左の青い端子までドラッグする。](../../steps/wire-in.png)

図 24-1（2）　Chat input の Output から、Agent の Prompt 左の青い端子までドラッグする。

1.4　次に Agent の Message 出力を Chat output の Message 入力へドラッグする。

![Agent の Message から Chat output の Message に結ぶ。](../../steps/wire-out.png)

図 24-1（3）　Agent の Message から Chat output の Message に結ぶ。

1.5　二本の線がつながったことを確認する。

![左から Chat input、中央に Agent、右に Chat output。2本の線を指でたどる。](../../steps/flow-overview.png)

図 24-1（4）　左から Chat input、中央に Agent、右に Chat output。2本の線を指でたどる。

## Step 2　Agentに受付条件を記入する

2.1　Agent の Custom instructions に「注文番号がなければ番号を尋ねる。希望日がなければ年月日を尋ねる。延長可否はまだ決めない。」と入力する。

![Custom instructions に注文番号と希望日を尋ねる条件を入力する。](../../steps/builder-instruction.png)

図 24-2　Custom instructions に注文番号と希望日を尋ねる条件を入力する。

2.2　フロー名横の Edit から名前を AobaDeskIntake とし、Save changes を押す。

## Step 3　入力と実機回答を照合する

3.1　Playground を開き、「展示会が延びました。明日まで借りられますか。」を入力して Send Message を押す。

![注文番号を含まないQ03を入力する。](../../steps/desk-question.png)

図 24-3（1）　注文番号を含まないQ03を入力する。

3.2　Orphan node detected in graph と表示されたら Builder に戻り、Step 1 の二本の線と端子を照合して再実行する。

![線が足りないときの実機応答。二つの接続先を見直す。](../../steps/orphan-node.png)

図 24-3（2）　線が足りないときの実機応答。二つの接続先を見直す。

3.3　実機では注文番号と希望日を尋ねる回答が返った。

![Playground の実機回答。注文番号と希望日を尋ねている。](../../steps/desk-answer.png)

図 24-3（3）　Playground の実機回答。注文番号と希望日を尋ねている。

3.4　続いてQ01とR999を試し、受付段階で可否まで答えていないか確かめる。

## 確認すること

空欄の注文番号を作り出さず、Q01ではR101と2026-12-12を保持する。保存後に同じ3入力で再現する。

## 自力演習

「明日」とだけ言われたとき、日付を固定する方法は何か。

## 解答例

演習の基準日を2026年12月11日と明記するか、利用者に希望返却日を確認する。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/agent-builder-components.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../ch23/README.md)　｜　[次の章](../ch25/README.md)
