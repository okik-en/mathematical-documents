#import "/lib/utils.typ": *
#import "/lib/boxes.typ": *

#let NB = math.class("normal", math.italic("NB"))
#let Ga = math.class("normal", math.italic("Ga"))
#let Ex = math.class("normal", math.italic("Ex"))

#let document-config = (
  title: "Z変換と二項・負の二項",
  description: "Z変換とPGF型の対応、一般化二項係数を親とする二項係数と重複組合せ、二項分布・負の二項分布とその関係、M/M/1の定常分布までを1本の流れでまとめたページ。",
  author: "Claude",
  keywords: ("統計検定", "準1級", "Z変換", "確率母関数", "二項分布", "負の二項分布", "待ち行列"),
)

#show: previewer(document-config)

数列を1つの関数にまとめる道具（Z変換・確率母関数）を用意し、その道具で*二項係数と重複組合せ*、*二項分布と負の二項分布*、*待ち行列M/M/1*を順に扱う。
3つの話はどれも「一般化二項係数$binom(alpha, k)$の$alpha$を正にするか負にするか」と「等比級数・望遠鏡和」で説明できる。

個々の分布の定義は#link("../probability-distributions/")[確率分布のまとめ]、ポアソン分布と指数分布の導き方は#link("../poisson-exponential/")[ポアソン分布と指数分布]、M/M/1の基本は#link("../../m-m-1/")[M/M/1モデル]にもある。

= 道具箱：Z変換とPGF型

== 2つの書き方

#definition(title: "Z変換とPGF型")[
  数列$a_0, a_1, a_2, dots$に対して
  $ A(z) = sum_(k >= 0) a_k z^(-k), quad G(s) = sum_(k >= 0) a_k s^k $
  をそれぞれ*Z変換*、*PGF型*（確率母関数の形）とよぶ。$s = z^(-1)$とおけば同じものである。
]

工学ではZ変換$A(z)$、確率・統計ではPGF型$G(s)$を使うことが多い。
$z$は「大きい側（円の外）」、$s$は「小さい側（円の内）」で収束する。

== 対応表

#table(
  columns: 3,
  [*数列の操作*], [*Z変換$A(z)$*], [*PGF型$G(s)$*],
  [右シフト$a_(k - 1)$], [$z^(-1) A(z)$], [$s G(s)$],
  [左シフト$a_(k + 1)$], [$z (A(z) - a_0)$], [$frac(G(s) - a_0, s)$],
  [差分$a_k - a_(k - 1)$], [$(1 - z^(-1)) A(z)$], [$(1 - s) G(s)$],
  [部分和$sum_(j <= k) a_j$], [$frac(A(z), 1 - z^(-1))$], [$frac(G(s), 1 - s)$],
  [$k$倍$k a_k$], [$-z A'(z)$], [$s G'(s)$],
  [上昇階乗倍$k^(overline(j)) a_k$], [$(-z)^j A^((j))(z)$], [—],
  [下降階乗倍$k^(underline(j)) a_k$], [—], [$s^j G^((j))(s)$],
  [畳み込み$sum_j a_j b_(k - j)$], [$A(z) B(z)$], [$G_a (s) G_b (s)$],
  [等比数列$r^k$], [$frac(z, z - r)$], [$frac(1, 1 - r s)$],
  [値の取り出し], [$A(1) = sum a_k$、$-A'(1) = sum k a_k$、$A(infinity) = a_0$], [$G(1) = sum a_k$、$G'(1) = sum k a_k$、$G(0) = a_0$],
)

ここで$k^(underline(j)) = k (k - 1) dots.c (k - j + 1)$（下降階乗）、$k^(overline(j)) = k (k + 1) dots.c (k + j - 1)$（上昇階乗）。

#theorem(title: "階乗倍の公式")[
  $ (-z)^j frac(d^j, d z^j) sum_k a_k z^(-k) = sum_k k^(overline(j)) a_k z^(-k), quad s^j frac(d^j, d s^j) sum_k a_k s^k = sum_k k^(underline(j)) a_k s^k. $
]

*理由*：$z^(-k)$を1回微分すると$-k z^(-k - 1)$、さらに微分すると$(-k)(-k - 1) z^(-k - 2)$と、指数が*下がる*たびに$k, k + 1, dots$が掛かる。$(-z)^j$を掛けると符号と$z$の次数がもとに戻り、上昇階乗が残る。
$s^k$のほうは微分のたびに$k, k - 1, dots$が掛かるので下降階乗になる。
1回だけなら$-z frac(d, d z) = s frac(d, d s)$で、どちらも「$k$倍」である。

#memo[
  Z変換で出るのは*上昇*階乗、PGF型で出るのは*下降*階乗。この違いが、あとで負の二項分布（上昇階乗）と二項分布（下降階乗）の階乗モーメントにそのまま出てくる。
]

== 確率母関数として使う

非負整数値の確率変数$X$で$a_k = P(X = k)$とおいた$G(s) = E[s^X]$が確率母関数（PGF）である。

#theorem(title: "PGFの性質")[
  + $G(1) = 1$、$G(0) = P(X = 0)$。
  + PGFが一致すれば分布も一致する（係数比較）。
  + $X, Y$が独立なら$G_(X + Y)(s) = G_X (s) G_Y (s)$。
  + 階乗モーメント：$E[X^(underline(r))] = G^((r))(1)$。特に
    $ E[X] = G'(1), quad V[X] = G''(1) + G'(1) - G'(1)^2. $
]

#caution[
  $G'(1)$は「$s$を下から$1$に近づけた極限」の意味で、無限大になることもある。
  たとえば$p_k = frac(1, k (k + 1))$（$k >= 1$）は確率の合計が$1$だが$E[X] = sum frac(1, k + 1) = infinity$。
  積率母関数とは$M(t) = G(e^t)$の関係にある。
]

= 級数：親は一般化二項係数

== 準備：等比級数と望遠鏡和

$|r| < 1$で$sum_(k >= 0) r^k = frac(1, 1 - r)$。両辺を$r$で微分して$r$を掛けると
$ sum_k k r^k = frac(r, (1 - r)^2), quad sum_k k^2 r^k = frac(r (1 + r), (1 - r)^3). $
$sum k r^k$型の和は、$(1 - r)$を掛けて差分をとり、隣どうしを打ち消す（*望遠鏡和*）方法でも出せる。

== 一般化二項係数

#definition(title: "一般化二項係数")[
  任意の実数$alpha$と非負整数$k$に対して
  $ binom(alpha, k) = frac(alpha (alpha - 1) dots.c (alpha - k + 1), k!) = frac(alpha^(underline(k)), k!). $
]

分子は$alpha$から$1$ずつ減らした$k$個の積なので、$alpha$は整数でなくてもよい。

#table(
  columns: 4,
  [*$k$*], [*$alpha = 4$*], [*$alpha = -3$*], [*$alpha = 1/2$*],
  [$0$], [$1$], [$1$], [$1$],
  [$1$], [$4$], [$-3$], [$1/2$],
  [$2$], [$6$], [$6$], [$-1/8$],
  [$3$], [$4$], [$-10$], [$1/16$],
  [$4$], [$1$], [$15$], [$-5/128$],
  [$5$], [$0$], [$-21$], [$7/256$],
  [*特徴*], [途中から$0$（有限）], [符号が交互、$0$にならない], [分数（中間地帯）],
)

#theorem(title: "ニュートンの一般化二項定理")[
  $|x| < 1$のとき、次が成り立つ。
  $ (1 + x)^alpha = sum_(k >= 0) binom(alpha, k) x^k. $
]

*理由*：右辺を$g(x)$とおくと、パスカル則$binom(alpha, k) = binom(alpha - 1, k - 1) + binom(alpha - 1, k)$と吸収則$k binom(alpha, k) = alpha binom(alpha - 1, k - 1)$から$(1 + x) g'(x) = alpha g(x)$、$g(0) = 1$が出る。この微分方程式の解は$(1 + x)^alpha$だけである。

#theorem(title: "符号反転")[
  $ binom(-alpha, k) = (-1)^k binom(alpha + k - 1, k). $
]

*理由*：分子$(-alpha)(-alpha - 1) dots.c (-alpha - k + 1)$から$-1$を$k$個くくり出すと$alpha (alpha + 1) dots.c (alpha + k - 1)$になる。

== 3つの子供

一般化二項係数の$alpha$を動かすと、組合せの2つの数え方が出てくる。

#table(
  columns: 3,
  [], [*$alpha = n$（正の整数）*], [*$alpha = -n$（負の整数）*],
  [係数], [$C(n, k) = binom(n, k)$], [$H(n, k) = binom(n + k - 1, k)$],
  [親との関係], [$binom(alpha, k)$そのもの], [$(-1)^k binom(-n, k)$],
  [分子], [下降階乗$n^(underline(k))$], [上昇階乗$n^(overline(k))$],
  [数え方], [$n$個から*重複なし*で$k$個選ぶ], [$n$種類から*重複あり*で$k$個選ぶ],
  [級数], [$(1 + x)^n$、*有限和*], [$(1 - x)^(-n)$、*無限級数*],
  [分布], [二項分布], [負の二項分布],
)

#theorem(title: "負の二項定理")[
  $|x| < 1$のとき、次が成り立つ。
  $ frac(1, (1 - x)^n) = sum_(k >= 0) H(n, k) x^k = sum_(k >= 0) binom(n + k - 1, k) x^k. $
]

*理由（数え上げ）*：$frac(1, 1 - x) = 1 + x + x^2 + dots.c$を$n$個掛けると、$x^k$の係数は「$n$個の因子から指数の合計が$k$になるように選ぶ方法の数」、つまり$a_1 + dots.c + a_n = k$の非負整数解の数である。これは玉$k$個と仕切り$n - 1$本の並べ方なので$binom(n + k - 1, k)$。

#memo(title: "負の行のパスカルの三角形")[
  パスカル則を「自分 = 真下 − 左」と読みかえると、三角形を上（$alpha < 0$）へ延ばせる。
  $alpha = -3$の行は$1, -3, 6, -10, 15, -21, 28, dots$で、符号を外すと$H(3, k) = 1, 3, 6, 10, 15, dots$（三角数）。
]

#caution[
  二項係数の対称性$binom(n, k) = binom(n, n - k)$は$n >= 0$のときだけ。負の$alpha$では成り立たない。
]

*中間地帯*：$alpha$が整数でないときも定理は使える。
たとえば$frac(1, sqrt(1 - 4 x)) = sum_k binom(2 k, k) x^k$。
実数$r > 0$では$H(r, k) = frac(Gamma(r + k), Gamma(r) k!)$と書ける。形状パラメータが整数でない負の二項分布の係数は、この形になる。

= 分布：二項と負の二項

== 二項分布

#theorem(title: "二項分布")[
  成功確率$p$（$q = 1 - p$）の独立な試行を$n$回行ったときの成功回数$S_n$は
  $ P(S_n = k) = binom(n, k) p^k q^(n - k), quad G(s) = (q + p s)^n, $
  $ E = n p, quad V = n p q, quad E[S_n^(underline(r))] = n^(underline(r)) p^r. $
]

1回分のPGFは$q + p s$で、$n$回の独立な和なので$n$乗になる。
$r$回微分すると指数が1つずつ前に出て$G^((r))(1) = n^(underline(r)) p^r$（下降階乗）。

== 幾何分布と無記憶性

#theorem(title: "幾何分布（失敗回数）")[
  初めて成功するまでの失敗回数$Y$は
  $ P(Y = k) = p q^k, quad G(s) = frac(p, 1 - q s), quad E = q/p, quad V = q/p^2, quad P(Y >= k) = q^k. $
]

$P(Y >= s + t | Y >= s) = P(Y >= t)$（*無記憶性*）が成り立ち、逆に無記憶な非負整数値の分布は幾何分布に限る。

== 負の二項分布

#theorem(title: "負の二項分布（失敗回数）")[
  $m$回目の成功までの失敗回数$Y$は
  $ P(Y = k) = H(m, k) p^m q^k = binom(m + k - 1, k) p^m q^k, quad G(s) = (frac(p, 1 - q s))^m, $
  $ E = frac(m q, p), quad V = frac(m q, p^2), quad G^((r))(1) = m^(overline(r)) (q/p)^r. $
]

*数え方*：最後の1回は必ず成功で固定され、その前の$m + k - 1$回に失敗$k$個を並べる。だから係数は$binom(m + k - 1, k)$で、$binom(m + k, k)$ではない。
PGFは幾何分布のPGFの$m$乗なので、$Y$は独立な幾何分布$m$個の和（各成功の前の失敗回数の和）である。

#table(
  columns: 3,
  [], [*二項$Bin(n, p)$*], [*負の二項$NB(m, p)$*],
  [決めておくもの], [試行回数$n$], [成功回数$m$],
  [数えるもの], [成功回数], [失敗回数$Y$（または試行回数$X = Y + m$）],
  [とる値], [$0, 1, dots, n$（有限）], [$0, 1, 2, dots$（上限なし）],
  [確率], [$binom(n, k) p^k q^(n - k)$], [$H(m, k) p^m q^k$],
  [合計1の理由], [二項定理$(q + p)^n$], [負の二項定理$p^m (1 - q)^(-m)$],
  [分解], [ベルヌーイ$n$個の和], [幾何$m$個の和],
  [階乗モーメント], [下降階乗$n^(underline(r)) p^r$], [上昇階乗$m^(overline(r)) (q/p)^r$],
  [$E$ / $V$], [$n p$ / $n p q$], [$m q "/" p$ / $m q "/" p^2$],
)

#memo(title: "形式的な対応")[
  $(frac(p, 1 - q s))^m = (1/p - q/p s)^(-m)$は、二項のPGF$(q' + p' s)^n$で$n = -m$、$p' = -q/p$、$q' = 1/p$とおいた形。
  二項の公式$n p'$、$n p' q'$に代入すると、そのまま$frac(m q, p)$、$frac(m q, p^2)$になる。
  「$alpha = n$を$alpha = -m$に替えると$C$が$H$になる」が、分布の言葉でも起きている。
]

== 2つの流儀：失敗回数と試行回数

#table(
  columns: 3,
  [], [*失敗回数$Y$*], [*試行回数$X = Y + m$*],
  [値], [$0, 1, 2, dots$], [$m, m + 1, dots$],
  [確率関数], [$H(m, k) p^m q^k$], [$binom(n - 1, m - 1) p^m q^(n - m)$],
  [PGF], [$(frac(p, 1 - q s))^m$], [$(frac(p s, 1 - q s))^m$],
  [期待値 / 分散], [$m q "/" p$ / $m q "/" p^2$], [$m "/" p$ / $m q "/" p^2$],
)

#caution[
  期待値は$m$だけずれるが、分散は同じ。問題文が「何回目で$m$回目の成功か」なら試行回数版、「$m$回成功するまでに何回失敗するか」なら失敗回数版。
  `scipy.stats`では`geom`が試行回数版、`nbinom`が失敗回数版。
]

#example(title: "サイコロ")[
  1の目（$p = 1/6$）が3回出るまでに、1以外の目がちょうど2回出る確率は
  $ H(3, 2) (1/6)^3 (5/6)^2 = 6 dot frac(25, 7776) = frac(25, 1296) approx 0.0193. $
  失敗回数の期待値は$frac(m q, p) = 15$、分散は$frac(m q, p^2) = 90$。試行回数の期待値は$m/p = 18$。
]

== 再生性

独立なとき、$Bin(n_1, p) + Bin(n_2, p) = Bin(n_1 + n_2, p)$、$NB(m_1, p) + NB(m_2, p) = NB(m_1 + m_2, p)$。
PGFの積が同じ形にまとまるからで、$p$が異なると成り立たない。

== 双対性

#theorem(title: "二項と負の二項の双対性")[
  同じ試行列で$S_n$を$n$回中の成功回数、$T_m$を$m$回目の成功が起きた試行回数とすると
  $ {S_n >= m} = {T_m <= n}, quad P(T_m > n) = P(S_n <= m - 1). $
]

「$n$回目までに$m$回以上成功」と「$m$回目の成功が$n$回目以前」は同じ出来事である。
負の二項の累積確率は、二項の累積確率に書きかえると計算しやすい。

#example(title: "双対性の数値例")[
  $p = 0.4$、$m = 3$、$n = 5$。二項の側は
  $binom(5, 3) (0.4)^3 (0.6)^2 + binom(5, 4) (0.4)^4 (0.6) + (0.4)^5 = 0.2304 + 0.0768 + 0.01024$、
  負の二項の側は$0.064 + 0.1152 + 0.13824$で、どちらも$0.31744$。
]

== ポアソン極限

#theorem(title: "両側からのポアソン極限")[
  + $p = lambda / n$で$n -> infinity$とすると$Bin(n, p) -> Po(lambda)$。
  + 平均$frac(m q, p) = lambda$を保って（$p = frac(m, m + lambda)$）$m -> infinity$とすると$NB(m, p) -> Po(lambda)$。
]

*理由*：ポアソンのPGFは$e^(lambda (s - 1))$。
(1) $(q + p s)^n = (1 + frac(lambda (s - 1), n))^n -> e^(lambda (s - 1))$。
(2) $frac(p, 1 - q s) = (1 + frac(lambda (1 - s), m))^(-1)$なので、$m$乗して$-> e^(-lambda (1 - s))$。

分散は二項が$lambda (1 - lambda / n) < lambda$で下から、負の二項が$lambda (1 + lambda / m) > lambda$で上から$lambda$に近づく。

#table(
  columns: 4,
  [], [*二項*], [*ポアソン*], [*負の二項*],
  [$V "/" E$], [$q < 1$], [$1$], [$1/p > 1$],
  [極限の向き], [$n -> infinity$で下から], [中心], [$m -> infinity$で上から],
)

== ガンマ・ポアソン混合

#theorem(title: "混合の表現")[
  $Lambda tilde Ga(alpha, beta)$、$Y | Lambda tilde Po(Lambda)$なら
  $ Y tilde NB(alpha, frac(beta, 1 + beta)), quad E[Y] = alpha / beta, quad V[Y] = alpha / beta + alpha / beta^2. $
]

*理由*：$E[s^Y | Lambda] = e^(Lambda (s - 1))$の期待値をとると、ガンマ分布の積率母関数$(frac(beta, beta - t))^alpha$に$t = s - 1$を入れた形
$ G_Y (s) = (frac(beta, 1 + beta - s))^alpha = (frac(beta "/" (1 + beta), 1 - s "/" (1 + beta)))^alpha $
になり、$p = frac(beta, 1 + beta)$の負の二項のPGFである。

分散が平均より$V[Lambda]$だけ大きい（*過分散*）ので、個体ごとに発生率が違うカウントデータに負の二項分布が当てはまる。
平均$mu$で書くと$V = mu + mu^2 / r$となり、$r -> infinity$でポアソン、$r = 1$で幾何。

== 裾の和の公式

非負整数値の$Y$について
$ E[Y] = sum_(k >= 1) P(Y >= k), quad sum_(k >= 0) P(Y > k) s^k = frac(1 - G(s), 1 - s). $
後者は$t_k = P(Y > k)$の差分が$-P(Y = k)$になることを使った望遠鏡和で出る。
幾何分布なら$E[Y] = sum_(k >= 1) q^k = q/p$と等比級数だけで済む。

= 連続時間へ：M/M/1

== 幾何から指数へ

幅$Delta t$の各刻みについて、確率$lambda Delta t$で起きる試行を考える。$Delta t -> 0$とすると、最初の発生までの時間$T$は
$ P(T > t) = (1 - lambda Delta t)^(t "/" Delta t) -> e^(-lambda t) $
で指数分布$Ex(lambda)$になる。

#table(
  columns: 3,
  [*離散（ベルヌーイ試行の列）*], [*連続（ポアソン過程）*], [*共通する性質*],
  [二項（$n$回中の成功回数）], [ポアソン（時間$t$の発生回数）], [再生性],
  [幾何（初成功までの待ち）], [指数（最初の発生までの待ち）], [無記憶性],
  [負の二項（$m$回目の待ち）], [ガンマ（$m$回目の待ち）], [待ち時間$m$個の和],
  [推移行列$P$（行和1）、$pi P = pi$], [生成行列$Q$（行和0）、$pi Q = 0$], [定常分布],
)

== 設定と生成行列

到着は率$lambda$のポアソン過程、サービス時間は$Ex(mu)$（平均$T_s = 1 / mu$）、窓口1つ。系内人数$N(t)$は、指数分布の無記憶性によってマルコフ連鎖になり、$plus.minus 1$ずつしか動かない（出生死滅過程）。

#definition(title: "生成行列")[
  短い時間$Delta t$の推移確率行列を$P(Delta t) = I + Q Delta t + o(Delta t)$と書いたときの$Q$。M/M/1では
  $ Q = mat(
    -lambda, lambda, 0, dots.c;
    mu, -(lambda + mu), lambda, dots.c;
    0, mu, -(lambda + mu), dots.c;
    dots.v, , dots.down, dots.down
  ). $
]

非対角成分は推移率、対角成分は出ていく率の合計のマイナス。$P(Delta t)$と$I$の行和がどちらも$1$なので、*$Q$の各行の和は$0$*。
確率の行ベクトル$p(t)$は前進方程式$frac(d, d t) p(t) = p(t) Q$に従い、定常分布は$p'(t) = 0$とおいた$pi Q = 0$を満たす。

== 定常分布：望遠鏡和で解く

#theorem(title: "M/M/1の定常分布")[
  $rho = lambda / mu < 1$のとき、$pi Q = 0$、$sum pi_n = 1$の解は
  $ pi_n = (1 - rho) rho^n quad (n >= 0) $
  で、成功確率$1 - rho$の幾何分布（失敗回数）。$rho >= 1$なら定常分布は存在しない。
]

+ *成分で書く*：$Q$の第$0$列と第$n$列との内積から
  $ -lambda pi_0 + mu pi_1 = 0, quad lambda pi_(n - 1) - (lambda + mu) pi_n + mu pi_(n + 1) = 0 quad (n >= 1). $
+ *列を足す（望遠鏡和）*：$b_j = mu pi_(j + 1) - lambda pi_j$とおくと、第$0$式は$b_0 = 0$、第$j$式は$b_j - b_(j - 1) = 0$。$j = 0, dots, n$を全部足すと間が打ち消し合って
  $ 0 = b_n = mu pi_(n + 1) - lambda pi_n. $
  これは状態$n$と$n + 1$の境目を右へ越える流れ$lambda pi_n$と左へ越える流れ$mu pi_(n + 1)$がつり合う、という意味である。
+ *等比数列*：$pi_(n + 1) = rho pi_n$をくり返して$pi_n = rho^n pi_0$。
+ *正規化*：$sum pi_n = frac(pi_0, 1 - rho) = 1$より$pi_0 = 1 - rho$。等比級数が収束するのは$rho < 1$のときだけ。

$pi_0 = 1 - rho$は窓口が空いている時間の割合なので、$rho$は窓口の利用率である。

== 性能指標とリトルの公式

#theorem(title: "性能指標")[
  $rho = lambda T_s < 1$のとき
  $ L = frac(rho, 1 - rho), quad L_q = frac(rho^2, 1 - rho), quad W = frac(T_s, 1 - rho) = frac(1, mu - lambda), quad W_q = frac(rho, 1 - rho) T_s, quad P(N >= k) = rho^k. $
  （$L$：平均系内人数、$L_q$：平均待ち人数、$W$：平均滞在時間、$W_q$：平均待ち時間）
]

$L$と$P(N >= k)$は幾何分布の$E = q/p$、$P(Y >= k) = q^k$に$q = rho$を入れたもの。$W$は*リトルの公式*$L = lambda W$から、$W_q$は$W - T_s$から出る。

#memo[
  $rho$が$1$に近づくと$frac(1, 1 - rho)$が急に大きくなる：$W = 2 T_s$（$rho = 0.5$）、$5 T_s$（$0.8$）、$10 T_s$（$0.9$）。
  発展として、先着順で到着した客の滞在時間は$Ex(mu - lambda)$に従う（幾何分布個の指数分布の和は指数分布に戻る）。
]

= 計算で迷ったら

+ *流儀を確認する*：幾何・負の二項が失敗回数か試行回数か。期待値は$m$だけずれ、分散は同じ。
+ *PGFを書く*：$E = G'(1)$、$V = G''(1) + G'(1) - G'(1)^2$。
+ *$sum k r^k$型の和*：$(1 - r)$を掛けて差分（望遠鏡和）をとるか、等比級数を微分する。
+ *独立な和*：PGFの積。同じ$p$なら再生性。
+ *負の二項の累積確率*：双対性で二項に書きかえる。
+ *期待値*：裾の確率が簡単なら$E[Y] = sum P(Y >= k)$。
+ *モデル選び*：標本分散が標本平均よりずっと大きければ負の二項を疑う。モーメント法では$hat(p) = mu / sigma^2$、$hat(m) = frac(mu^2, sigma^2 - mu)$。
+ *M/M/1*：まず$rho = lambda T_s$、あとはリトルの公式で行き来する。

#example(title: "確認用の小問")[
  + $sum_(k >= 1) k^2 (1/2)^k$は？ → $6$
  + $1 / (1 - x)^3$の$x^5$の係数は？ → $H(3, 5) = binom(7, 5) = 21$（3種類から重複ありで5個選ぶ方法の数）
  + 成功確率$0.4$、3回目の成功までの試行回数$X$の$P(X = 5)$、$E X$、$V X$は？ → $0.13824$、$7.5$、$11.25$
  + PGFが$(2 / (3 - s))^4$の分布と$E$、$V$、$P(Y = 0)$は？ → $NB(4, 2/3)$、$2$、$3$、$16/81$
  + M/M/1で平均到着間隔4分、平均サービス時間3分。$rho$、$W_q$、$W$、$L$は？ → $0.75$、9分、12分、3人
]
