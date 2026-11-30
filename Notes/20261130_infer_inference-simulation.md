# Inference and simulation

*Consolidated 30 November 2026.* This is the single current account of how the bounds affect significance testing, how correlations can be compared across pairs, and how the simulations are designed. It brings together:

- the inference parts of the 2025 conversations;
- the t-test check;
- the novelty memo's hypothesis-testing section;
- the plain-language explanations bank;
- the June 2026 homework design;
- the distribution-families note.

Theory is cited as **[Theory §n]** (`20261130_theory_bounds.md`), and the BES audit as **[BES §n]** (`20261130_shrink_bes-audit.md`).

**Citations.**

- [Code] cites a source note; the codes are listed in §8.
- (checks §n) cites `R/checks/20261130_shrink_bes-mc-checks.R`.
- (t-test check) cites `R/checks/20261020_infer_ttest-permutation.R` and its output.
- Literature is cited by Better BibTeX key.

---

## 1. The null distribution of r when the marginals are fixed

Under independence, with both marginals fixed, every pairing of the observations is equally likely. This is the permutation null.

- **Its mean is exactly 0 and its SD exactly 1/√(n − 1)** [NM].
- **It can only take values in [r_min, r_max]** [Theory §2], so it is skewed when the marginals are [NM].
- **It is not the t-distribution** [NM]. The Consensus review presents the confinement to [r_min, r_max] as a gap in the literature; that claim hasn't been checked [CR, Gap 2].

**Checked in BES** (checks §8):

- `R/07_permutation_zscore.R` stores the theoretical SD as 1/√(N − 1) exactly.
- Simulated permutation SDs differ from it by 1.5% at the median (8.2% at most).
- Simulated means are within .0028 of 0.

## 2. The t-test vs the permutation test

**Part A: marginals redrawn for each sample** (t-test check). The two-sided t-test at .05 holds its size:

| n | Opposite skew | Same skew |
|---|---|---|
| 50 | .0524 | .0522 |
| 200 | .0430 | .0425 |
| 1000 | .0483 | .0489 |

**Part B: fixed, extreme marginals.** The pair is p = (.85, .10, .04, .01) against its reverse, so r_max ≈ .14–.15; 40,000 permutations per row (t-test check; [NM]).

- The two-sided size stays near .05: .062, .063, .044, .043 and .048 for n = 20, 50, 100, 200 and 1000.
- But the upper tail is **empty** while r_max is below the critical r (n ≤ 100). Even at n = 1000 the tails are .029 and .019, instead of .025 each.

**Conclusion [NM].** Tight bounds don't manufacture significance; they split the error unevenly and cap power in one direction.

- **When it matters:** when a bound is within a few standard errors of 0, roughly r_bound × √n below 2–4. That means small samples such as elite surveys, subgroups and pilots, with lopsided items.
- **When it doesn't:** at BES sample sizes (588–3,883 per pair; [BES §1]). There, Figure 15 of the manuscript remains a point about effect size.
- **Novelty:** whether this narrower result is new is unchecked [NM].

**Earlier framings, now superseded:**

- The June 2026 homework planned an Implications section on "the hypothesis-testing bias toward non-significance" [HW].
- The ChatGPT outline of the June 2025 meetings records that Scott found t-test and permutation results diverging "in <1% of cases using BES data" [FO]. That was not recomputed here.
- **Still open:** narrowing the manuscript's Hypothesis Testing section to the small-sample claim [OM, homework item 6].

## 3. Permutation z-scores (`R/07`)

- **z_raw:** r divided by the exact permutation SD 1/√(N − 1). It is closed-form, and it depends only on N, not on the marginals' shape.
- **z_split:** a simulated, mean-centred z-score for the split-rescaled r\*. It folds the bound correction and the sampling-noise correction into one statistic (`CLAUDE.md`, pipeline table).
- **In BES,** 78.2% of pairs have |z_raw| > 1.96 (checks §8).

**The "null interval" [PO].** The 2.5% and 97.5% quantiles of the permutation distribution give the range of r expected under random pairing with these marginals. In the source's words, "It is not a CI in the traditional sense (for a parameter) but rather a **null interval**." The 2025 figure `archive/2025_chatgpt/PermutationDist_ordinalR.pdf` (14 Feb 2025) plots such distributions with r_min, r_max and the interval.

## 4. Why two correlations of the same size may not be comparable

The plain-language bank gives three separate reasons [PL]:

1. **Room to move.** A pair with a low ceiling uses more of its range for the same r. The transforms in `R/06` address this: `U1`, `tight_linear`, `split_warrens` and `U3`.
2. **Sample size.** Smaller samples give noisier r; `R/07`'s z-scores address this.
3. **Coarseness of the scale.** A 2×2 table has less room to express a relationship than a 5×5 one. Sign-less measures such as Cramér's V deal with this, but they give up the sign, which disqualifies them as inputs to factor analysis or SEM.

In the bank's words, "The project currently only has machinery for the first two."

## 5. Where in its feasible range does an observed r fall?

**Cees's early question** asked whether we could get "a probability distribution of r over its min-max interval, given the marginal distributions of the two variables" [LC, transcribing Cees's note `memoP2.png`]. The "percentile-in-the-feasible-polytope" answers it: compute the distribution of r over every table in a reference set, and report the percentile at which the observed r falls [PL]. There are two reference sets, which answer different questions:

- **Margin-conditioned ("Version B"):** every table with this pair's own row *and* column marginals. This stays inside the elastic-bounds frame.
  - Sampler: `R/02c_mc_sampling_margin_fixed_polytope.R`, a 2×2 corner-swap Metropolis chain validated against exact enumeration. It provides `percentile_in_polytope()` and `polytope_zscore()`, the companions of z_raw (`CLAUDE.md`).
  - The uniform reference over tables with fixed margins goes back to Diaconis & Efron (1985), cited from memory [NM]; not in the master bib.
- **Size-conditioned, margin-free:** every J × K table with the same total N.
  - `R/02a_mc_sampling_uniform_crosstab.R` produces these exactly by stars-and-bars.
  - This version was Scott's stated preference on 23 June 2026. It asks how unusual r is among tables of that size in general, not among the tables this pair's marginals could produce [PL].

Neither version is yet used in the manuscript or the main pipeline.

## 6. Simulation design

### 6.1 The current Monte Carlo (`R/02_mc_simulation.R`)

- **Design.** Random Dirichlet marginals; the bounds and constraint measures for each simulated pair are saved in `output/data/mc_bounds.rds` (256,000 rows).
- **Numbers of categories.** The saved run covers K = 3, 4, 5, 6, 7, 9, 10, 11 (checks §6). `CLAUDE.md` still says {4, 5, 6, 7, 10, 11}.
- **Results** by number of categories are in [BES §4.3].
- **Compared with Shojima.** His simulations use only binomial marginals, a one-parameter family [OM, footnote 4; Theory §2.3].

### 6.2 The design agreed in June 2026 [HW, Scott's item 1]

- **Number of categories:** 3–11, with both square (K × K) and rectangular (K × J) pairs.
- **Sample size:** varied.
- **Marginal shapes:** beyond normal and uniform, "to include bipolar, tripolar, and embedded-zero distributions".
- **Algorithm:** the bivariate K × J cell-allocation-with-replacement algorithm discussed in the meeting.

The same homework (item 2) asked for a comparison of ways to adjust r:

- the stretch-to-[−1, 1] "S-star" method;
- divide-by-range;
- the two-step "2x" rescaling;
- a Kendall's-τ alternative.

The χ² approach "was explicitly discussed and rejected — do not pursue it" [HW]. `R/06_correlation_adjustment.R` now implements five candidates (raw, `U1_conservative`, `tight_linear`, `split_warrens`, `U3`) and Kendall's τ_b bounds (`CLAUDE.md`). How they behave in factor analysis is in `20261130_matrix_factor-analysis.md`.

**Status:**

- The in-development samplers `R/02a`–`02c` are not wired into `R/02` or the master script (`CLAUDE.md`).
- `R/02b` samples tables conditioned on a target r, by simulated annealing and Metropolis swaps.
- Comparing the two ways of simulating random tables (cells first vs margins first, "MC1 vs MC1A") is **on hold**, probably not needed under either framing [MS; OM].

### 6.3 Families for controlled departures from symmetry [DF]

X is kept uniform, and Y is moved away from uniform in one of two ways:

- **Exponential tilt,** p(j) ∝ e^{αj}. The total-variation distance from X rises steadily with α.
- **Two-phase skew,** which moves mass to the top categories. The distance peaks near phase = 0.5 and falls back towards 0 as phase approaches 1.

These suit simulations that vary one item's shape at a time. A claim in the note about what they imply for the bounds is untested [Theory §4.5].

### 6.4 The 2025 exploration [PO]

The 2025 conversation built:

- R functions for r_min and r_max by sorting;
- permutation distributions with ggplot2 plots;
- a Monte Carlo over numbers of categories and extreme marginals, and over sample size.

Its claim that the widest range comes from "nearly uniform marginal distributions" is part of ⚠ C5 [Theory §6]. Its functions are superseded by `R/01`–`R/07`.

## 7. Open points

| Point | Status |
|---|---|
| Narrow the manuscript's Hypothesis Testing section to the small-sample claim | Open since the 15 Oct memo [NM; OM] |
| Is the narrower testing result new? Candidate literature: DiCiccio & Romano [@dici17-robust], Bishara & Jaccard [@bish12-testing], Hutson & Yu [@huts23-exact] | Cited only in the Consensus review; not yet read |
| Figure 8 ("hypothesis testing divergence") | Listed as "still needed, not yet produced" in March 2026 [VM] |
| Use of the polytope percentile (Version B vs size-conditioned) | Not decided; not in the manuscript |
| The June 2026 simulation design (bipolar, tripolar, embedded-zero shapes; rectangular pairs; cell allocation) | Partly implemented (`R/02a`–`02c`); not integrated |
| MC1 vs MC1A | On hold |
| Earlier permutation-test references: Fisher [@fish35-design], Ghosh et al. [@ghos20-exact] | Cited in the June 2025 outline [OL]; not yet read |

## 8. Sources

| Code | File | After this document |
|---|---|---|
| NM | `correspondence/20261020_lit_novelty-memo.md` | Stays (correspondence) |
| OM | `correspondence/20261031_plan_memo-to-cees.qmd` | Stays (correspondence) |
| PO | `archive/2025_chatgpt/Proofs-OrdinalVariables.md` | Archived |
| PL | `archive/absorbed/20260623_plan_plain-language-bank.md` | Archived |
| HW | `archive/absorbed/20260618_plan_meeting-homework.md` | Archived |
| MS | `archive/absorbed/20261023_plan_meeting-summary.md` | Archived |
| DF | `archive/absorbed/20260620_asym_distribution-families.md` | Archived |
| VM | `archive/absorbed/20260322_plan_voice-memo-draft-v4b.txt` | Archived |
| OL | `archive/absorbed/20250620_plan_outline-contingency-to-correlation.md` | Archived |
| LC | `archive/2025_chatgpt/LLMconvos.md` | Archived |
| CR | `archive/ai_reviews/20260429_lit_ai-review-consensus.docx` | Archived (AI-generated, not checked) |
| FO | `Meetings/Final Improved Response- Structured Paper Outline.md` (local only) | Unchanged |

**Check scripts:** `R/checks/20261020_infer_ttest-permutation` and `R/checks/20261130_shrink_bes-mc-checks`.
