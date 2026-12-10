#import "/lib/utils.typ": *
#import "/lib/boxes.typ": *

#let document-config = (
  title: "統計検定2級 2021年6月 問16（原点を通る回帰）",
  description: "定数項のない単回帰モデルについて、最小二乗推定量と残差の性質を問う統計検定2級の過去問を解説したページ。",
  author: "Claude",
  keywords: ("統計検定", "過去問", "回帰分析"),
)

#show: previewer(document-config)

統計検定2級 2021年6月 問16 は、*定数項のない*単回帰モデル（原点を通る回帰）を扱う問題である。
〔1〕で最小二乗推定量を求め、〔2〕で残差の性質を判定する。
答えは〔1〕が①、〔2〕が②（IIのみ正しい）。

ポイントは、定数項のあるふつうの単回帰で成り立つ性質のうち、どれが原点を通る回帰でも残るかを見分けることである。
ふつうの単回帰については#link("../../least-squares-method/")[線形単回帰と最小二乗法]を参照のこと。

= 問題の設定

#definition(title: "原点を通る回帰モデル")[
  $ y_i = beta x_i + u_i quad (i = 1, dots, n) $
  $beta$はパラメータ、$u_i$は誤差項である。定数項（切片）を含まない。
]

- 〔1〕$beta$の最小二乗推定量$hat(beta)$の式を選ぶ。
- 〔2〕予測値を$hat(y)_i = hat(beta) x_i$、残差を$hat(u)_i = y_i - hat(y)_i$とする。次の記述のうち、常に成り立つものを選ぶ。
  - I：$sum_(i = 1)^n hat(u)_i = 0$
  - II：$sum_(i = 1)^n hat(u)_i x_i = 0$
  - III：$1/n sum_(i = 1)^n hat(y)_i = overline(y)$
  - IV：$overline(y) = hat(beta) overline(x)$

= 〔1〕最小二乗推定量

残差平方和
$ S(beta) = sum_(i = 1)^n (y_i - beta x_i)^2 $
を最小にする$beta$を求める。$beta$で微分して$0$とおくと
$ S'(beta) = -2 sum_(i = 1)^n x_i (y_i - beta x_i) = 0 $
より
$ hat(beta) = frac(sum_(i = 1)^n x_i y_i, sum_(i = 1)^n x_i^2) $
を得る。
$S''(beta) = 2 sum x_i^2 > 0$なので、これは最小値を与える。答えは①。

#caution(title: "選択肢の見分け方")[
  - 分母に誤差$u_i$が入った式は使えない。$u_i$は観測できないからである。
  - 分母が$sum y_i^2$の式は、逆に$x$を$y$で説明する回帰（$x_i = gamma y_i + v_i$）の推定量になる。
  - 分母が$sum x_i$や$sum y_i$の式は、次元が合わない。$x$の単位を変えると$hat(beta)$の変わり方がおかしくなる。
]

= 〔2〕残差の性質

== IIは常に成り立つ

〔1〕で$0$とおいた式を、残差$hat(u)_i = y_i - hat(beta) x_i$で書き直すと
$ sum_(i = 1)^n x_i hat(u)_i = 0 $
となる。これはIIそのものである。最小二乗法の条件（正規方程式）なので、データによらず常に成り立つ。

== I・III・IVは成り立つとは限らない

IIIとIVは、どちらもIと同じ内容である。
- III：$sum hat(y)_i = sum y_i - sum hat(u)_i$なので、$1/n sum hat(y)_i = overline(y)$は$sum hat(u)_i = 0$と同値。
- IV：$hat(beta) overline(x) = 1/n sum hat(beta) x_i = 1/n sum hat(y)_i$なので、IVはIIIと同値。

したがって、Iが成り立たない例を1つ見つければ、I・III・IVがまとめて否定できる。

#example(title: "反例")[
  $n = 2$、$(x_1, y_1) = (1, 1)$、$(x_2, y_2) = (2, 1)$とする。
  $ hat(beta) = frac(1 dot 1 + 2 dot 1, 1^2 + 2^2) = 3/5 $
  残差は$hat(u)_1 = 1 - 3/5 = 2/5$、$hat(u)_2 = 1 - 6/5 = -1/5$である。
  - I：$sum hat(u)_i = 1/5 != 0$なので成り立たない。
  - II：$sum x_i hat(u)_i = 2/5 - 2/5 = 0$で成り立つ。
  - III・IV：$hat(beta) overline(x) = 3/5 dot 3/2 = 9/10$だが$overline(y) = 1$なので成り立たない。
]

以上から、常に成り立つのはIIだけで、答えは②。

= 定数項があるときとの違い

定数項のあるモデル$y_i = beta_0 + beta_1 x_i + u_i$では、残差平方和を$beta_0$と$beta_1$の両方で微分する。
$beta_0$で微分した式が$sum hat(u)_i = 0$、$beta_1$で微分した式が$sum x_i hat(u)_i = 0$になる。
原点を通る回帰には$beta_0$がないので、前者の式が出てこない。

#figure(
  table(
    columns: 3,
    align: center,
    table.header([], [定数項あり], [原点を通る回帰]),
    [$sum x_i hat(u)_i = 0$], [成り立つ], [成り立つ],
    [$sum hat(u)_i = 0$], [成り立つ], [成り立つとは限らない],
    [$(overline(x), overline(y))$を通る], [成り立つ], [成り立つとは限らない],
  ),
  caption: [残差の性質の比較],
)

#memo[
  正規方程式は「推定したパラメータ1つにつき1本」できる。
  定数項を推定したときだけ「残差の和が$0$」の式が手に入り、回帰直線が$(overline(x), overline(y))$を通る。
  ベクトルで見ると、残差$hat(bold(u))$は説明変数のベクトル$bold(x)$と直交する。
  定数項があるときは、さらに$(1, dots, 1)$とも直交する。
]
