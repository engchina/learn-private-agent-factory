# 第24章　注文番号を確認する受付フローを作る

第6部　フロー開発

欠けている番号をモデルが補ってしまうと別注文への回答になります。この段階では番号と希望日を取り出すことに集中します。

**始める前に**　第1章で登録した生成モデルとAgent Builderを使用する。この章では受付用の AobaDeskIntake を作る。第25章で台帳を照合する AobaDesk を別名で作る。

**実機確認の範囲**　3ノードを実機で結び、注文番号のない質問に聞き返すことを確認した。フロー名は AobaDeskIntake。

## Step 1　三つの部品を二本の線で結ぶ

1.1　Agent Builder の空のキャンバスで Components から Chat input、Agent、Chat output を左右に並べる。

1.2　Agent の Select LLM to use で OsakaGPTOSS120B (oci) を選ぶ。

1.3　Chat input の Output を Agent の Prompt 左側の青い端子へドラッグする。

1.4　次に Agent の Message 出力を Chat output の Message 入力へドラッグする。

1.5　二本の線がつながったことを確認する。

![受付版の三つのノード。左の Output から中央の Prompt、中央の Message から右の Message へ線をたどる。](../../steps/hd-intake-wired.png)

図 24-1（1）　受付版の三つのノード。左の Output から中央の Prompt、中央の Message から右の Message へ線をたどる。

![左の Chat input の Output から中央の Agent の Prompt に向かう線。終点には Receiving input と表示される。](../../steps/hd-intake-wired-input.png)

図 24-1（2）　左の Chat input の Output から中央の Agent の Prompt に向かう線。終点には Receiving input と表示される。

![中央の Agent の Message から右の Chat output の Message に向かう線。下段の Agent 出力は使わない。](../../steps/hd-intake-wired-output.png)

図 24-1（3）　中央の Agent の Message から右の Chat output の Message に向かう線。下段の Agent 出力は使わない。

## Step 2　Agentに受付条件を記入する

2.1　Agent の Custom instructions に「注文番号がなければ番号を尋ねる。希望日がなければ年月日を尋ねる。延長可否はまだ決めない。」と入力する。

2.2　フロー名横の Edit から名前を AobaDeskIntake とし、Save changes を押す。

![受付版の三つのノード。左の Output から中央の Prompt、中央の Message から右の Message へ線をたどる。](../../steps/hd-intake-wired.png)

図 24-2　受付版の三つのノード。左の Output から中央の Prompt、中央の Message から右の Message へ線をたどる。

## Step 3　入力と実機回答を照合する

3.1　Playground を開き、「展示会が延びました。明日まで借りられますか。」を入力して Send Message を押す。

3.2　Orphan node detected in graph と表示されたら Builder に戻り、Step 1 の二本の線と端子を照合して再実行する。

3.3　実機では注文番号と希望日を尋ねる回答が返った。

3.4　続いてQ01とR999を試し、受付段階で可否まで答えていないか確かめる。

![受付用 Playground で、注文番号と希望日を含まない質問を入力する。](../../steps/hd-intake-input.png)

図 24-3（1）　受付用 Playground で、注文番号と希望日を含まない質問を入力する。

![同じ実行で注文番号と延長希望日を尋ねた。回答中の日付は入力例。](../../steps/hd-intake-response.png)

図 24-3（2）　同じ実行で注文番号と延長希望日を尋ねた。回答中の日付は入力例。

![実行結果の拡大。受付担当が聞き返した二つの項目。](../../steps/hd-intake-response-detail.png)

図 24-3（3）　実行結果の拡大。受付担当が聞き返した二つの項目。

## 確認すること

空欄の注文番号を作り出さず、Q01ではR101と2026-12-12を保持する。保存後に同じ3入力で再現する。

## 自力演習

「明日」とだけ言われたとき、日付を固定する方法は何か。

## 解答例

演習の基準日を2026年12月11日と明記するか、利用者に希望返却日を確認する。

[Oracle 26.10 公式ガイド](https://docs.oracle.com/en/database/oracle/agent-factory/26.10/paias/agent-builder-components.html)　｜　[全章の目次](../../../README.md)　｜　[前の章](../ch23/README.md)　｜　[次の章](../ch25/README.md)
