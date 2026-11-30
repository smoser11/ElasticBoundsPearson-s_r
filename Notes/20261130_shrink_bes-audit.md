# The BES audit: how far the bounds shrink, and why

*Consolidated 30 November 2026.* This is the single current account of the empirical audit of all BES item pairs and of what drives the bounds. It brings together:

- Cees's beta-regression memo and draft section (both kept unchanged as his documents);
- the shrinkage parts of the novelty memo and the 31 Oct memo;
- the 23 Oct meeting summary;
- the June 2026 homework;
- the March 2026 voice-memo findings.

The theory behind it is in `20261130_theory_bounds.md`, cited here as **[Theory §n]**.

**Citations.**

- [Code] cites a source note; the codes are listed in §9.
- (checks §n) cites `R/checks/20261130_shrink_bes-mc-checks.R`, which recomputes every BES and Monte Carlo number here from the pipeline's saved outputs.
- (memo checks §n) cites `R/checks/20261030_multi_memo-checks.R`.
- Numbers that come from Cees's own Stata analyses are labelled as his; they are not recomputed here.
- **⚠ C*n*** marks a point that is contested between notes (`20261130_multi_contested-points.md`). Both sides are given, and they are left open.

---

## 1. Data

- **Source:** the BES 2019 face-to-face pairs file, `data/BES/bes2019_pairs.dta`, built by Cees. It holds the two marginals and the correlation for every pair of 123 ordinal items, 123 × 122 / 2 = 7,503 pairs (checks §1).
- **Items** have 4, 5, 7 or 11 categories (checks §4).
- **Sample size per pair** ranges from 588 to 3,883, with a median of 2,262 (checks §8).
- **The marginals are pairwise-complete:** they come from the same cases as each pair's r, so they differ slightly across pairs for the same item [OM, "Missing data and proportions"].
- **Bounds** are computed by sorting in `R/01_bes_compute_bounds.R` and saved in `output/data/bes_bounds.rds`.
- **Corrections:**
  - Cees's draft says "British Election Study 2024"; the data are BES 2019 [NM] (⚠ C12).
  - In the variable list Cees sent on 9 September (now `data/BES/bes2019_pairs_varlabels.xlsx`; he sent it as `varnames and varlabels for min-max_r data.xlsx`), the BES names in column D seem to be one row out of step with the labels in column F, from v38 to v126 [OM, "Data for comparisons within one survey"]. Which column is authoritative is still to be confirmed with Cees.

## 2. Measures of how far the bounds shrink

- **C1 = (|r_min| + r_max)/2:** the share of the [−1, 1] range that the attainable interval covers [CB2]. Cees calls it "shrinkage s", but a higher C1 means *less* shrinkage, so "range coverage" would be clearer [NM].
- **C2 = (r_min² + r_max²)/2** [CB1; T12].
- **C3 and C4** are one-sided and look only at the side of r's sign: C3 = 1 − r_max² (or 1 − r_min²), and C4 = 1 − r_max (or 1 − |r_min|) [CB1].
- **r\*:** r / r_max when r ≥ 0, and r / |r_min| when r < 0. This is the share of the attainable bound actually used [OM, "Two facts that frame all three"]. It is Shojima's ρ\* and our `split_warrens` adjustment [Theory §5].
- **Check:** C1 and C2 in `bes_bounds.rds` match their formulas exactly (checks §1).

## 3. How much the bounds bind in BES

**The bounds themselves** (checks §1):

| | Min | 5% | Median | Mean | SD | 95% | Max |
|---|---|---|---|---|---|---|---|
| C1 | .516 | .764 | .898 | .885 | .060 | .954 | .991 |

- These match Cees's descriptives exactly [CB2], and the novelty memo had already confirmed them against `bes_bounds.rds` [NM].
- C2 ranges from .268 to .982 (median .807).
- No pair can reach +1 or −1. The median r_max is .902 (lowest .257); the median r_min is −.903 (highest −.315).

**The observed correlations are far from the bounds** (memo checks §1; checks §7):

- median |r| = .106;
- median |r\*| = .119;
- only 2.1% of pairs use more than half their bound.
- So rescaling changes BES correlations little: the median |r\* − r| is .011, the 95th percentile .044 and the maximum .249 (checks §7).

**What follows for the argument [VM, Finding 4]:**

- The case for rescaling has to rest on **comparability across pairs**, not on the size of the adjustment.
- Mechanical effects need item pairs that are **strongly associated and** whose marginals differ a lot (see `20261130_trends_mechanical-substantive.md`).

## 4. What drives the bounds

### 4.1 Cees's beta regressions [CB1; CB2]

**Method.**

- Stata `betareg`, on all 7,503 pairs.
- The link functions were chosen by BIC: loglog for the mean, and square root for the scale, with the difference in means as a scale covariate [CB2].
- Single-predictor models all give negative average marginal effects for the distributional differences: larger differences, more shrinkage. R² ranges from .24 to .45, except for the SD difference [CB2].
- Interactions were "generally inconclusive" and destabilised the main effects [CB1].

**Explanatory power** (correlation between predicted and observed values; Cees's numbers, from [CB1]):

| Predictor(s) | C1 | C2 | C3 | C4 |
|---|---|---|---|---|
| Difference of means | .50 | .49 | .37 | .37 |
| Difference of interpolated medians | .49 | .48 | .36 | .36 |
| Difference of SDs | .11 | .11 | .13 | .13 |
| Difference of skews | .65 | .63 | .47 | .47 |
| Difference of kurtoses | .67 | .85 | .57 | .58 |
| Wasserstein distance | .52 | .52 | .39 | .39 |
| "Size" of the cross-table, √(K_X K_Y) | not yet run | not yet run | .34 | .31 |
| All distribution differences | .74 | .72 | .59 | .61 |
| … plus size | .81 | .81 | .71 | .71 |

**Cees's conclusions [CB1]:**

- differences between the two distributions drive shrinkage, kurtosis most strongly;
- C1 shows the relationships most clearly, so the paper should use C1, with the others in a footnote or appendix.

**Open queries on the table [NM]:**

- Is the .85 for kurtosis predicting C2 a typo?
- The "size" and square/rectangular rows are still blank for C1 and C2.

### 4.2 The exact mechanism [Theory §3.4]

C1 is an exact function of the two marginals:

$$C_1=1-\tfrac14\left[W_2^2(Z_X,Z_Y)+W_2^2(Z_X,-Z_Y)\right].$$

This matches every BES pair to about 10⁻¹³ (memo checks §2). So the regressions describe a known formula rather than discover what determines shrinkage [NM; OM]. Three consequences [NM]:

- **Mean and SD differences cannot matter in themselves,** because r is unchanged by shifting or rescaling either item. That explains why the SD difference barely predicts C1 (.11 above), and why the mean-difference coefficient changes sign once skew and kurtosis enter the model.
- **Each item's own skew matters, not only the difference in skew.** In BES, cor(C1, s₁² + s₂²) = −.832, against −.625 for |s₁ − s₂| (checks §3). The memo gives −.67 for the kurtosis difference (not recomputed here; kurtosis isn't in `bes_bounds.rds`) [NM].
- **Which bound is tighter follows the product of the skews** (§6).

### 4.3 Number of categories

**BES** (checks §4). Median C1 rises with the number of categories:

| Items' categories (K_X × K_Y) | Pairs | Median C1 |
|---|---|---|
| 4 × 4 | 210 | .843 |
| 5 × 5 | 1,378 | .891 |
| 11 × 11 | 1,035 | .932 |

Mixed pairs fall in between; for example, 4 × 11 is .882 and 11 × 4 is .899.

**Monte Carlo** (`output/data/mc_bounds.rds`, square pairs, random Dirichlet marginals; checks §6):

| K | 3 | 4 | 5 | 6 | 7 | 9 | 10 | 11 |
|---|---|---|---|---|---|---|---|---|
| Median C1 | .822 | .897 | .930 | .950 | .962 | .975 | .980 | .983 |
| 5th percentile | .649 | .790 | .869 | .900 | .919 | .934 | .941 | .945 |
| Share > .9 | .09 | .46 | .83 | .95 | .98 | .99 | .99 | .995 |

- **Direction confirmed.** The voice memo called "more categories = substantially less constraint" "the clearest result in the whole analysis" [VM, Finding 3], and the direction holds.
- **One description doesn't match.** The memo also said that at K = 4 "the C₁ distribution is spread from 0.2 to 1.0 with a peak around 0.7". The current saved Monte Carlo doesn't show that for square K = 4 pairs (median .897). The simulation may have been rerun since March, or the memo described all pairs with K = 4. Its claim for K = 11 ("almost everything is above 0.9") still holds.
- **Housekeeping.** The saved simulation covers K = 3, 4, 5, 6, 7, 9, 10, 11 (checks §6), but `CLAUDE.md` lists {4, 5, 6, 7, 10, 11}.
- **Not monotone with unequal K.** With equally likely categories and K_X ≠ K_Y, the bounds don't rise steadily with K [Theory §3.3].

### 4.4 Entropy

- **C1 rises with the items' mean entropy:** Pearson .620, Spearman .696 (checks §3). The voice memo calls this "a clean, monotone, concave relationship" [VM, Finding 2].
- **Entropy says nothing about which bound is tighter:** cor(|r_min| − r_max, mean entropy) = .012 (checks §3; [VM]).

### 4.5 ⚠ C5: what drives the width?

| Source | Says |
|---|---|
| June 2026 homework [HW] | Width is explained by "the difference in means and difference in skew … not by kurtosis" |
| Cees, September [CB1] | Kurtosis has the strongest effect |
| Novelty memo [NM] and §4.2 | Means and SDs can't matter in themselves; what matters is shape, especially each item's own skew |

Status: open, tabled. The memo already flagged the clash between the first two [NM].

## 5. One measure or two bounds?

- **Cees's finding.** He re-ran the regressions separately for the upper and lower bound. The average marginal effects, and even which predictors are significant, differ between the two. So he asked whether combining them into C1 is justified [MS item 5; OM, "One measure or two bounds?"].
- **What the theory predicts.** The two bounds *should* have different drivers [OM, "Why r_max and r_min have different drivers"; Theory §3.4]:
  - r_max falls when the two items have different shapes;
  - r_min moves towards 0 when the two items have similar shapes;
  - so C1 averages two quantities that respond in opposite ways to the direction of skew.
- **Proposal [OM].** Report r_max and |r_min| separately, use C1 only as a one-number summary, and present the beta regressions as description. This is decision **D2**, still open (see `20261130_plan_project-log.md`).

## 6. Which bound is tighter in BES (⚠ C3)

**Shares** (checks §2):

- |r_min| > r_max in 49.7% of pairs, and r_max > |r_min| in 50.3%.
- The voice memo reported 50.0% [VM, Finding 1].
- In the Monte Carlo, the share is 49.5% (checks §6). The voice memo reported 50.2%; the simulation may have been rerun since.
- The gap is usually small: the median of ||r_min| − r_max| is .028, and the 90th percentile .124.

**Predictability** (memo checks §2):

- The sign of the gap is predictable from the two skews: |r_min| − r_max correlates .937 with −s₁s₂.
- The sign agrees in 83.1% of pairs, and in 96.2% where |s₁s₂| > .1.

**The clash.** The voice memo concluded that direction is "essentially unpredictable from univariate marginal properties" [VM]. The two findings can both hold: an even split overall, and predictability pair by pair. What conflicts is the wording. Status: open, tabled [Theory §4.3].

## 7. The "spur"

- **What the voice memo saw.** Most pairs cluster near (−.95, .95), but a "horizontal spur" runs towards r_min ≈ −.3 while r_max stays near .9 [VM, Finding 5].
- **In the saved data** (checks §5):
  - the highest r_min is −.315;
  - 18 pairs have r_max > .8 and r_min > −.5.
- **Explanation.** This is what the theory predicts for two items skewed the same way: r_max stays high, and r_min moves towards 0 [Theory §3.4, §4.3].
- **Still open.** Which BES items produce the spur hasn't been examined [VM].

## 8. Inference across the 7,503 pairs

Significance tests across pairs don't apply [NM]:

- the outcome is a deterministic function of the marginals;
- the pairs aren't independent: each item appears in 122 pairs;
- the 7,503 pairs are every pair from 123 items, not a sample.

So p-values, likelihood-ratio tests and BIC-based link selection aren't meaningful. Dyad-robust standard errors would fix only the dependence [NM, citing Aronow, Samii & Assenova 2015, not in master bib, not yet read]. The section works better as description. Testing each pair's own r against zero is unaffected; see `20261130_infer_inference-simulation.md`.

## 9. Open points

| Point | Status |
|---|---|
| D2: keep the beta-regression section, as a description of the two bounds separately, or move it to an appendix | Open [OM] |
| Corrections to Cees's draft section: BES 2024 → 2019; C1's name; footnote 1 (r_min < 0 < r_max holds for any non-constant data); footnote 3 (C1 = 1 for identical items also needs symmetric distributions); the definition of φ as a precision parameter | Sent in the 15 Oct memo; not discussed on 23 Oct [NM; OM] |
| Cees's table: the .85 for C2, and the blank size rows | To ask Cees [NM] |
| The variable list's column D vs F | To confirm with Cees [OM] |
| C3, C5 | Tabled |
| Which items make up the spur | Not examined |
| Kurtosis-difference correlation (−.67) | Quoted from the memo; not recomputed, because kurtosis isn't stored in `bes_bounds.rds` |

## 10. Sources

| Code | File | After this document |
|---|---|---|
| CB1 | `memo to Scott about betareg analyses.docx` (Cees, 3–9 Sep 2026) | Unchanged (Cees's document) |
| CB2 | `determinants of shrinkage - beta regressions.docx` (Cees, 18 Aug – 9 Sep 2026) | Unchanged (Cees's document) |
| T12 | `paper/Tables 1 and 2.docx` (Cees) | Unchanged |
| NM | `correspondence/20261020_lit_novelty-memo.md` | Stays (correspondence) |
| OM | `correspondence/20261031_plan_memo-to-cees.qmd` | Stays (correspondence) |
| MS | `archive/absorbed/20261023_plan_meeting-summary.md` | Archived |
| HW | `archive/absorbed/20260618_plan_meeting-homework.md` | Archived |
| VM | `archive/absorbed/20260322_plan_voice-memo-draft-v4b.txt` | Archived |

**Check scripts:** `R/checks/20261130_shrink_bes-mc-checks` (new) and `R/checks/20261030_multi_memo-checks`.
