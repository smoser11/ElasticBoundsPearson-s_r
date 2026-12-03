# Correlation matrices, rescaling and factor analysis

*Consolidated 30 November 2026.* This is the single current account of what the bounds mean for correlation matrices and the analyses built on them: PCA, factor analysis and SEM. It brings together:

- the 2025 PSD notes and the PSD chapter of the 2025 consolidated analysis;
- the invertibility and `R/10` sections of the 31 Oct memo;
- the two factor-analysis checks of 18–19 November;
- the factor-analysis literature note;
- the matrix-related points in Cees's drafts and options memo.

**Citations.**

- [Code] cites a source note; the codes are listed in §9.
- (memo checks §n) cites `R/checks/20261030_multi_memo-checks.R`.
- (rescaling check) cites `R/checks/20261118_matrix_fa-rescaling.R`, and (transforms check) cites `R/checks/20261119_matrix_fa-transforms.R`.
- (pairwise check) cites `R/checks/20261130_matrix_pairwise-psd.R`.
- Theory is cited as **[Theory §n]** (`20261130_theory_bounds.md`).
- **⚠ C7** marks a contested point; both sides are given, and it is left open.

---

## 1. Why positive semi-definiteness matters

**Covariance matrices of complete data are PSD by definition.** z′Σz is the variance of z′X, so it can't be negative. The matrix is positive definite, and so invertible, unless one variable is a linear combination of others [VP; PF].

**What each method needs [PF; CA, PSD chapter]:**

| Method | Needs | If the input is indefinite |
|---|---|---|
| PCA | Runs on any symmetric matrix | "Variance explained" stops making sense: a negative eigenvalue can't be a variance |
| Maximum-likelihood FA | A positive-definite input (log det S must exist) | Fails; principal-axis and image FA also break |
| SEM | ML and GLS need positive-definite S and Σ(θ); WLS and DWLS need an invertible weight matrix; ULS can start from an indefinite S, but its test statistics can't | Fails |

**Remedies [PF; CA].** All three change the input:

- the nearest PSD matrix (Higham 2002; not in master bib, not yet read; R `Matrix::nearPD`);
- a small ridge term εI;
- analysing the raw data.

**Correction.** The 2025 notes say that "listwise deletion" can produce negative eigenvalues [PF; CA]. It is *pairwise* deletion that can:

- With pairwise deletion, an example with three variables observed in different subsets of cases gives eigenvalues 1.996, 1.995 and −0.99.
- With listwise deletion, the matrix is the complete cases' own correlation matrix and stays PSD (smallest eigenvalue .48 in the example).
- Source: pairwise check.

This matters here because the BES marginals and correlations are pairwise-complete [BES §1].

## 2. Where non-PSD matrices can come from in this project

- **Pearson matrices from complete data:** always PSD.
- **Polychoric matrices:**
  - Their estimators aren't guaranteed to give a PSD matrix, and they sometimes fail to converge [FS; RD].
  - They assume normal latent variables [OM, footnote 8, citing @eijk15-risky, p. 4]. Algorithm failures and non-PD output are noted in [@eijk15-risky, p. 14] and [@shoj25-maximal, p. 522], also cited there.
  - Expect "why not polychorics?" as a referee question [MS; OM].
- **Spearman matrices:** PSD [RD].
- **Matrices of bound-rescaled r:** may not be PSD. Each correlation is divided by its own pair's bound, so the matrix as a whole is no longer guaranteed to be a correlation matrix [OM; §3–5].

## 3. Do rescaled BES-type matrices stay valid? (`R/06`)

`R/06_correlation_adjustment.R` tests five versions of r. With lo = r_min and hi = r_max for each pair (definitions as in the transforms check):

| R/06 name | Formula | Described as |
|---|---|---|
| raw | r | |
| `split_warrens` | r / hi for r ≥ 0, r / \|lo\| for r < 0 | Shojima's ρ\*; Cureton's φ/φ_max |
| `U3` | 2r / (hi − lo) = r / C1 | "dividing by C1" |
| `U1_conservative` | r / (hi − lo) | values lie in an interval only one unit wide |
| `tight_linear` | 2(r − lo)/(hi − lo) − 1 | a linear stretch of [lo, hi] onto [−1, 1] |

**Share of matrices that are not PSD** (memo checks §7; [OM, "Invertibility: correcting what I said"]):

| Setting | raw | split | U3 | U1 | tight |
|---|---|---|---|---|---|
| Adversarial synthetic (6–8 items, latent ρ .3–.85, n = 40–300; 300 matrices) | 0% | 10.3% | 7.7% | 0% | 19.3% |
| Mild synthetic (300) | 0% | 0% | 0% | 0% | 0.3% |
| BES: 300 random sets of 8 items; 150 highly correlated sets of 8 and of 12 | 0% | 0% | 0% | 0% | 0% |

**Caveats [OM; MS, notes added after the meeting]:**

- PSD is not the same as invertible.
- `R/06` doesn't yet report how close to singular the matrices come.
- Two reporting bugs, not yet fixed [SI, "Still open"]:
  - "raw" appears twice in the PSD tables (lines 500 and 674; visible in memo checks §7);
  - the worst eigenvalue is initialised at 0 (line 633), so a positive minimum is never reported.

## 4. Spurious factors from item frequencies alone (`R/10` pilot)

**Design** [OM, "`R/10`: can the item frequencies alone predict spurious factors?"; memo checks §6]:

- One true factor; 10 items; n = 1,000; 2, 3, 5 or 7 categories; loadings .5, .7 or .9.
- Six skew patterns: symmetric; same direction (mild, strong); opposite directions (mild, strong, very strong).
- 40 replications per combination (2,880 data sets), plus 480 data sets with two true factors.
- Factors counted by parallel analysis on the Pearson correlations, using the 95th percentile of random-data eigenvalues [@horn65-rationale].

**Results:**

- **A spurious second factor appeared in 11.5% of the one-factor data sets.** This happened only with items skewed in *opposite* directions, few categories (2–3, or 7 with long tails) and loadings of .7 or more. It never happened with symmetric items or items all skewed the same way.
- **The ceiling matrix R_max predicts it.** R_max is the matrix of r_max for every pair of items: the correlation matrix that perfectly one-dimensional data with these frequencies would produce, so it needs only the frequencies. How well each measure predicts a spurious factor (AUC):

  | Measure | AUC |
  |---|---|
  | Second eigenvalue of R_max | .957 (.985–1.00 within each loading level) |
  | Opposite-skew index | .940 |
  | Largest absolute skew | .887 |
  | Number of categories | .759 |

- **Spurious factors line up with R_max's second component** (median |cos| 1.00, n = 332); real ones don't (.26, n = 480).
  - Caveat: the real factors were built so as not to coincide with skew direction. A real dimension that does coincide can't be told apart [OM].
- **BES test.** For the BES agree–disagree items v25–v36 (`f01_1`–`f01_12`), the eigenvalues are 2.79, 1.95, 1.02 for R and 10.82, 0.33, 0.26 for R_max. So these marginals don't by themselves create a second factor.
  - Open question: are these the Evans–Heath–Lalljee scales? To confirm with Cees [OM].
- **Practical check it suggests:** compute R_max from the frequencies, and look at its second eigenvalue. This is decision **D6**: appendix, practitioner tool, or set aside [OM].

## 5. Does rescaling remove the spurious factors? (⚠ C7)

**Claims on record:**

- Scott told the 23 Oct meeting that uncorrected matrices fail in "less than 10%" of cases. That was wrong: uncorrected Pearson matrices never failed [OM; SI, correction 5].
- **Cees:** whether the corrected matrix stays invertible is "incredibly important". If it does, "there is no strong argument against" correcting [OM].
- **Cees's Option 1:** "It should also show that correcting the correlations for their mechanical errors would eliminate or diminish these biases." [CO]
- The 31 Oct memo: rescaled matrices failed only in deliberately adversarial simulated settings (§3) [OM].

**The 18–19 November checks** use the same design as §4.

*Split rescaling only* (rescaling check; 900 one-factor data sets): spurious factors fall from 15.3% with raw r to 5.7% with rescaled r, but 31.8% of the rescaled matrices are not PSD.

*Every rescaling, plus polychorics* (transforms check):

| One true factor, 900 data sets | raw | split | U3 | U1 | tight | polychoric |
|---|---|---|---|---|---|---|
| Spurious 2+ factors | .160 | .057 | .187 | .144 | .246 | .046 |
| Not PSD | .000 | .313 | .068 | .000 | .463 | .117 |
| RMSE vs the true latent correlations | .174 | .141 | .115 | .302 | .272 | .053 |
| *In the 7 conditions where raw r gives spurious factors in at least half the data sets:* spurious | .97 | .04 | .98 | .87 | .32 | .14 |
| … and not PSD | .00 | 1.00 | .29 | .00 | 1.00 | .61 |

- **With two true factors** (600 data sets), every method except `tight` found at least two. Exactly two were found by polychoric .985, split .958 and raw .900 (transforms check, part D).
- **Reading:**
  - Split rescaling removes the spurious factor exactly where raw r produces one. But in every one of those conditions the rescaled matrix is not a valid correlation matrix.
  - Polychorics do best overall, though they fail PSD in 61% of the hard conditions.
  - The 31 Oct reassurance (failures only in adversarial settings) therefore doesn't extend to opposite-skew, few-category item sets.
- **Status:** open, tabled. The 29 Nov session index records that the failure rates were restated precisely, the average reduction in spurious factors reported, and novelty hedged [SI, correction 8].
- **Caveat:** the simulations generate *normal* latent variables, which favours polychorics. They should be rerun with non-normal latents, following Grønneberg & Foldnes, before drawing conclusions about polychorics [FN; SI].

## 6. What the literature already says (details in `20261130_lit_literature-review.md`)

- **Difficulty factors.** Factor analysis of Pearson correlations among items of different difficulty produces "difficulty factors" (Ferguson 1941; Carroll 1945; Gorsuch 1983; none in master bib; not yet read). Carroll (1961) says constraints from marginals alter the rank of a correlation matrix [@carr61-nature, pp. 356–357] [FN].
- **Categorisation.** Bernstein & Teng (1989; not in master bib) found that categorised unidimensional items spuriously suggested more than one dimension, especially with differential categorisation [FN].
- **Pearson on Likert items distorts factor analysis.** This is known [NM]: Ferguson 1941; Flora & Curran [@flor04-empirical]; Garrido et al. [@garr13-new]. Van der Eijk & Rose [@eijk15-risky, p. 4] tie difficulty factors to skew varying strongly between items [OM].
- **The mirror image.** Marginal effects can also *hide* real dimensions. The polychoric remedy depends on latent marginals that can't be observed [@gron24-factor; FN].
- **Open question for novelty.** No source found so far reports that matrices of bound-rescaled correlations (φ/φ_max and its ordinal extensions) are often not valid when items are skewed in opposite directions [FN].
  - Not yet read: Davenport & El-Sanhurry [@dave91-phi]. Its abstract calls φ/φ_max nonrobust; the full text is now in `literature/`.
  - Also not yet read: Collins et al. (1986, Heywood cases with tetrachorics), Cureton [@cure59-note] and Guilford (1965).

## 7. Earlier plans and framing

- **From early 2025:** that correlation matrices "are not necessarily positive semi-definite", with eigenvalue-based correction as a procedure [FS]. Cees's note also listed "over-factoring and biased estimates of structural coefficients" as implications [LC, transcribing `memoP2.png`].
- **June 2026:** an illustrative example of a change in dimensionality, reusing the contrived item matrices from Cees & Rose's *Risky Business* [HW, Scott's item 3]. Whether the critique applies to all SEM with Likert data in political science was left open [HW].
- **October 2026:** Scott thought the factor-analysis/SEM angle "might be too much" for this paper. Cees argued for a narrower scope, with invertibility as the practical reassurance [MS; OM].
- **The coarseness of the scale** is a third reason correlations aren't comparable. Sign-less measures such as Cramér's V handle it, but they can't be used as inputs to factor analysis or SEM [PL; `20261130_infer_inference-simulation.md` §4].

## 8. Open points

**Scott's frontier question (2 December 2026).** Fix the number of true factors in the simulation. For each dataset, take the same raw Pearson correlation matrix `S₀` and item marginals, apply each candidate transformation separately, and compare how often each transformation retains spurious factors and how often its matrix is **singular**. The proposed frontier across transformations remains an open question.

Scott also distinguished a second experiment. The split adjustment keeps the sign, dividing a positive correlation by its upper bound and a negative correlation by the magnitude of its lower bound. Varying α in `(1 − α) S₀ + α S_split` traces the effect of the strength of this one adjustment.

For both experiments, record singularity separately from a negative eigenvalue. A symmetric matrix is singular if any eigenvalue is zero. A positive semidefinite matrix can be singular, and an indefinite matrix can be invertible. Positive definiteness guarantees invertibility. The November non-PSD rates therefore answer a different question from Scott's non-invertibility rates.

**Fixed-marginal comparison, 2 December 2026.** The [factor-recovery check](../R/checks/20261202_matrix_factor-recovery.R) simulates 1,000 datasets with 600 respondents and 12 three-category items. Every dataset has the same counts on each item (480/90/30 on six items, reversed on the other six) and the same ceiling matrix. One, two or three latent factors generate the responses. The factors use Gaussian or skewed components. Factor blocks either follow the split in item skew or span both kinds of items. Empirical cutpoints impose the exact counts. Parallel analysis compares the component eigenvalues against method-specific cutoffs from 200 independent column permutations. The November design used common Gaussian cutoffs, so the two studies' rates describe different experiments.

The table gives the percentage that both retained the generating factor count and produced a numerically positive-definite matrix. There were 200 one-factor datasets and 400 each with two and three factors. The fallback uses unsmoothed polychorics if numerically positive definite, otherwise raw Pearson. All matrices returned were numerically nonsingular at relative tolerance `1e-8`. The [saved results](../R/checks/20261202_matrix_factor-recovery_output.txt) separately report over-retention, under-retention, indefinite matrices, estimation failures and agreement with the generating loading space.

| Generating factors | Raw Pearson | Unsmoothed polychoric | Polychoric with Pearson fallback |
|---|---:|---:|---:|
| 1 | 1.5% | 38.5% | 38.5% |
| 2 | 67.5% | 70.75% | 71.75% |
| 3 | 30.5% | 19.25% | 22.75% |

The preferred method can change even at fixed factor count, latent family and observed marginals. With two skewed latent factors, raw Pearson and polychoric succeeded in 96 and 56 of 100 datasets when factor blocks followed item skew, and in 74 and 95 when the blocks crossed it. Marginals alone cannot distinguish these cases. These are deliberately lopsided items. The fallback is a candidate for testing, and D5–D6 remain open.

| Point | Status |
|---|---|
| D5: what framing B recommends (e.g. split rescaling plus a check of the smallest eigenvalue) | Open [OM] |
| D6: the R_max diagnostic as appendix, tool, or set aside | Open [OM] |
| ⚠ C7: whether rescaled matrices stay usable | Tabled |
| Rerun the factor-analysis comparison with non-normal latents | Open [FN; SI] |
| `R/06` reporting bugs (duplicate "raw"; worst eigenvalue initialised at 0) | Not fixed [SI] |
| How close to singular rescaled matrices come | Not reported by `R/06` |
| Read Davenport & El-Sanhurry (full text), Cureton, Collins et al., Guilford; page numbers for Bernstein & Teng | Open [FN; SI] |
| The *Risky Business* example | Not done; depends on D6 |

## 9. Sources

| Code | File | After this document |
|---|---|---|
| VP | `archive/2025_chatgpt/vcov_PSD.md` (+ `.html`) | Archived |
| PF | `archive/2025_chatgpt/PCA and FA PSD requirement.md` | Archived |
| CA | `archive/absorbed/20250821_theory_consolidated-analysis.qmd` (PSD chapter) | Archived |
| FS | `archive/absorbed/20250228_plan_meeting-summary.md` | Archived |
| LC | `archive/2025_chatgpt/LLMconvos.md` | Archived |
| RD | `paper/Rough draft text CvdE v3.docx` (Cees) | Unchanged |
| CO | `CvdE to SM - Options from discussion 27-10-20205.docx` (Cees, 11 Nov 2026) | Unchanged |
| NM | `correspondence/20261020_lit_novelty-memo.md` | Stays (correspondence) |
| OM | `correspondence/20261031_plan_memo-to-cees.qmd` | Stays (correspondence) |
| MS | `archive/absorbed/20261023_plan_meeting-summary.md` | Archived |
| HW | `archive/absorbed/20260618_plan_meeting-homework.md` | Archived |
| PL | `archive/absorbed/20260623_plan_plain-language-bank.md` | Archived |
| FN | `archive/absorbed/20261119_lit_fa-categorization.md` | Archived; the literature document carries its content |
| SI | `archive/absorbed/20261129_session_index-directory-review.md` | Archived; the project log carries its content |

**Check scripts:**

- `R/checks/20261030_multi_memo-checks` (§6, §7);
- `R/checks/20261118_matrix_fa-rescaling`;
- `R/checks/20261119_matrix_fa-transforms`;
- `R/checks/20261130_matrix_pairwise-psd` (new);
- `R/06_correlation_adjustment.R`;
- `R/10_fa_ceiling_diagnostic_pilot.R`.
