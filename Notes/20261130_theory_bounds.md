# Bounds on Pearson's r for ordinal variables: theory

*Consolidated 30 November 2026.* This is the single current statement of the project's theory. It replaces the theory content of the 2025 ChatGPT conversations, the 2025 consolidated analysis, `untitled text 28.txt`, the distribution-families note and Cees's r_min note. It also collects the theory parts of the Shojima note and of the two memos to Cees. The full list of sources, and where each now is, is in §7.

**How to read the citations.**

- **[Source code, §]** refers to one of our own notes; the codes are listed in §7.
- **(checks §n)** refers to `R/checks/20261130_theory_consolidated-checks.R`. Its saved output is `…_output.txt`, and it recomputes every number stated here that isn't checked elsewhere.
- **Other check scripts** are named in full.
- **Published works** are cited by Better BibTeX key, with pages only where a note records reading them. Works not yet read are marked so.
- **Contested points** are marked **⚠ C*n***, after the numbering in `20261130_multi_contested-points.md`. Both sides are given, and they are left open.

---

## 1. Setting

- **Variables.** Two ordinal variables: X with categories 1, …, K_X and Y with categories 1, …, K_Y. Each category has a score, usually 1, 2, 3, …, and the scores are non-decreasing in category order.
- **Marginals.** Counts n_X(i) and n_Y(j) with the same total N, or proportions p_X(i), p_Y(j) with cumulative distributions F_X and F_Y (and F(0) = 0).
- **Pearson's r** between the scored variables is

$$r=\frac{E[XY]-\mu_X\mu_Y}{\sigma_X\sigma_Y}.$$

**Only the cross-moment varies.** With both marginals fixed, μ_X, μ_Y, σ_X and σ_Y are fixed, so finding the extremes of r means finding the extremes of E[XY] over all joint tables with those marginals [MP; UT §3.3].

**Scores matter for r, not for Spearman.**

- r is unchanged by affine rescoring (a + b·score with b > 0), but it does change under other monotone rescoring.
- Spearman's ρ is r computed on midranks, so it is unchanged by any monotone rescoring.
- Both points are illustrated in §4.1 [CA, Examples A–C; checks §5].

## 2. The two extreme tables

### 2.1 Maximum: sort both variables the same way

**Proposition.** Given the marginals, r is largest for the **comonotone** table. Write out the N observations of each variable, sort both in the same order, and pair them position by position. Equivalently, pair the u-quantiles of X and Y for u in (0, 1) [MP; PO; OVC; OVPC].

**Proof idea.** The rearrangement inequality says Σ a_i b_π(i) is largest when the two sequences are ordered the same way [OVC; OVPC]. The chats cite Theorem 368 of Hardy, Littlewood & Pólya [@hard52-inequalities] (not yet read; cited via the chats).

**The table itself** is the Fréchet–Hoeffding upper bound M(u, v) = min(u, v). Cell (i, j) gets the overlap of the intervals [F_X(i−1), F_X(i)] and [F_Y(j−1), F_Y(j)]:

$$P_{\max}(i,j)=\max\{0,\ \min[F_X(i),F_Y(j)]-\max[F_X(i-1),F_Y(j-1)]\}\qquad\text{[OVC]}.$$

In 4,944 random pairs of marginals, this table gives exactly the r_max found by sorting (largest difference 1.7 × 10⁻¹⁴; checks §1).

### 2.2 Minimum: sort the variables in opposite orders

**Proposition.** r is smallest for the **countermonotone** table: sort one variable up and the other down. "Countermonotonic" is the standard term, not "anti-comonotonic" [PO]. Equivalently, pair the u-quantile of X with the (1 − u)-quantile of Y [MP; CA].

**The table** is the mass that W(u, v) = max(u + v − 1, 0) puts on each rectangle:

$$P_{\min}(i,j)=W(F_X(i),F_Y(j))-W(F_X(i-1),F_Y(j))-W(F_X(i),F_Y(j-1))+W(F_X(i-1),F_Y(j-1)).$$

In the same 4,944 pairs it gives exactly the r_min found by sorting (largest difference 1.7 × 10⁻¹⁴; checks §1).

**A formula in the chat is wrong.** The lower-table formula written in [OVC] violates the marginals in every pair checked (checks §1), so it shouldn't be reused.

### 2.3 The same result as a transportation problem (Shojima)

Shojima [@shoj25-maximal] poses the problem as a linear programme, Hitchcock's transportation problem [@shoj25-maximal, §2.1, pp. 510–511]:

- His **north-west corner rule** gives r_max and his **south-west corner rule** gives r_min [@shoj25-maximal, §3.1, pp. 512–513]. These are exactly our same-order and opposite-order sorts [SN].
- **Reproduced from his printed marginals:** .858 / −.845 for his Table 3 [@shoj25-maximal, pp. 513, 518] and .795 / −.767 for his Table 1 [@shoj25-maximal, pp. 508–509] (`R/checks/20261030_multi_memo-checks`, §3).
- **Further properties** he states [SN]:
  - the optimal table has at most R + C − 1 non-empty cells, forming a spanning tree;
  - empty categories are a "degenerate" case [@shoj25-maximal, §4.3, p. 517];
  - r_max = 1 only if the two items have the same number of categories and identical marginals;
  - r_min = −1 only if one marginal is the reverse of the other.

**Scores must be in category order.**

- Shojima fixes the scores at 1, …, R [@shoj25-maximal, p. 506].
- His optimality proof (Appendix 5, p. 526) shows complementary slackness but not dual feasibility, and never uses the order of the scores [SN; OM, footnote 3].
- Counterexample: with item-A scores 1, 3, 2 in his Table 3, the north-west corner table gives r = −.017, but the true maximum is .878 (`R/checks/20261030_multi_memo-checks`, §3).
- The corner rules are optimal for "Monge" cost matrices [SN, citing Hoffman (1963), which is not in the master bib and not yet read]. Our rearrangement proof shows where the ordering is needed [SN].

### 2.4 Signs of the bounds

For any two non-constant variables, r_min < 0 < r_max.

- **Proof sketch (finite-sample and quantile versions) [CA, Lemma §5]:** both bounds come from Chebyshev's sum inequality, and the average over all pairings is 0.
- **Check:** this held in 2,000 random pairs (checks §7).
- **Consequence:** the draft's footnote 1 treats r_min < 0 < r_max as a feature of the data, but it is true of any data [NM].

### 2.5 Spearman's ρ

Spearman's ρ has the same two extreme tables, computed on midranks [PO; OVPC; CA]. Its bounds don't change under monotone rescoring. In Example C (§4.1) they are ±0.920837215 whether Y is scored 0–4 or 0, 1, 1.5, 3, 10 [CA; checks §5].

### 2.6 ⚠ C1: can the lower bound always be reached with discrete data?

- **2025 statements.** The lower (countermonotone) Fréchet–Hoeffding bound "may be unattainable" for discrete ordinal data, because category sizes don't match [BF; OVC; UT §4.2; CA §5.2, §7–8].
- **Oct 2026 statement.** Sorting one variable up and the other down always reaches the lower bound, for discrete and continuous marginals alike. The Fréchet–Hoeffding lower bound fails only with three or more variables [NM]. The memo also cites Tamer for the point that Fréchet's bounds are attainable [OM, citing @tame10-partial, p. 174].
- **Evidence recorded so far:**
  - checks §1: the W-table and opposite sorting give the same r_min in all 4,944 random pairs;
  - checks §6: they also agree for Cees's BES counterexample, as [CR] already noted.
  - Some 2025 passages use "lower bound" to mean r = −1, which is indeed unreachable unless one marginal mirrors the other (§2.3). That use differs from the Fréchet–Hoeffding table.
- **Status:** open, tabled for discussion.

## 3. Formulas for the bounds

### 3.1 General formula

Substitute the tables of §2.1–2.2 into r:

$$r_{\max}=\frac{\sum_{i,j}s_X(i)\,s_Y(j)\,P_{\max}(i,j)-\mu_X\mu_Y}{\sigma_X\sigma_Y},\qquad r_{\min}\ \text{likewise with }P_{\min}\quad\text{[UT §3.3; OVC]}.$$

There is no simpler closed form for general marginals. The bounds are piecewise smooth functions of the marginals (§3.5).

### 3.2 Two binary items

Let n₁ₓ and n₁ᵧ be the counts in the upper category, out of N. Then:

$$r_{\max}=\frac{\min(n_{1x},n_{1y})\,N-n_{1x}n_{1y}}{\sqrt{n_{1x}(N-n_{1x})\,n_{1y}(N-n_{1y})}}\quad\text{[MP]},\qquad
r_{\min}=\frac{\max(0,\,n_{1x}+n_{1y}-N)\,N-n_{1x}n_{1y}}{\sqrt{n_{1x}(N-n_{1x})\,n_{1y}(N-n_{1y})}}.$$

These are the familiar φ_max and φ_min; the r_min form is ours.

- **Check:** both match sorting in 2,000 random cases (largest error 1.5 × 10⁻¹⁴; checks §2).

The 2×2 examples in [CH] work out as follows (checks §2):

| Marginals (upper/lower category, %) | r_min | r_max |
|---|---|---|
| 70/30 and 70/30 | −0.4286 | 1 |
| 90/10 and 50/50 | −0.3333 | 0.3333 |
| 90/10 and 10/90 | −1 | 0.1111 |

### 3.3 Equally likely categories

When both items spread evenly over their categories (scores 1..K), both marginals are symmetric, so r_min = −r_max (§4.1). The exact r_max is below (checks §8). It equals 1 only when K_X = K_Y, and it does **not** rise steadily with the number of categories: compare K_X = 2 with K_Y = 3, 4 and 5.

| r_max | K_Y = 2 | 3 | 4 | 5 | 7 | 10 | 11 |
|---|---|---|---|---|---|---|---|
| **K_X = 2** | 1 | .816 | .894 | .849 | .857 | .870 | .862 |
| **3** | .816 | 1 | .913 | .924 | .933 | .938 | .939 |
| **4** | .894 | .913 | 1 | .949 | .958 | .965 | .964 |
| **5** | .849 | .924 | .949 | 1 | .970 | .985 | .976 |
| **7** | .857 | .933 | .958 | .970 | 1 | .985 | .986 |
| **10** | .870 | .938 | .965 | .985 | .985 | 1 | .991 |
| **11** | .862 | .939 | .964 | .976 | .986 | .991 | 1 |

**A formula in the chat is wrong.** [OVC] gives a closed form for this case with K_X ≠ K_Y. It does not hold: it exceeds 1, for example 1.22 for K_X = 2 and K_Y = 3, where the true value is .816 (checks §3).

### 3.4 Wasserstein form: why the bounds shrink

Write Z_X and Z_Y for the standardized variables, and −Z_Y for Y reversed. For standardized variables E[(Z_X − Z_Y)²] = 2 − 2r. Sorting makes this as small as possible, and that minimum is the squared 2-Wasserstein distance W₂² [NM; OM, "Why r_max and r_min have different drivers"]. Hence:

$$r_{\max}=1-\tfrac12W_2^2(Z_X,Z_Y),\qquad r_{\min}=-1+\tfrac12W_2^2(Z_X,-Z_Y).$$

- **Check:** across all 7,503 BES pairs these match the sorted bounds to within 1.7 × 10⁻¹³ (`R/checks/20261030_multi_memo-checks`, §2).

**What follows [NM; OM]:**

- **Shape, not location or scale.** r is unchanged by shifting or rescaling either variable, so differences in means or SDs cannot matter in themselves. The shapes of the two standardized marginals are what count.
- **r_max falls when the two items have different shapes.**
- **r_min moves towards 0 when X differs from the mirror image of Y,** which happens when the two items have similar shapes, e.g. both skewed the same way. Example: two identical items with p = (.6, .3, .1) have r_max = 1 but r_min = −.556 (`R/checks/20261030_multi_memo-checks`, §2).
- **Known decomposition.** The squared Wasserstein distance splits into location, size and shape parts, and the correlation of the two quantile functions in that split is exactly r_max. The novelty memo credits this to Irpino & Romano and Verde & Irpino, secondhand; see `irpi14-dynamic` (not yet read) [NM].

### 3.5 How the bounds move when the marginals shift (the dual)

The LP dual of the r_max problem prices each cut-point [SN; `R/checks/20261020_theory_dual-elasticity`].

- **Shadow prices.** Moving probability mass from category r to r + 1 of item A changes the maximal cross-moment by α_{r+1} − α_r = (w_{r+1} − w_r) · v\*(A_r). Here w are A's scores, A_r is A's cumulative proportion up to category r, and v\*(A_r) is item B's score at that quantile. In the note's words, "the shadow price of a cut-point is the other item's score at that cut-point". The formula matches Shojima's printed duals for his Table 3: α = (−4, −3, 0) and β = (5, 7, 9, 12, 15).
- **Derivative.** A derivative of r_max with respect to moving mass between neighbouring categories matches finite differences. In Shojima's Table 3, moving one percentage point of responses from A1 to A2 changes r_max by −.0073 and r_min by +.0062.
- **Kinks.** The bound surface has kinks where the two items' cut-points coincide. These are local maxima of r_max: moving mass either way lowers it, by .0080 or .0026 per point. This explains Shojima's "ridges".
- **Use.** This splits a change in r_max between survey waves or groups into each category's contribution. That is the mechanical part of an apparent change in constraint; see `20261130_trends_mechanical-substantive.md` §7.

### 3.6 Another formula that does not hold

[MP] proposes filling every cell (i, j) with m_ij = min(n_X(i), n_Y(j)). This does not respect the marginals: for two 50/50 items with N = 10 it produces a table of 20 observations (checks §3). The criticism was already made within [OVC], when this formula was pasted back in as "earlier work". **⚠ C13** is therefore settled by calculation: use the tables of §2.

## 4. Symmetry and asymmetry

### 4.1 When are the two bounds equal in size?

**A sufficient condition, valid for every partner.** If Y's marginal is a palindrome (p_Y(k) = p_Y(K_Y + 1 − k)) and its scores are antisymmetric about the centre, then |r_min| = r_max whatever X is [CR; CA]. Antisymmetric means s_Y(k) + s_Y(K_Y + 1 − k) is constant, which holds for any affine scores.

- [CA] states that this condition is also necessary if equality must hold for *every* X, and that it does not depend on K_X vs K_Y. The necessity argument in [CA] has not been checked independently.
- [NM] lists "a symmetric marginal gives |r_min| = r_max" as known (from the φ formulas in the two-category case), but found no explicit statement that it holds for *every* partner.

**A pair-specific condition [CA].**

- Sort both variables in decreasing order and centre them; call the results x′ and y′.
- Let z_i = y′_i + y′_{n+1−i}. Then S_max + S_min = Σ x′_i z_i.
- So |r_min| = r_max exactly when Σ x′_i z_i = 0, which can happen by coincidence even when Y isn't symmetric.
- **Check:** the identity holds numerically (checks §7a).

**Evidence (checks §7b–c):**

- For a palindromic Y = (10, 30, 20, 30, 10) with scores 1–5, |r_max + r_min| = 0 for all of 2,000 random X.
- With the same counts but scores 0, 1, 1.5, 3, 10, |r_max + r_min| reaches .558.
- With a non-palindromic Y = (10, 30, 20, 25, 15), it reaches .065.

**Examples from [CA]** (all reproduced, checks §5):

| | X | Y | Scores | r_max | r_min |
|---|---|---|---|---|---|
| A | 100, 200, 300, 200, 200 | 100, 100, 100, 300, 400 | 0–4 (or 10–50) | .929399 | −.881118 |
| A′ | same | same | Y: 0, 1, 1.5, 3, 10 | .930261 | −.863251 |
| B | 100, 200, 300, 400 | 100, 200, 400, 200, 100 | 0–3, 0–4 | .912871 | −.912871 |
| B′ | same | same | Y: 0, 1, 1.5, 3, 10 | .580073 | −.842041 |

### 4.2 Asymmetry does not need discreteness

The same asymmetry appears with continuous marginals [NM; `R/checks/20261020_asym_continuous-examples`]:

- two identical lognormals: r_max = 1, r_min = −.369;
- two identical exponentials: r_min = 1 − π²/6 = −.645;
- normal vs lognormal: ±.764, equal because the normal is symmetric.

The driver is shape, chiefly skew. Discreteness makes the problem nearly universal in survey data: with few categories, most items are skewed or lumpy, and items with different numbers of categories can never share a shape [NM].

### 4.3 ⚠ C2 and C3: which bound is tighter, and can you tell in advance?

**Statements on record:**

- **Skew and ties (2025).** Asymmetry arises from "strongly skewed marginal distributions" and from ties [UT §5.3]. The 2025 consolidated analysis's "earlier view" was that |r_min| < r_max is typical [CA §5.3]. The draft's Strict Asymmetry corollary attributes asymmetry to "a marginal sufficiently skewed" [NM, quoting the draft].
- **Coin flip (Mar 2026).** In BES the sign of |r_min| − r_max splits 50.0% / 50.0% (50.2% in the Monte Carlo), and "the direction of asymmetry is essentially unpredictable from univariate marginal properties" [VM].
- **Direction of skew (Oct 2026).** What matters is the *relative direction* of the two skews: two identically right-skewed items have r_max = 1 > |r_min| [NM].
  - In BES, |r_min| − r_max correlates .937 with −s₁s₂, minus the product of the two items' skews.
  - The sign of the asymmetry matches the sign of that product in 83.1% of pairs, and in 96.2% where |s₁s₂| > .1 (`R/checks/20261030_multi_memo-checks`, §2; [NM; OM]).
  - The rule is a textbook point for two-category items: McNemar (1969, pp. 186–187), via a secondary source, and Wylie (1976), from the abstract [NM].

**Small exact examples** (three categories, scores 1–3; `R/checks/20261118_asym_bounds-shape`):

| Marginals | r_min | r_max |
|---|---|---|
| Both (.25, .5, .25) | −1 | 1 |
| Both (.6, .3, .1): same skew | −.556 | 1 |
| Both (.8, .15, .05): more skew, same direction | −.217 | 1 |
| (.25, .5, .25) and (.6, .3, .1): one symmetric | −.738 | .738 |
| (.6, .3, .1) and (.1, .3, .6): opposite skew | −1 | .556 |
| (⅓, ⅓, ⅓) and (.1, .8, .1): both symmetric, different peakedness | −.548 | .548 |

**Status:** open, tabled. Note that an even split overall (C3) and predictability pair by pair (C2) can both be true; what conflicts is the "unpredictable" wording.

### 4.4 ⚠ C4: entropy

- "As entropy decreases … the bounds on correlations typically become more asymmetric" [UT §5.5].
- Entropy predicts C₁ well ("a clean, monotone, concave relationship"), but says almost nothing about the *direction* of asymmetry [VM, Finding 2 and its Figure 5b].
- **Status:** open, tabled. See also `20261130_shrink_bes-audit.md` §4.4.

### 4.5 Measuring how far a marginal is from symmetric

- **Total-variation distance to its mirror image:** D = ½ Σ_j |p_Y(j) − p_Y(K_Y + 1 − j)|, which is 0 exactly when p_Y is a palindrome [PO].
- **Two one-parameter families** for moving Y away from uniform [DF]:
  - exponential tilt, p(j) ∝ e^{αj};
  - a two-phase step that moves mass to the top categories.

  The TV distance rises steadily with α. For the two-phase family it peaks near phase = 0.5 and falls back towards 0 as phase approaches 1 [DF].
- [DF] also claims that the deviation of r_max + r_min from 0 "relates directly to the amount of asymmetry". That claim has not been checked; under §3.4 the direction of skew of *both* items matters, not one item's distance from symmetry.

### 4.6 Worked examples

**Cees's Tables 1 and 2** (n = 12, scores 1–4) [T12]. All values are reproduced (checks §4). Case (e) is .911685, which Cees rounded to .91169.

| Case | X | Y | r_min | r_max |
|---|---|---|---|---|
| (a) arbitrary | 6, 3, 2, 1 | 3, 5, 2, 2 | −.79466 | .87831 |
| (b) one is the other reversed | 6, 3, 2, 1 | 1, 2, 3, 6 | −1 | .71429 |
| (c) identical, skewed | 6, 3, 2, 1 | 6, 3, 2, 1 | −.71429 | 1 |
| (d) identical, symmetric unimodal | 2, 4, 4, 2 | 2, 4, 4, 2 | −1 | 1 |
| (e) different, both symmetric unimodal | 2, 4, 4, 2 | 1, 5, 5, 1 | −.91168 | .91168 |
| (f) identical, symmetric bimodal | 4, 2, 2, 4 | 4, 2, 2, 4 | −1 | 1 |
| (g) different, both symmetric bimodal | 4, 2, 2, 4 | 5, 1, 1, 5 | −.95673 | .95673 |
| (h) symmetric unimodal vs bimodal | 2, 4, 4, 2 | 4, 2, 2, 4 | −.89923 | .89923 |
| (i) opposite strong skew | 1, 1, 1, 9 | 8, 2, 1, 1 | −.95818 | .31939 |
| (j) as (i), scores 1, 2.25, 2.75, 4 | 1, 1, 1, 9 | 8, 2, 1, 1 | −.93321 | .33829 |

**Cees's BES counterexample** [CR] (checks §6):

- X has counts (641, 1648, 806, 306) with scores 0–3; Y has counts (66, 820, 750, 1223, 542) with scores 0–4; N = 3,401.
- Then r_max = .8502718 and r_min = −.8991577, so |r_min| > r_max.
- The Fréchet–Hoeffding tables give the same values.
- The means are 1.228 and 2.398: Y's mean sits well above its mid-scale, so the opposite-order pairing produces larger deviations [CR].

## 5. Connections to other literatures

- **Copulas.** M(u, v) = min(u, v) and W(u, v) = max(u + v − 1, 0) are the Fréchet–Hoeffding copula bounds. By Sklar's theorem every joint distribution with given marginals lies between them [OVC; CH]. The original sources are Hoeffding [@hoef40-masstabinvariante] and Fréchet [@frec51-tableaux] (both not yet read). For the bivariate construction, Whitt [@whit76-bivariate] (not yet read). On the confusion over who to cite, see ⚠ C10 in §6.
- **Partial identification.** [r_min, r_max] is the identified set for r when only the two marginals are known [OM, citing @mans03-partial and @tame10-partial]. In our setting r itself is observed, so this literature offers vocabulary rather than a method [OM].
- **Latent variables.** Shojima's maximal table corresponds to perfect latent association, so r_max is the Pearson r under perfect latent association. That is Fowler's "maximal constraint" correlation [SN; @fowl26-reassessing].
- **Rescaling by the bounds.** r\* = r / r_max for r ≥ 0 and r / |r_min| for r < 0 is Shojima's ρ\* [@shoj25-maximal, p. 522] and our `split_warrens`.
  - It follows Cureton's φ/φ_max [@cure59-note] (not yet read).
  - Shih & Huang already divided correlations by their attainable maximum [@shih92-evaluating, p. 1211], and note that the bounds need not be symmetric about 0 (p. 1210) [OM].
  - Whether rescaled matrices remain valid correlation matrices is in `20261130_matrix_factor-analysis.md` §3 and §5.
- **What is known and what may be new.**
  - The construction and the fact that the bounds are usually unequal in size are published: Hoeffding 1940; Fréchet 1951; Whitt 1976; Shih & Huang 1992; Shojima 2025; Guilford 1965 (not in master bib, not yet read) for φ_max/φ_min; Embrechts et al. 2002 (not in master bib, not yet read).
  - Not found in the literature so far [NM]:
    - the flipped-variable (Wasserstein) formula for the asymmetry;
    - an explicit statement that one symmetric marginal guarantees |r_min| = r_max for every partner;
    - a check of the skew rule on real survey data.

## 6. Open and contested points

| # | Point | Status |
|---|---|---|
| C1 | Can the lower bound always be reached for discrete data? (§2.6) | Open (tabled). Checks §1 and §6 recorded |
| C2 / C3 | Which bound is tighter; whether it can be predicted (§4.3) | Open (tabled) |
| C4 | Entropy and asymmetry (§4.4) | Open (tabled); see `20261130_shrink_bes-audit.md` §4.4 |
| C5 | What drives the *width* of the range. [PO] says "nearly uniform marginal distributions" give the widest range, because "variance matters". [NM] says only shape matters (§3.4). The table in §3.3 shows equally likely categories don't always give the widest range when K_X ≠ K_Y | Open (tabled); see `20261130_shrink_bes-audit.md` §4.5 |
| C10 | Citation for the sorting result. The chats give "Witt 1967", "Witt 1968" (with an unverified, ChatGPT-supplied full reference) and "Whitt 1978". The master bib has `whit76-bivariate` | Open: read Whitt (1976) before citing |
| C13 | m_ij = min(n_X(i), n_Y(j)) | Settled by calculation: wrong (§3.6) |
| — | The chat's lower-table formula and closed form for equally likely categories | Wrong (checks §1, §3); replaced by §2.2 and §3.3 |
| — | Necessity of the universal symmetry condition (§4.1) | Stated in [CA]; not checked independently |
| — | Read the classic sources before citing them | Not yet read: Hoeffding 1940, Fréchet 1951, Whitt 1976, Hardy–Littlewood–Pólya Thm 368, Cureton 1959; Guilford 1965 and Embrechts et al. 2002 are also missing from the master bib |

## 7. Sources

Codes used above, and where each source is now.

| Code | File (now) | Used for |
|---|---|---|
| CA | `archive/absorbed/20250821_theory_consolidated-analysis.qmd` (its PSD chapter is in `20261130_matrix_factor-analysis.md`) | §2, §4.1, §2.4 (lemma) |
| MP | `archive/2025_chatgpt/Math Proof GPT - Whitt 1976 Paper.md` (and the partial copy `witt1967.md`) | §1, §2, §3.2, §3.6 |
| PO | `archive/2025_chatgpt/Proofs-OrdinalVariables.md` (inference parts in `20261130_infer_inference-simulation.md`) | §2, §4.5, C5 |
| OVC | `archive/2025_chatgpt/Ordinal Variables and Correlation.md` | §2.1, §2.2, §3.1, §3.3, §5 |
| OVPC | `archive/2025_chatgpt/Ordinal Variables Pearson Correlation.md` | §2.1, §2.5 |
| BF | `archive/2025_chatgpt/BFbounds.md` | C1 |
| CH | `archive/2025_chatgpt/Chimera1.md` and the two `Cheemera v1.1 - …` files | §3.2, §5 |
| UT | `archive/2025_chatgpt/untitled text 28.txt` | §1, §3.1, §4.3–4.4 |
| CR | `archive/2025_chatgpt/Cees- r_min MAGNITUDE   Asymmetry in Pearson Correlation.md` | §4.1, §4.6 |
| DF | `archive/absorbed/20260620_asym_distribution-families.md` (families also in the inference document §6.3) | §4.5 |
| SN | `archive/absorbed/20261020_lit_shojima-2025.md` (content in `20261130_lit_literature-review.md` §1) | §2.3, §3.5, §5 |
| NM | `correspondence/20261020_lit_novelty-memo.md` | §2.4, §2.6, §3.4, §4.2–4.3, §5 |
| OM | `correspondence/20261031_plan_memo-to-cees.qmd` | §2.3, §2.6, §3.4, §5 |
| VM | `archive/absorbed/20260322_plan_voice-memo-draft-v4b.txt` | C3, C4 |
| T12 | `paper/Tables 1 and 2.docx` (Cees; unchanged) | §4.6 |

**Check scripts:**

- `R/checks/20261130_theory_consolidated-checks` (all numbers here not checked elsewhere);
- `R/checks/20261030_multi_memo-checks`;
- `R/checks/20261020_asym_continuous-examples`;
- `R/checks/20261118_asym_bounds-shape`;
- `R/checks/20261020_theory_dual-elasticity`.
