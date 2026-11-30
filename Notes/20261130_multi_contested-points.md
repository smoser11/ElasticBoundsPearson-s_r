# Contested points

*Consolidated 30 November 2026.* The project's notes from 2025–26 contradict each other in fourteen places. This is the register of those contradictions. It was §10 of the overlap map (`archive/absorbed/20261129_repo_overlap-map.md`) and was moved here on 30 November 2026, because the current documents cite it.

**Status.** All fourteen are tabled (decision of 30 Nov 2026). Resolving them is part of the research, so each current document that touches a point gives both sides and leaves it open.

**Conventions.**

- The other documents mark a contested point as **⚠ C*n***.
- [Code] cites a source; the codes are listed in §2.
- Paths are given from the repository root.

---

## 1. The register

| # | Topic | Earlier claim | Later claim | Discussed in |
|---|---|---|---|---|
| C1 | Can the lower (countermonotone) bound always be reached for discrete data? | No, often not: [BF], [OVC], [UT], [CA] §5.2 and §7 | Yes, always; the Fréchet–Hoeffding lower bound fails only with three or more variables: [NM] | Theory §2.6 |
| C2 | What causes the bounds to be asymmetric? | A skewed marginal: [UT] §5.3, [CR] Gap (c), the manuscript's "Strict Asymmetry" corollary (as quoted in [NM]) | The relative *direction* of the two skews: [NM], [OM], [SN] | Theory §4.3 |
| C3 | Can you predict which bound is tighter? | "Coin flip"; unpredictable from univariate marginal properties: [VM] (Mar 2026) | Correlates .94 with −s₁s₂; the sign matches in 83% of pairs (96% when \|s₁s₂\| > .1): [NM], [OM]. These can both hold (an even split overall, predictable pair by pair), but the "unpredictable" wording conflicts | Theory §4.3; BES audit §6 |
| C4 | Entropy and asymmetry | Lower entropy, more asymmetric bounds: [UT] | Entropy says almost nothing about the direction of asymmetry: [VM] | Theory §4.4 |
| C5 | What drives shrinkage? | Difference in means and skew, not kurtosis: [HW]. Kurtosis is the strongest predictor: Cees's September memo (as reported in [NM]). Variance matters for the range: [PO] | Mean and SD differences can't matter in themselves; shape (each item's own skew) does: [NM], [OM] | BES audit §4.5; Inference §6.4 |
| C6 | Is the theory new? | "This paper provides all four": [CR] (Apr 2026) | "None of these results is new": [NM] (Oct 2026), accepted at the 23 Oct meeting | Literature §9 |
| C7 | Do rescaled correlation matrices stay valid? | Scott said at the 23 Oct meeting that uncorrected matrices fail in "less than 10%" of cases (corrected in [OM]). Rescaled matrices fail only in adversarial settings (7.7–19.3%): [OM], which also reports Cees's view that if corrected matrices stay invertible "there is no strong argument against" correcting. Correcting removes the factor-analysis biases: [CO] | Split-rescaled matrices are not PSD in 31% of one-factor data sets, and in 100% of the conditions where raw r gives spurious factors: the FA checks of 18–19 Nov [FR; FT] and [FN] | Matrices §5 and §8 |
| C8 | ANES moral-issue alignment | About 85% of the 2004–2016 decline is the falling ceiling: [OM], [MS] | Overstated; it explains a dip, and relative alignment was flat: [AM], [SI] | Trends §3.3 and §8 |
| C9 | Sullivan et al. (1978) | Over-time data on the Vietnam war: [MS] | A 1976 split-ballot experiment: [OM], [SI] | Trends §2 and §8 |
| C10 | Citation for the rearrangement result | "Witt 1967", "Witt 1968" (with a ChatGPT-supplied full reference), "Whitt 1978": the 2025 chats (`archive/2025_chatgpt/`) | "Whitt 1976": [NM], [CA]; the master bib has `whit76-bivariate`. The Witt 1968 reference is unverified | Theory §5 |
| C11 | Year of Tchen's paper | 1976: [CR] | The master bib has `tche80-inequalities` (1980), with the same title | Literature §1 and §10 |
| C12 | BES year | "British Election Study 2024": [DS] | BES 2019: [NM], [OM], the pipeline | BES audit §1 |
| C13 | The comonotone table | m_{i,j} = min(n_{X=i}, n_{Y=j}) for all cells: [MP] (inconsistent with the margins) | Differences of min{F_X, F_Y}: [CA] §2, [BF] | Theory §3.6 |
| C14 | Year of Shojima's paper | "Shojima (2024)": [NM], [MS], and the original filename of [SN] (`LitNotes_Shojima2024.md`) | "Shojima (2025)" (print; online Aug 2024): the body of [SN], [OM] and its bib | Literature §10 |

**"Discussed in"** names the current document and section.

- Theory: `20261130_theory_bounds.md`
- BES audit: `20261130_shrink_bes-audit.md`
- Inference: `20261130_infer_inference-simulation.md`
- Matrices: `20261130_matrix_factor-analysis.md`
- Trends: `20261130_trends_mechanical-substantive.md`
- Literature: `20261130_lit_literature-review.md`

## 2. Sources

| Code | File |
|---|---|
| AM | `R/checks/20261118_trends_anes-moral_output.txt` (the ANES moral-issue check) |
| BF | `archive/2025_chatgpt/BFbounds.md` |
| CA | `archive/absorbed/20250821_theory_consolidated-analysis.qmd` (the 2025 consolidated analysis; its older Markdown version is in `archive/superseded/`) |
| CO | `Notes/CvdE to SM - Options from discussion 27-10-20205.docx` (Cees's options memo, 11 Nov 2026) |
| CR | `archive/ai_reviews/20260429_lit_ai-review-consensus.docx` (the Consensus literature review; AI-generated, not checked) |
| DS | `Notes/determinants of shrinkage - beta regressions.docx` (Cees's draft section) |
| FN | `archive/absorbed/20261119_lit_fa-categorization.md` |
| FR | `R/checks/20261118_matrix_fa-rescaling.R` |
| FT | `R/checks/20261119_matrix_fa-transforms.R` |
| HW | `archive/absorbed/20260618_plan_meeting-homework.md` (the June 2026 homework) |
| MP | `archive/2025_chatgpt/Math Proof GPT - Whitt 1976 Paper.md` |
| MS | `archive/absorbed/20261023_plan_meeting-summary.md` (the 23 Oct summary notes) |
| NM | `correspondence/20261020_lit_novelty-memo.md` (the novelty memo) |
| OM | `correspondence/20261031_plan_memo-to-cees.qmd` (the 31 Oct memo) |
| OVC | `archive/2025_chatgpt/Ordinal Variables and Correlation.md` |
| PO | `archive/2025_chatgpt/Proofs-OrdinalVariables.md` |
| SI | `archive/absorbed/20261129_session_index-directory-review.md` (the 29 Nov session index) |
| SN | `archive/absorbed/20261020_lit_shojima-2025.md` (the Shojima note) |
| UT | `archive/2025_chatgpt/untitled text 28.txt` |
| VM | `archive/absorbed/20260322_plan_voice-memo-draft-v4b.txt` (March 2026; formerly `paper/Cees Paper notes..txt`) |
