# Overlap map: notes, memos and literature reviews

Prepared 29 November 2026 as input to a consolidation plan. Nothing in the repository was edited, moved or deleted to produce it.

## How to read this

**Scope.** Every notes, memo and literature-review file in the inventory: `Notes/`, the planning notes and literature review in `paper/`, the planning documents in `R/_archive/`, the archive READMEs in `old_papers/`, and `tools/zotero_pdf/`. Manuscript drafts (`paper/ElasticBounds-r_v*`, `old_papers/*.qmd`) are out of scope.

**Local-only files.** Files in `Meetings/` and the local `Notes/Ordinal Data & Association Methods.csv` are gitignored. They are listed by name but **not quoted**, because this file sits in a tracked folder of a public repository. There are two exceptions: the CSV's list of references, which is bibliographic only, and one technical sentence from `Final Improved Response- Structured Paper Outline.md`, quoted while it was still in `paper/`. You moved that file to `Meetings/` on 30 Nov 2026.

**Classes.** Each file is classified separately for each strand it covers:

- **Exact duplicate:** byte-identical to another file (checked by MD5).
- **Superseded:** an earlier version of another file; the newer file is named.
- **Partial overlap:** shares content with other files, which are named. Any unique passages are still quoted.
- **Unique:** the content for this strand appears in no other note.

**Method.**

- *Line overlap.* Every file was converted to plain text. Lines of 50 or more characters were normalised (markup removed, case and whitespace folded). "*n* of *m* lines" means *n* of the file's *m* such lines also occur in the other file.
- *Paraphrase.* Overlap in paraphrase was judged by reading.
- *Unique passages.* Each quoted passage was checked by searching every other note for its distinctive wording or numbers. Quotes are verbatim, apart from line breaks and runs of spaces, which are collapsed.
- *Published works.* Quotes from published works that appear inside the notes are not reproduced; the notes' own claims are quoted instead.

**Renders.** Rendered copies (PDF, Word or HTML made from a Markdown or Quarto source) are listed once in §0 and otherwise treated as their source.

**Related sections.** Claims that contradict each other across files are collected in §10. References that appear in only one file are in §11.

---

## 0. Version families (all strands)

### Exact duplicates

| Files | Evidence |
|---|---|
| `Notes/Ordinal Variables Pearson Correlation.md` = `Notes/Ordinal Variables and PearsonsR.md` | Byte-identical |
| `Notes/20250228_Summarize Voice Memo Discussion.md` = `…Discussion.Rmd` | Byte-identical |
| `Notes/LLMconvos.md` = `Notes/LLMconvos.Rmd` | Byte-identical |
| `Meetings/Voice 054CvdE_transcriptV3.txt` = `Meetings/Voice 054_transcriptV3.txt` | Byte-identical (local only) |
| `Meetings/Voice 055CvdE_transcriptV3.txt` = `Meetings/Voice 055_transcriptV3.txt` | Byte-identical (local only) |
| `Meetings/Voice 260618_121010_sdCees.txt` + `Meetings/Voice 260618_133808_sdCees.txt` | Together byte-identical to `Meetings/Voice 260618_sdCees.txt` (part 1, a newline, then part 2). The two PREMIUM parts are likewise contained in `Voice 260618_sdCees_PREMIUM.txt` (sampled check) |

### Renders of the same source

| Source | Render(s) | Note |
|---|---|---|
| `Notes/20260618_Homework_Scott_Cees_ElasticBounds.md` | `.pdf` | |
| `Notes/20261020_Memo_Scott_Cees_ElasticBounds_Novelty.md` | `.pdf` | |
| `Notes/20261030_Memo_Scott_Cees_Meeting20261023.qmd` | `.docx`, `.pdf` | |
| `Notes/20261030_Memo_Scott_Cees_Meeting20261031.qmd` | `.docx`, `.pdf` | |
| `Notes/Extremal Pearson Correlation … Consolidated Analysis.qmd` | `Notes/Extremal-Pearson-…-Consolidated-Analysis.pdf`; `old_papers/notes_render_archive/` (.html, .tex) | The 3-page PDF stops at §5, so it is **not** a full render of the current .qmd |
| `Notes/vcov_PSD.md` | `Notes/vcov_PSD.html` | |
| `paper/elastic_bounds_lit_review.docx` | `.pdf` | |
| `paper/Min-Max of r - New Introduction v2.docx` | `.pdf`; `old_papers/legacy_unique/paper/…v2.rtf` | |
| `paper/Tables 1 and 2.docx` | `.pdf` | |

### Superseded versions

| Older | Newer | Evidence |
|---|---|---|
| `Notes/witt1967.md` | `Notes/Math Proof GPT - Whitt 1976 Paper.md` | 208 of its 209 lines are in the newer file, which continues the same conversation |
| `Notes/Extremal … Consolidated Analysis.md` | `Notes/Extremal … Consolidated Analysis.qmd` | 42 of 43 lines; the .qmd adds a symmetry section and a PSD/PCA/FA/SEM chapter |
| `paper/FromContingencyTables2Correlation.md` | `paper/FromContingencyTables2Correlation_v1.md` | 56 of 59 lines; v1 adds Scott's notes |
| `Notes/20261030_Memo_Scott_Cees_Meeting20261023.qmd` | `Notes/20261030_Memo_Scott_Cees_Meeting20261031.qmd` | 166 of 207 lines; the 31 Oct version drops the recording-minute references and adds a section on where each number comes from |
| `paper/CeesPaperNotes.txt` | `paper/Cees Paper notes..txt` | Same voice memo on draft v4b; the newer file is a fuller transcription and adds pasted Claude Code findings |
| `Notes/Chimera1.md`, `Notes/Cheemera v1.1 - Pearson Correlation Analysis Implications.md`, `Notes/Cheemera v1.1 - Cees_ Pearson Correlation Analysis Implications.md` | No clear newest | Near-duplicates (93–99% shared lines). They differ only in maths formatting and one citation ("Witt 1968" vs "Whitt 1978"). The `Cees_` file was edited most recently (git, 2026-06-20) but keeps the "Witt 1968" citation |
| `Meetings/…/drafts_for_Cees_email_and_text_blocks.md`, Blocks 5–7 | Block 7 | The file itself says later drafts supersede earlier ones (local only) |
| `Meetings/20250715_research.txt`, `…_research_v3.txt` | — | Excerpts of `20250715.txt` and `20250715_v3.txt` (local only) |
| `Meetings/Voice 046_*` (4 transcriptions), `047`, `054`, `055`, `060`, `260618`, `260707`, `261023` | Latest transcription of each (V3, or PREMIUM where present) | Successive transcriptions of the same recordings (local only, not compared in detail) |

### Large containment between different files

| File | Contained in | Share |
|---|---|---|
| `Notes/Math Proof GPT - Whitt 1976 Paper.md` | `Notes/Ordinal Variables and Correlation.md` | 380 of 642 lines (59%) |
| `Notes/BFbounds.md` | `Notes/Ordinal Variables and Correlation.md` | 135 of 268 lines (50%) |
| `Notes/20250228_Summarize Voice Memo Discussion.md` | `Notes/Ordinal Variables Pearson Correlation.md` | 26 of 32 lines (81%) |
| `Notes/Chimera1.md` (and Cheemera variants) | `Notes/Ordinal Variables and Correlation.md` | about 34% |
| `Notes/Ordinal Variables Pearson Correlation.md` | `Notes/Ordinal Variables and Correlation.md` | 56 of 159 lines (35%) |
| `Notes/20261118_FA_rescaling_check.R` | `Notes/20261119_FA_transform_comparison.R` | 21 of 40 lines (shared simulation design) |
| `R/_archive/ordinal_correlation_analysis/r_project_reorganization_fileStructure.md` | `R/_archive/r_code_reorganization_notes.md` | 22 of 80 lines; same opening |
| `memoP1.png`, `memoP2.png` (Cees's note) | `Notes/LLMconvos.md` | The typed text and the handwritten additions are transcribed in LLMconvos |

---

## 1. Theory: constructing r_min and r_max

| File | Class | Overlaps / newer version |
|---|---|---|
| `Notes/Math Proof GPT - Whitt 1976 Paper.md` | Partial overlap | 59% of its lines are re-pasted in `Ordinal Variables and Correlation.md`; contains all of `witt1967.md` |
| `Notes/witt1967.md` | Superseded | → `Math Proof GPT - Whitt 1976 Paper.md` |
| `Notes/Ordinal Variables and Correlation.md` | Partial overlap | Re-pastes most of Math Proof GPT and half of BFbounds; shares about a third of the Cheemera family and of `Ordinal Variables Pearson Correlation.md` |
| `Notes/BFbounds.md` | Partial overlap | Half its lines are in `Ordinal Variables and Correlation.md` |
| `Notes/Proofs-OrdinalVariables.md` | Partial overlap | Spearman propositions overlap `Ordinal Variables and Correlation.md` and `Ordinal Variables Pearson Correlation.md`; its R code and later answers are its own |
| `Notes/Ordinal Variables Pearson Correlation.md` (+ identical `…and PearsonsR.md`) | Exact duplicate pair; partial overlap | Opens with the pasted 20250228 summary; 35% of lines in `Ordinal Variables and Correlation.md` |
| `Notes/Chimera1.md` and the two Cheemera files | Superseded versions of each other (§0) | 2×2 examples; about a third also in `Ordinal Variables and Correlation.md` |
| `Notes/untitled text 28.txt` | Partial overlap | Prose restatement of the chats; same structure as the "Theoretical Framework" of `paper/FromContingencyTables2Correlation_v1.md` |
| `Notes/Extremal … Consolidated Analysis.md` | Superseded | → the .qmd |
| `Notes/Extremal … Consolidated Analysis.qmd` | Partial overlap | Synthesis that cites Proofs, Ordinal Variables and Correlation, BFbounds, Math Proof GPT and the Cees r_min note. The symmetry conditions are its own |
| `paper/Tables 1 and 2.docx` | Unique | Worked example |
| `Notes/LitNotes_Shojima2024.md` | Partial overlap | The proof-gap counterexample is also in the 31 Oct memo (footnote 3) and `20261030_Memo_checks.R` §3; the dual formula is also in `20261020_dual_elasticity_check.R` |
| `Notes/20261020_dual_elasticity_check.R` + `_output.txt` | Partial overlap | Every result is restated in `LitNotes_Shojima2024.md` |
| `Notes/20261020_Memo_Scott_Cees_ElasticBounds_Novelty.md` | Partial overlap | The Wasserstein formulas also appear in the 23 Oct summary, both 30/31 Oct memos, `LitNotes_Shojima2024.md` and `20261030_Memo_checks.R` §2 |
| `R/_archive/correlation-bounds-readme.md` | Partial overlap | Describes the same sorting construction for the early R functions |

**Unique passages**

- `Notes/Math Proof GPT - Whitt 1976 Paper.md` (and its partial copy `witt1967.md`)
  - “$$r_{\max} = \frac{\min(n_{X=1}, n_{Y=1}) N - n_{X=1} n_{Y=1}}{\sqrt{n_{X=1} n_{X=0} n_{Y=1} n_{Y=0}}}$$” — closed form for two binary items.
  - “Using the optimal assignment $m_{i,j} = \min(n_{X=i}, n_{Y=j})$, this simplifies to:” — **check before reuse**: as written, this allocation does not respect the margins. Two 50/50 binary items with N = 10 would be given 20 observations (see §10, C13).
- `Notes/Ordinal Variables and Correlation.md`
  - “For equal-probability rankings, simplified closed-form formulas explicitly show dependence only on $K_X$ and $K_Y$, clearly illustrating the theoretical maximum and minimum attainable correlations.”
  - “The lower bound may not always be attainable due to mismatched counts, but the construction described above provides the theoretical minimal sum, achieving or approaching the theoretical lower bound as closely as the marginals allow.” (see §10, C1)
- `Notes/BFbounds.md`
  - “**Result:** Upper Fréchet–Hoeffding bounds reliably attainable; lower bounds often not, causing the observed asymmetry.” (see §10, C1)
- `Notes/Proofs-OrdinalVariables.md`
  - “my best guess is that the standard term is "countermonotonic" rather than "anti-comonotonic."”
- `Notes/Ordinal Variables Pearson Correlation.md`
  - “**Proposition (Maximum Spearman Rank Correlation Under Fixed Marginals).**”
- `Notes/Chimera1.md` (same in both Cheemera files)
  - “Based on your description, I'll first list out the sentences that can be construed from the provided content, and then I'll use these to construct beliefs for the Cheemera belief set.”
- `Notes/untitled text 28.txt`
  - “**Lower Bound (countermonotonic):** Often not achievable in practice due to structural constraints like ties or discrete probability masses, making it impossible to perfectly align cumulative marginals inversely.” (see §10, C1)
- `Notes/Extremal Pearson Correlation for Ordinal Variables- Consolidated Analysis.qmd`
  - “**Necessary and sufficient** that **one** marginal (say $Y$) has (i) **palindromic mass symmetry** $p_Y(k)=p_Y(K_Y-1-k)$ and (ii) **antisymmetric scoring** $s_Y(k)+s_Y(K_Y-1-k)=\text{const}$ (true for any affine map of $0{:}(K_Y-1)$).”
  - “This condition is **independent of $K_X$ vs $K_Y$**.”
- `paper/Tables 1 and 2.docx`
  - “Table 1 Determining minimum and maximum attainable values of correlation between two ordered categorical variables X and Y given their marginal distributions.” — X = (6, 3, 2, 1), Y = (3, 5, 2, 2).
  - “rmax= 0.87831”
  - “One arbitrarily distributed variable, and one with same distribution inversed”
- `Notes/LitNotes_Shojima2024.md`
  - “The NWCR is optimal for "Monge" cost matrices (Hoffman 1963).”
  - “In words, the shadow price of a cut-point is the other item's score at that cut-point.”
  - “**Reinterpret his "difference in means is a good indicator".** In a binomial family the mean fixes the skew, and r is unchanged by shifting a variable, so the mean only acts as a stand-in for shape.”
- `Notes/20261020_Memo_Scott_Cees_ElasticBounds_Novelty.md`
  - “And the claim that r_min "may not equal FH lower in discrete settings" is false: sorting one variable up and the other down always reaches the lower bound, for discrete and continuous marginals alike. The Fréchet–Hoeffding lower bound fails only with three or more variables.” (see §10, C1)

---

## 2. Asymmetry of the bounds (|r_min| vs r_max)

| File | Class | Overlaps / newer version |
|---|---|---|
| `Notes/Cees- r_min MAGNITUDE   Asymmetry in Pearson Correlation.md` | Partial overlap | Its r values and symmetry condition are carried into the Extremal .qmd §5.3–5.4; the raw counts are only here |
| `Notes/Extremal … Consolidated Analysis.qmd` | Partial overlap | See strand 1 |
| `Notes/untitled text 28.txt` (§5) | Partial overlap | Same claims as the chats, in prose |
| `Notes/distribution_families_and_asymmetry.md` | Unique | The idea of a total-variation asymmetry measure also appears in Proofs |
| `Notes/Proofs-OrdinalVariables.md` | Partial overlap | Asymmetry measures |
| `Notes/20261020_continuous_bounds_examples.R` + `_output.txt` | Partial overlap | All three results are reported in the Novelty memo |
| `Notes/20261118_bounds_shape_examples.R` + `_output.txt` | Partial overlap | Example 2 (−.556) is also in the Novelty memo, the 31 Oct memo and the memo checks; examples 3–6 are only here |
| `Notes/20261020_Memo_Scott_Cees_ElasticBounds_Novelty.md` | Partial overlap | The skew-direction rule and the .94 figure are also in the 31 Oct memo and `LitNotes_Shojima2024.md` |
| `Notes/20261030_Memo_…20261031.qmd` (+ the 30 Oct version) | Partial overlap | Section on why the two bounds have different drivers; the same argument is in the 23 Oct summary's post-meeting notes |
| `Notes/20261023_Meeting_Summary_Homework_Scott_Cees.md` (post-meeting notes) | Partial overlap | Restated in more detail in the 31 Oct memo |
| `paper/Cees Paper notes..txt` | Unique | Findings 1 and 2 |
| `R/_archive/ordinal_correlation_analysis/output/research_summary.txt` | Partial overlap | The same "75.5%" line appears as sample output in `r_project_reorganization_fileStructure.md` |
| `Notes/LitNotes_Shojima2024.md` | Partial overlap | Positions the skew rule against Shojima |
| `paper/elastic_bounds_lit_review.docx` | Partial overlap | Claims a skewed-marginal proof as a contribution (see §10, C2) |

**Unique passages**

- `Notes/Cees- r_min MAGNITUDE   Asymmetry in Pearson Correlation.md`
  - “Here are the values of countsX: 641, 1648,  806,  306 (so, four categorys, with the sample size of 3401.”
  - “Continuing this example, Here are the values of countsY:  66,  820,  750, 1223,  542.”
- `Notes/distribution_families_and_asymmetry.md`
  - “The TV distance first increases as phase grows from 0, reaches a maximum around phase = 0.5, then decreases back toward 0 as phase approaches 1.”
  - “The degree of this deviation relates directly to the amount of asymmetry”
- `Notes/Proofs-OrdinalVariables.md`
  - “a useful measure is the $L^1$ distance between the marginal distribution $p_Y$ and its reflected version $p_Y^*$, i.e., the total variation distance (up to a factor of 1/2).”
- `Notes/20261118_bounds_shape_examples_output.txt`
  - “3. Both more skewed, same direction                        X = (0.8,0.15,0.05)  Y = (0.8,0.15,0.05)  r_min -0.217  r_max 1.000”
  - “6. Both symmetric, different peakedness (no skew)          X = (0.333333333333333,0.333333333333333,0.333333333333333)  Y = (0.1,0.8,0.1)  r_min -0.548  r_max 0.548”
- `Notes/20261020_Memo_Scott_Cees_ElasticBounds_Novelty.md`
  - “What matters is the relative *direction* of the two skews: two identically right-skewed items have r_max = 1 > |r_min|.” (see §10, C2)
- `Notes/20261030_Memo_Scott_Cees_Meeting20261031.qmd` (also in the 30 Oct version)
  - “The sign of the asymmetry matches the sign of that product in 83% of pairs, and in 96% where the product exceeds .1 in absolute value (checks §2).” (see §10, C3)
- `paper/Cees Paper notes..txt`
  - “Figure 7 is the most surprising result: the BES asymmetry distribution is perfectly symmetric around zero — 50.0% of pairs each way.”
  - “It's that the direction of asymmetry is essentially unpredictable from univariate marginal properties.” (see §10, C3)
- `Notes/untitled text 28.txt`
  - “As entropy decreases, indicating greater skewness or concentration in probability masses, the bounds on correlations typically become more asymmetric.” (see §10, C4)
- `R/_archive/ordinal_correlation_analysis/output/research_summary.txt`
  - “2. Bounds asymmetry: 75.5% of pairs show asymmetric bounds”

---

## 3. Shrinkage and constraint measures (C1–C4) and what drives them

| File | Class | Overlaps / newer version |
|---|---|---|
| `Notes/memo to Scott about betareg analyses.docx` | Unique | Companion to the draft section below |
| `Notes/determinants of shrinkage - beta regressions.docx` | Partial overlap | Its descriptives (.516, .991, .885, .060) are restated in the Novelty memo |
| `Notes/20261020_Memo_Scott_Cees_ElasticBounds_Novelty.md` (beta-regression section) | Partial overlap | The Wasserstein formulas appear elsewhere; the skew correlations are only here |
| `Notes/20261030_Memo_checks.R` + `_output.txt` (§1–2) | Partial overlap | Recomputes the memo numbers |
| `Notes/20261030_Memo_…20261031.qmd` ("Two facts that frame all three") | Partial overlap | Also in the 30 Oct version |
| `Notes/20261023_Meeting_Summary_Homework_Scott_Cees.md` (item 5) | Partial overlap | Developed further in the 31 Oct memo |
| `Notes/20260618_Homework_Scott_Cees_ElasticBounds.md` (Cees item 1) | Partial overlap | Summarises Cees's analysis; contradicted later (see §10, C5) |
| `paper/Tables 1 and 2.docx` | Partial overlap | Defines C1 and C2 as the manuscript does |
| `paper/Cees Paper notes..txt` | Unique | Findings 2–3 |
| `paper/PlainLanguageExplanations.md` (Axis 1) | Partial overlap | Explanatory |
| `R/_archive/ordinal_correlation_analysis/output/research_summary.txt` | Partial overlap | The same summary template appears in the "From Working Code" PDF |
| `paper/Min-Max of r - New Introduction v2.docx` | Partial overlap | States the "constrained correlations" problem in general terms |

**Unique passages**

- `Notes/memo to Scott about betareg analyses.docx`
  - “C4 = (1 – rmax) iff r>0”
  - “In the absence of clear and convincing reasons to prefer one of these 4 measures over the others, I conducted 4 series of analyses, one for each of these measures as DV.”
- `Notes/determinants of shrinkage - beta regressions.docx`
  - “This expresses on a 0-1 scale the proportion of the -1 to +1 range that is covered by the interval between rmin and rmax.”
  - “We expect that whether the pair of variables is square or rectangular has no systematic effect on the extent of shrinkage of rmax and rmin, while the size of their combined categories has a positive effect on it”
- `Notes/20261020_Memo_Scott_Cees_ElasticBounds_Novelty.md`
  - “In BES, s₁² + s₂² correlates −.83 with C1, against −.63 for |s₁ − s₂| and −.67 for the kurtosis difference.”
  - “It calls C1 "shrinkage s", but a higher C1 means *less* shrinkage; "range coverage" would be clearer.”
- `Notes/20261030_Memo_Scott_Cees_Meeting20261031.qmd` (also in the 30 Oct version)
  - “only 2.1% of pairs use more than half their bound.”
- `Notes/20260618_Homework_Scott_Cees_ElasticBounds.md`
  - “range width is explained mainly by the difference in means and difference in skew between the two marginals, not by kurtosis” (see §10, C5)
- `paper/Cees Paper notes..txt`
  - “Figure 5a shows a clean, monotone, concave relationship: higher H̄ → higher C₁.”
  - “At K=11, almost everything is above 0.9.”
- `R/_archive/ordinal_correlation_analysis/output/research_summary.txt`
  - “1. Theoretical bounds range: [-0.885, 0.885] on average”
- `paper/PlainLanguageExplanations.md`
  - “The project currently only has machinery for the first two.”

---

## 4. Inference: permutation tests vs the t-test

| File | Class | Overlaps / newer version |
|---|---|---|
| `Notes/Proofs-OrdinalVariables.md` | Partial overlap | The permutation-distribution code was later rewritten in the R pipeline; the "null interval" reading is only here |
| `Notes/PermutationDist_ordinalR.pdf` | Unique | Figure only; no text claims |
| `Notes/20261020_ttest_permutation_check.R` + `_output.txt` | Partial overlap | The Part B table is reproduced in the Novelty memo; Part A is only here |
| `Notes/20261020_Memo_Scott_Cees_ElasticBounds_Novelty.md` (Hypothesis Testing) | Partial overlap | Carried into the 31 Oct memo homework and the 20 Oct session index |
| `Meetings/Final Improved Response- Structured Paper Outline.md` (technical part, §II) | Unique | |
| `paper/FromContingencyTables2Correlation_v1.md` | Partial overlap | Outline only |
| `paper/PlainLanguageExplanations.md` (Percentile-in-the-feasible-polytope) | Unique | |
| `paper/elastic_bounds_lit_review.docx` (Gap 2) | Partial overlap | |
| `Notes/20260618_Homework_Scott_Cees_ElasticBounds.md` (Scott item 4) | Partial overlap | |
| `Notes/LLMconvos.md` / `memoP2.png` (Cees's question) | Partial overlap | The image text is transcribed in LLMconvos |

**Unique passages**

- `Notes/Proofs-OrdinalVariables.md`
  - “It is not a CI in the traditional sense (for a parameter) but rather a **null interval**.”
- `Notes/20261020_ttest_permutation_check_output.txt`
  - “n =   50: opposite skew 0.0524 | same skew 0.0522” — Part A: Type I error with the marginals sampled each time.
- `Notes/20261020_Memo_Scott_Cees_ElasticBounds_Novelty.md`
  - “tight bounds don't manufacture significance; they split the error unevenly and cap power in one direction.”
  - “its mean is exactly 0 and its SD exactly 1/√(n − 1).”
- `Meetings/Final Improved Response- Structured Paper Outline.md`
  - “Conducted permutation/randomization tests comparing t-test results and found empirical divergences in <1% of cases using BES data.”
- `paper/PlainLanguageExplanations.md`
  - “build the *entire* distribution of r over every table consistent with some conditioning scheme, and ask what percentile r_obs falls at within that distribution.”
- `paper/elastic_bounds_lit_review.docx`
  - “Neither addresses the fact that for ordinal variables, the permutation null distribution is itself confined to [r_min, r_max].”
- `Notes/LLMconvos.md` (transcribing Cees's note, `memoP2.png`)
  - “Could we arrive at a probability distribution of r over its min-max interval, given the marginal distributions of the two variables?”

---

## 5. Simulation design

| File | Class | Overlaps / newer version |
|---|---|---|
| `Notes/20260618_Homework_Scott_Cees_ElasticBounds.md` (Scott item 1) | Unique | Design specification |
| `Notes/Proofs-OrdinalVariables.md` | Partial overlap | Monte Carlo over numbers of categories and marginals; the largest-range scan is only here |
| `paper/PlainLanguageExplanations.md` | Partial overlap | Two versions of "every table" (they link to `R/02a`/`02c`) |
| `Notes/distribution_families_and_asymmetry.md` | Partial overlap | Families used to move Y away from uniform |
| `Notes/20261023_Meeting_Summary_Homework_Scott_Cees.md` and the 31 Oct memo (earlier-homework tables) | Partial overlap | Comparing the two ways of simulating tables is "On hold" in both |
| `Notes/LitNotes_Shojima2024.md` (item 3) | Partial overlap | Dirichlet vs binomial marginals |
| `paper/Cees Paper notes..txt` (Finding 3) | See strand 3 | |
| `memoP1.png` / `memoP2.png` (via `Notes/LLMconvos.md`) | Partial overlap | Category formats to compare |

**Unique passages**

- `Notes/20260618_Homework_Scott_Cees_ElasticBounds.md`
  - “broaden the marginal shapes tested beyond normal/uniform to include bipolar, tripolar, and embedded-zero distributions.”
  - “The chi-squared approach was explicitly discussed and rejected — do not pursue it.”
- `Notes/Proofs-OrdinalVariables.md`
  - “the largest range of Pearson’s $r$ (i.e. the difference between the theoretical maximum $r_{\max}$ and minimum $r_{\min}$) is typically achieved when both $X$ and $Y$ have nearly uniform marginal distributions.” (see §10, C5 for its "variance matters" reasoning)

---

## 6. Correlation matrices, rescaling and factor analysis

| File | Class | Overlaps / newer version |
|---|---|---|
| `Notes/20250228_Summarize Voice Memo Discussion.md` | Partial overlap | 81% of its lines are pasted into `Ordinal Variables Pearson Correlation.md` |
| `Notes/vcov_PSD.md` | Partial overlap | Restated in the Extremal .qmd chapter "Positive Semi-Definiteness in Covariance Matrices" |
| `Notes/PCA and FA PSD requirement.md` | Partial overlap | Same chapter; Higham's method appears in both |
| `Notes/Extremal … Consolidated Analysis.qmd` (PSD chapter) | Partial overlap | Synthesis of the two notes above |
| `paper/Rough draft text CvdE v3.docx` | Partial overlap | Its introduction was later rewritten in `Min-Max of r - New Introduction v2.docx`; its statements about PSD are its own |
| `paper/Min-Max of r - New Introduction v2.docx` | Partial overlap | Mentions PCA, FA and SEM consequences in general terms |
| `Notes/LLMconvos.md` / `memoP2.png` | Partial overlap | "over-factoring" also appears in the FromContingency outlines and in Final Improved Response |
| `Notes/20261020_Memo_…_Novelty.md` (prior-art table) | Partial overlap | |
| `Notes/20261023_Meeting_Summary_Homework_Scott_Cees.md` (item 7 and notes) | Partial overlap | Corrected and expanded in the 31 Oct memo, section "Invertibility: correcting what I said" |
| `Notes/20261030_Memo_…20261031.qmd` (R/10 and invertibility sections) | Partial overlap | The ρ* PSD rates are summarised in `LitNotes_Shojima2024.md` item 5; the exact percentages and R/10 results are only in the memo pair |
| `Notes/CvdE to SM - Options from discussion 27-10-20205.docx` (Option 1) | Unique | A claim later tested by the two checks below |
| `Notes/20261118_FA_rescaling_check.R` + `_output.txt` | Unique | Results; design shared with the next file |
| `Notes/20261119_FA_transform_comparison.R` + `_output.txt` | Unique | |
| `Notes/LitNotes_20261119_FA_categorization.md` | Unique | |
| `Notes/LitNotes_Shojima2024.md` (item 5) | Partial overlap | |
| `Notes/20261129_Claude_session_index.md` (corrections, still open) | Partial overlap | |
| `paper/elastic_bounds_lit_review.docx` (sub-area 5, Gap 3) | Partial overlap | |
| `R/_archive/…/research_summary.txt` (item 4) | Partial overlap | "Never failed" for raw matrices, also stated in the memo |
| `paper/PlainLanguageExplanations.md` (Axis 3) | Unique | |
| `Notes/20260618_Homework_Scott_Cees_ElasticBounds.md` (Scott item 3) | Partial overlap | The factor-analysis example, also tracked in later memos |

**Unique passages**

- `paper/Rough draft text CvdE v3.docx`
  - “Use Spearman rank-order correlations. Such correlation matrices are positive semi-definite.”
  - “[NB: PRELIS: # of categories > 10, use Pearson]”
- `Notes/CvdE to SM - Options from discussion 27-10-20205.docx`
  - “It should also show that correcting the correlations for their mechanical errors would eliminate or diminish these biases.” (see §10, C7)
- `Notes/20261118_FA_rescaling_check_output.txt`
  - “overall: spurious with raw r 0.153; with rescaled r 0.057; rescaled matrix not PSD 0.318 (of 900 data sets)”
- `Notes/20261119_FA_transform_comparison_output.txt`
  - “C. ONE TRUE FACTOR, conditions where raw r gives spurious factors in at least half the data sets”
  - “2:      split     0.04    1.00” — split rescaling: spurious rate .04, not-PSD rate 1.00 in those conditions.
  - “6: polychoric     0.14    0.61”
- `Notes/LitNotes_20261119_FA_categorization.md`
  - “No source found so far reports that matrices of bound-rescaled correlations (φ/φ_max and its ordinal extensions) are often not valid correlation matrices when items are skewed in opposite directions.”
  - “Our simulation generated normal latent variables, which favours polychorics, so it should be rerun with non-normal latents before drawing conclusions about polychorics.”
- `Notes/20261030_Memo_Scott_Cees_Meeting20261031.qmd` (also in the 30 Oct version)
  - “A spurious second factor appeared in 11.5% of the one-factor data sets.”
  - “split rescaling: 10.3%;”
  - “Spurious second factors line up with the second component of $R_{\max}$ (median absolute cosine 1.00, $n$ = 332); real ones don't (.26, $n$ = 480).”
- `paper/PlainLanguageExplanations.md`
  - “This one mostly matters for sign-less measures like Cramer's V, which is part of why those are disqualified as FA/SEM drop-ins”

---

## 7. Prior literature and novelty

| File | Class | Overlaps / newer version |
|---|---|---|
| `Notes/20261020_Memo_Scott_Cees_ElasticBounds_Novelty.md` | Partial overlap | Its literature points are restated in the 23 Oct summary, the 30/31 Oct memos and `LitNotes_Shojima2024.md` |
| `Notes/LitNotes_Shojima2024.md` | Partial overlap | See strand 1 |
| `Notes/LitNotes_20261119_FA_categorization.md` | Unique | |
| `Notes/20261030_Memo_…20261031.qmd` (literature section) + `Notes/20261030_Memo_references.bib` | Unique to the memo pair | Decomposition and partial-identification literature |
| `Notes/compass_artifact_wf-…_text_markdown.md` | Unique | AI-generated; no claim has been checked |
| `paper/elastic_bounds_lit_review.docx` | Unique | AI-generated (Consensus). Its references overlap with other notes for Shih & Huang, Norman, O'Brien, Grønneberg & Foldnes, and van der Eijk & Rose |
| `Notes/Ordinal Data & Association Methods.csv` (local) | Partial overlap | 10 of 12 entries are also cited in other notes |
| `Notes/20260618_Homework_Scott_Cees_ElasticBounds.md` (Cees items 2–4) | Partial overlap | |
| `paper/Min-Max of r - New Introduction v2.docx` | Partial overlap | Labovitz and O'Brien are also in the literature review |
| `paper/Rough draft text CvdE v3.docx` | Partial overlap | |
| `Notes/LLMconvos.md` (embedded BibTeX) | Unique | Boole, Tetlock, Uebersax entries |
| `Notes/20261129_Claude_session_index.md` | Unique | Papers Cees suggested in November |
| `tools/zotero_pdf/README.md`, `tools/zotero_pdf/chrome_pdf_snippets.md` | Unique | Workflow, not content |

**Unique passages**

- `Notes/20261020_Memo_Scott_Cees_ElasticBounds_Novelty.md`
  - “**What we did not find:** the flipped-variable formula for the asymmetry; an explicit statement that one symmetric marginal guarantees |r_min| = r_max for *every* partner; and a check of the skew rule on real survey data (our .94).”
  - “**The skew-direction rule is a textbook point.**”
- `Notes/20261030_Memo_Scott_Cees_Meeting20261031.qmd` (also in the 30 Oct version)
  - “Our bounds fit Charles Manski's framework: bounds on parameters that the data identify only partly”
  - “**Social mobility:** sociologists separate "structural" mobility, driven by changing marginals, from "exchange" mobility measured by odds ratios.”
- `Notes/compass_artifact_wf-c1269738-2ad8-4ea3-a7ce-3bd081946a5a_text_markdown.md`
  - “Welz et al.'s groundbreaking work introduces a partial misspecification framework where polychoric models handle unknown fractions of problematic observations”
  - “sign-based resampling approaches developed by Luger (2024). This breakthrough method randomizes only the signs of centered returns” — "centered returns" suggests a finance method, so its relevance here is doubtful.
- `paper/elastic_bounds_lit_review.docx`
  - “But no paper provides: (a) analytic Corollaries for the exact values of r_max and r_min as functions of category frequencies; (b) necessary and sufficient conditions under which |r_min| = r_max (bound symmetry); (c) formal proof that asymmetry arises when one marginal is skewed; (d) scalar metrics (C1, C2) quantifying constraint severity. This paper provides all four.” (see §10, C2 and C6)
  - “Tchen (1976) formalised that the correlation coefficient is a monotone functional of the joint distribution under stochastic ordering” (see §10, C11)
- `Notes/20260618_Homework_Scott_Cees_ElasticBounds.md`
  - “Finish verifying the remaining Consensus-AI-sourced literature references** (~20% still unchecked against original sources).” (the opening "**" in the file is a stray bold marker)
- `paper/Min-Max of r - New Introduction v2.docx`
  - “calibrating against psychophysical measurements (cf., Lodge; Tillie; others)”
- `Notes/20261129_Claude_session_index.md`
  - “Miller & Stouthard (1975) and Eisinga et al. (1996) read; Van der Brug (2001) abstract only”

---

## 8. Mechanical vs substantive change (trends and group comparisons)

| File | Class | Overlaps / newer version |
|---|---|---|
| `Notes/20261020_Memo_Scott_Cees_ElasticBounds_Novelty.md` (Literature check 2, next steps) | Partial overlap | The proposal is carried into the 23 Oct summary and the memos |
| `Notes/20261023_Meeting_Summary_Homework_Scott_Cees.md` | Partial overlap; largely superseded | Restated and corrected in `20261030_Memo_…20261031.qmd` |
| `Notes/20261030_Memo_…20261023.qmd` | Superseded | → `…20261031.qmd` |
| `Notes/20261030_Memo_…20261031.qmd` (R/08, R/09, case selection, decomposition) | Partial overlap | Its numbers come from `20261030_Memo_checks_output.txt` §4–5 and §8 |
| `Notes/20261030_Memo_checks.R` + `_output.txt` | Partial overlap | The source of the memo numbers |
| `Notes/CvdE to SM - Options from discussion 27-10-20205.docx` (Option 1) | Partial overlap | Framing A, as in the memos, plus an argument of its own |
| `Notes/20261116_MillerStouthard_check.R` + `_output.txt` | Unique | |
| `Notes/20261118_ANES_moral_check.R` + `_output.txt` | Unique | Revises the 31 Oct memo |
| `Notes/20261129_Claude_session_index.md` (corrections 2–4) | Partial overlap | |

**Unique passages**

- `Notes/20261030_Memo_Scott_Cees_Meeting20261031.qmd` (also in the 30 Oct version)
  - “So the mechanical part is the *product* of two quantities: how much of the ceiling is used, and how far the ceiling moves.”
  - “For 2004–2016, the measured decline in moral alignment is −.019 per decade. Of that, −.016 (about 85%) is the falling ceiling.” (see §10, C8)
  - “Giving an illustrative, made-up $4 \times 4$ table lopsided, opposite-skewed margins by iterative proportional fitting leaves every local odds ratio unchanged (to $10^{-15}$), but lowers $r$ from .60 to .20.” — only in the 31 Oct version.
- `Notes/20261020_Memo_Scott_Cees_ElasticBounds_Novelty.md`
  - “Their only comment on measurement is a footnote saying other correlation measures give similar results; they don't discuss marginals shifting over time.”
- `Notes/20261023_Meeting_Summary_Homework_Scott_Cees.md`
  - “The over-time data in Sullivan et al. (Vietnam war).” (see §10, C9)
- `Notes/CvdE to SM - Options from discussion 27-10-20205.docx`
  - “If we consider the constraints imposed by the marginals as ‘mechanical error’ then the variance of the difference between two correlations is larger than each of the variances of the mechanical errors involved.”
- `Notes/20261116_MillerStouthard_check_output.txt`
  - “Catholics 1970 (Table V, provincial) confessional share 0.339 | r 0.409 | r_min -0.892 | r_max 0.620 | r/r_max 0.659”
- `Notes/20261118_ANES_moral_check_output.txt`
  - “2016 r if the ceiling had stayed at its 2004 level (r*_2016 x r_max_2004): 0.300 (change from 2004 +0.002)” (see §10, C8)
- `Notes/20261129_Claude_session_index.md`
  - “**The ANES moral-issue finding** was overstated in the 31 Oct memo. It explains a dip; relative alignment was flat in 2004–2016.” (see §10, C8)

---

## 9. Paper planning and the collaboration

| File | Class | Overlaps / newer version |
|---|---|---|
| `Notes/20250228_Summarize Voice Memo Discussion.md` (+ identical .Rmd) | Partial overlap | 81% pasted into `Ordinal Variables Pearson Correlation.md`; its working title "How long is a piece of string?" recurs in Cees's two drafts |
| `Notes/memoP1.png`, `Notes/memoP2.png` | Partial overlap | Typed and handwritten text transcribed in `Notes/LLMconvos.md` |
| `Notes/LLMconvos.md` (+ identical .Rmd) | Unique | Outline and title |
| `paper/Rough draft text CvdE v3.docx` | Partial overlap | Its introduction was later rewritten in `Min-Max of r - New Introduction v2.docx` |
| `paper/Min-Max of r - New Introduction v2.docx` | Partial overlap | |
| `Meetings/Final Improved Response- Structured Paper Outline.md` | Unique | Outline of the June 2025 meetings. Its personal section is not quoted here |
| `paper/FromContingencyTables2Correlation.md` | Superseded | → `_v1.md` |
| `paper/FromContingencyTables2Correlation_v1.md` | Partial overlap | Same section plan as `untitled text 28.txt` and the LLMconvos outline |
| `paper/CeesPaperNotes.txt` | Superseded | → `Cees Paper notes..txt` |
| `paper/Cees Paper notes..txt` | Unique | |
| `Notes/20260618_Homework_Scott_Cees_ElasticBounds.md` | Unique | Tracked again in the 23 Oct summary and the memos |
| `Notes/20261020_Memo_…_Novelty.md` (decisions) | Partial overlap | |
| `Notes/20261023_Meeting_Summary_Homework_Scott_Cees.md` | Partial overlap; largely superseded by the 31 Oct memo | |
| `Notes/20261030_Memo_…20261023.qmd` | Superseded | → `…20261031.qmd` |
| `Notes/20261030_Memo_…20261031.qmd` | Partial overlap | |
| `Notes/CvdE to SM - Options from discussion 27-10-20205.docx` | Unique | |
| `paper/PlainLanguageExplanations.md` | Unique | |
| `Notes/20261020_Claude_session_index.md`, `Notes/20261129_Claude_session_index.md` | Unique, complementary | |
| `Notes/20261129_repository_checkpoint.md` | Partial overlap | With `CLAUDE.md`, `AGENTS.md` and `README.md` |
| `Meetings/` transcripts, `Meetings/Gmail - *.pdf`, `Meetings/Claude_sessions/*` | See §0 | Local only; not quoted |

**Unique passages**

- `Notes/LLMconvos.md`
  - “\title{Elastic Limits of Pearson's r: Minimum, Maximum, and the Geometry of Association for Ordered-Categorical Variables}”
- `paper/Rough draft text CvdE v3.docx`
  - “a quick inventory of a single recent volume of four renowned academic journals yielded more than a dozen articles relying on Pearson correlations between ordered-categorical variables for descriptive purposes.”
- `paper/FromContingencyTables2Correlation_v1.md`
  - “There are actually two problems here:”
  - “_Bounded measurement_ introduce kinds of non-linearities.”
- `paper/Cees Paper notes..txt`
  - “At some point, I want to include necessary and sufficient conditions for running the to the bar min is equal to bar max.” — speech-to-text; probably "r_min equal to r_max".
- `Notes/20260618_Homework_Scott_Cees_ElasticBounds.md`
  - “keep percolating on the copula-based "C function" generalized-dependence idea, but do not actively pursue it right now.”
- `Notes/CvdE to SM - Options from discussion 27-10-20205.docx`
  - “Conceivably, we could use the R package as the template for an equivalent package in Stata with an equivalent explanatory article in the Stata Journal.”
- `Notes/20261020_Claude_session_index.md`
  - “Original is a Claude Docs page in Scott's claude.ai account, unchanged since revision 19”
- `Notes/20261129_Claude_session_index.md`
  - “**The email and memo to Cees** have not been sent.”

### Repository docs (not a research strand, but in the inventory)

| File | Class | Overlaps / newer version |
|---|---|---|
| `R/_archive/WHAT_EACH_FILE_DOES.md` | Superseded | By the pipeline tables in `CLAUDE.md` and `README.md` |
| `R/_archive/correlation-bounds-readme.md` | Superseded | By `README.md` |
| `R/_archive/ordinal_correlation_analysis/r_project_reorganization_fileStructure.md` | Superseded | → `R/_archive/r_code_reorganization_notes.md` (same opening; the later file adds full code listings) |
| `R/_archive/r_code_reorganization_notes.md` | Unique | Plan for the archived modular code |
| `Notes/From Working Code to Research Publication_ Complete Workflow Guide.pdf` | Unique | AI-generated guide to the archived modular code; obsolete |
| `R/_archive/ordinal_correlation_analysis/output/research_summary.txt` + `output/tables/*.md` | Unique | Outputs of the archived pipeline |
| `old_papers/legacy_unique/README.md`, `old_papers/notes_render_archive/README.md` | Partial overlap | With `CLAUDE.md` and the repository checkpoint |
| `old_papers/legacy_unique/all-files.txt`, `allfiles.txt` | Not notes | Two versions of one list of git object hashes |
| `paper/dup.txt` | Not notes | A dump of BibTeX fields (6,142 lines); excluded from the reference counts |

- `R/_archive/WHAT_EACH_FILE_DOES.md`
  - “Ignore the `ordinal_correlation_analysis/` folder for now - it's broken.”

---

## 10. Conflicting claims across files

These matter for consolidation: merging the files without resolving these would carry contradictions forward.

| # | Topic | Earlier claim (files) | Later claim (files) |
|---|---|---|---|
| C1 | Can the lower (countermonotone) bound always be reached for discrete data? | No, often not: `BFbounds.md`, `Ordinal Variables and Correlation.md`, `untitled text 28.txt`, Extremal .md/.qmd §5.2 and §7 | Yes, always; the Fréchet–Hoeffding lower bound fails only with three or more variables: Novelty memo |
| C2 | What causes the bounds to be asymmetric? | A skewed marginal: `untitled text 28.txt` §5.3, the literature review's Gap (c), the manuscript's "Strict Asymmetry" corollary (as quoted in the Novelty memo) | The relative *direction* of the two skews: Novelty memo, 31 Oct memo, `LitNotes_Shojima2024.md` |
| C3 | Can you predict which bound is tighter? | "Coin flip"; unpredictable from univariate marginal properties: `paper/Cees Paper notes..txt` (Mar 2026) | Correlates .94 with −s₁s₂; the sign matches in 83% of pairs (96% when \|s₁s₂\| > .1): Novelty memo, 31 Oct memo. These can both hold (an even split overall, predictable pair by pair), but the "unpredictable" wording conflicts |
| C4 | Entropy and asymmetry | Lower entropy, more asymmetric bounds: `untitled text 28.txt` | Entropy says almost nothing about the direction of asymmetry: `paper/Cees Paper notes..txt` |
| C5 | What drives shrinkage? | Difference in means and skew, not kurtosis: June homework. Kurtosis is the strongest predictor: Cees's September memo (as reported in the Novelty memo). Variance matters for the range: `Proofs-OrdinalVariables.md` | Mean and SD differences can't matter in themselves; shape (each item's own skew) does: Novelty memo, 31 Oct memo |
| C6 | Is the theory new? | "This paper provides all four": `paper/elastic_bounds_lit_review.docx` (Apr 2026) | "None of these results is new": Novelty memo (Oct 2026), accepted at the 23 Oct meeting |
| C7 | Do rescaled correlation matrices stay valid? | Scott said at the 23 Oct meeting that uncorrected matrices fail in "less than 10%" of cases (corrected in the 31 Oct memo). Rescaled matrices fail only in adversarial settings (7.7–19.3%): 31 Oct memo, which also reports Cees's view that if corrected matrices stay invertible "there is no strong argument against" correcting. Correcting removes the factor-analysis biases: Cees's options memo | Split-rescaled matrices are not PSD in 31% of one-factor data sets, and in 100% of the conditions where raw r gives spurious factors: FA checks of 18–19 Nov and `LitNotes_20261119_FA_categorization.md` |
| C8 | ANES moral-issue alignment | About 85% of the 2004–2016 decline is the falling ceiling: 31 Oct memo, 23 Oct summary notes | Overstated; it explains a dip, and relative alignment was flat: `20261118_ANES_moral_check_output.txt`, 29 Nov session index |
| C9 | Sullivan et al. (1978) | Over-time data on the Vietnam war: 23 Oct summary | A 1976 split-ballot experiment: 31 Oct memo, 29 Nov session index |
| C10 | Citation for the rearrangement result | "Witt 1967", "Witt 1968" (with a ChatGPT-supplied full reference), "Whitt 1978": the 2025 chats | "Whitt 1976": Novelty memo, Extremal .qmd; `paper/references.bib` has `whit76-bivariate`. The Witt 1968 reference is unverified |
| C11 | Year of Tchen's paper | 1976: literature review | `paper/references.bib` has `tche80-inequalities` (1980), with the same title |
| C12 | BES year | "British Election Study 2024": Cees's draft section | BES 2019: Novelty memo, memos, pipeline |
| C13 | The comonotone table | m_{i,j} = min(n_{X=i}, n_{Y=j}) for all cells: Math Proof GPT (inconsistent with the margins) | Differences of min{F_X, F_Y}: Extremal .qmd §2, BFbounds |
| C14 | Year of Shojima's paper | "Shojima (2024)": Novelty memo, 23 Oct summary, `LitNotes_Shojima2024.md` filename | "Shojima (2025)" (print; online Aug 2024): LitNotes body, memos, memo bib |

---

## 11. References that appear in only one file

**How these were counted.**

- *Unit.* A reference counts when a note cites a work: author and year, a Pandoc key, a BibTeX entry, a reference-list entry, or a named work like "(cf. Lodge)".
- *Excluded.* Bare eponymous concepts ("Fréchet–Hoeffding bounds", "Sklar's theorem", "Kendall's tau") don't count. Neither do `Meetings/` and `paper/dup.txt`.
- *Merged.* Exact duplicates and renders count once. Variant years of one paper are merged: Shojima 2024/2025, Grønneberg & Foldnes 2022/2024, and "Sönning"/"Suning" 2024.
- *Bibliography check (revised 30 Nov 2026).* The check now uses your master bib `paper/scottAll5-BBL-URLdoi2026.bib` (14,051 entries, current as of 30 Nov 2026), matched by citation key and title. The first version of this section checked the two manuscript bibs instead. "No" means no matching entry was found under any key.

### 11a. Only one file (61 references: 36 in the master bib, 25 not)

| Reference | Only in | In master .bib? |
|---|---|---|
| Agresti (2002), *Categorical Data Analysis* | `Notes/LLMconvos.md` | `agre02-categorical` |
| Akkerman, Mudde & Zaslove (2014) | Novelty memo | **No** |
| Aronow, Samii & Assenova (2015) | Novelty memo | **No** (`aron15-combining` is a different paper) |
| Bishara & Jaccard (2012) | Literature review | `bish12-testing` |
| Boole (1854), *Laws of Thought* | `Notes/LLMconvos.md` (BibTeX entry) | `bool54-investigation` |
| Bosco et al. (2015) | Literature review | `bosc15-correlational` |
| Boutyline & Vaisey (2017) | Novelty memo | **No** |
| Box & Cox (1964) | Cees's draft section | **No** |
| Cambanis, Simons & Stout (1976) | Literature review | `camb76-inequalities` |
| Castanho Silva et al. (2020) | Novelty memo | **No** |
| DellaPosta (2020) | Novelty memo | `dell20-pluralistic` |
| Demirtas & Hedeker (2011) | Literature review | `demi11-practical` |
| de Winter et al. (2016) | Literature review | `dew16-comparing` |
| Diaconis & Efron (1985) | Novelty memo | **No** |
| DiCiccio & Romano (2017) | Literature review | `dici17-robust` |
| Eisinga et al. (1996) | 29 Nov session index | `eisi96-deconfessionalisation` |
| Embrechts et al. (2002) | Novelty memo | **No** |
| Evans, Heath & Lalljee (1996) | Novelty memo | **No** |
| Ferrari & Cribari-Neto (2004) | Cees's draft section | **No** (`crib09-beta` is a related but different paper) |
| Fieldhouse et al. (BES; year left as "202?") | Cees's draft section | `fiel15-british`; which BES release is meant is unclear |
| Fisher (1935), *The Design of Experiments* | `paper/FromContingencyTables2Correlation_v1.md` | `fish35-design` |
| Flora & Curran (2004) | Novelty memo | `flor04-empirical` |
| Foldnes & Grønneberg (2021) | Literature review | `fold21-sensitivity` |
| Funder & Ozer (2019) | Literature review | `fund19-evaluating` |
| Garrido et al. (2013) | Novelty memo | `garr13-new` |
| Ghosh et al. (2020), exact permutation tests | `paper/FromContingencyTables2Correlation_v1.md` | `ghos20-exact` |
| Gignac & Szodorai (2016) | Literature review | `gign16-effecta` |
| Goodman & Kruskal (1954) | Novelty memo | **No** |
| Gorsuch (1983) | `Notes/LitNotes_20261119_FA_categorization.md` | **No** |
| Hare (2021), *BJPS* | Novelty memo | `hare22-constrained` (year 2022 in the bib) |
| Heath et al. (2009) | Literature review | **No** |
| Hoffman (1963) | `Notes/LitNotes_Shojima2024.md` | **No** |
| Irpino, Verde & de Carvalho (2011) | Novelty memo | `irpi14-dynamic` (published version, 2014) |
| Irpino & Romano; Verde & Irpino (no year) | Novelty memo | **No** |
| Jennings (1992) | Novelty memo | **No** |
| King et al. (2003), survey comparability | Literature review | **No** (`king03-congressional` is a different paper) |
| Leonov & Qaqish (2020) | Novelty memo | `leon20-correlated` |
| Li (2016) | Literature review | `li16-performance` |
| Linden (2025) | Cees's draft section | **No** |
| Luger (2024) | `compass_artifact_…md` | **No** |
| Maimon et al. (1986) | Literature review | `maim86-additional` |
| Marsh (1996), Rosenberg scale | Novelty memo | **No** (`mars96-copulas` is a different work) |
| McNemar (1969), *Psychological Statistics* | Novelty memo | `mcne69-psychological` |
| Muthén (no year), polychoric approach | `Notes/LitNotes_20261119_FA_categorization.md` | Probably `muth84-general` |
| Nelsen (1987) | Literature review | `nels87-discrete` |
| Olsson (1979) | Literature review | `olss79-maximum` |
| Olvera Astivia et al. (2020) | Literature review | `asti20-role` |
| Robitzsch (2022) | `Notes/Ordinal Data & Association Methods.csv` (local) | `robi22-bias` |
| Schober et al. (2018) | Literature review | **No** |
| Shadish, Cook & Campbell (2001) | `paper/Rough draft text CvdE v3.docx` | Probably `cook01-experimental` (same title) |
| Smithson & Verkuilen (2006) | Cees's draft section | `smit06-better` |
| Tchen (1976) | Literature review | `tche80-inequalities` (1980; see C11) |
| Tetlock (2005), *Expert Political Judgment* | `Notes/LLMconvos.md` (BibTeX entry) | `tetl05-expert` |
| Tillie (no year) | `paper/Min-Max of r - New Introduction v2.docx` | **No** |
| Van der Brug (2001) | 29 Nov session index | Probably `van01-perceptions` |
| Verhulst et al. (2021) | Literature review | **No** |
| Warrens (2008) | `Notes/Ordinal Data & Association Methods.csv` (local) | `warr08-association` |
| Welz et al. (2024), robust polychoric | `compass_artifact_…md` | **No** |
| "Witt 1967" (prompt only; ChatGPT answered about Ernst Witt) | `Notes/witt1967.md` | **No** (see C10) |
| Wylie (1976) | Novelty memo | `wyli76-effects` |
| Yang-Wallentin et al. (2010) | Literature review | **No** |

"Novelty memo" = `Notes/20261020_Memo_Scott_Cees_ElasticBounds_Novelty.md`. "Literature review" = `paper/elastic_bounds_lit_review.docx`. "Cees's draft section" = `Notes/determinants of shrinkage - beta regressions.docx`.

### 11b. Only within one document family: the 30/31 Oct memo pair and its `.bib` (15 references)

All 15 are in `Notes/20261030_Memo_references.bib` **and** in the master bib, under the same keys: `ache77-measuring`, `cros02-regressions`, `dina96-labor`, `dunc53-alternative`, `erik92-constant`, `feat75-assumptions`, `fort11-chapter`, `horn65-rationale`, `king86-how`, `king97-solution`, `mans03-partial`, `most68-association`, `sobe85-exchange`, `stou71-verkiezingen`, `tame10-partial`. Archiving the memo pair would therefore lose no bibliographic record, only the notes on why each work matters.

### 11c. Cited in several notes: master-bib status

- **In the master bib, but missing from the manuscript's own `paper/references.bib`:**
  - Shojima `shoj25-maximal`
  - Fowler `fowl26-reassessing`
  - Cureton `cure59-note`
  - Carroll (1961) `carr61-nature`
  - Davenport & El-Sanhurry `dave91-phi`
  - Baldassarri & Gelman `bald08-partisans`
  - Kozlowski & Murphy `kozl21-issue`
  - Bishop et al. `bish78-change`, `bish79-questions`
  - Nie & Rabjohn `nie79-revisiting`
  - Sullivan et al. `sull78-ideological`, `sull79-more`
  - Miller & Stouthard `mill75-confessional`
  - Kitagawa `kita55-components`
  - Oaxaca `oaxa73-malefemale`
  - Blinder `blin73-wage`
  - O'Brien `obr79-use`

  The manuscript bib will need these when the paper cites them.
- **Not in the master bib (cited in two or more notes):**
  - Guilford (1965)
  - Carroll (1945)
  - Ferguson (1941)
  - Bernstein & Teng (1989)
  - Collins, Cliff, McCormick & Zatkin (1986)
  - Higham (2002)
  - Sönning (2024)

### 11d. Master-bib housekeeping noticed in passing

- **Duplicate entries:**
  - Kampen & Swyngedouw (2000): `00-kampen` and `kamp00-ordinal`.
  - Lodge (1979): `08-milton` and `lodg79-comparisons`.
- **Year differences between the notes and the bib:**
  - Hare: notes 2021, bib 2022.
  - Irpino et al.: notes 2011 (arXiv), bib 2014.
  - Tchen: literature review 1976, bib 1980.
  - Holgado-Tello et al.: literature review 2008, bib and CSV 2010.
  - Shojima: notes use 2024 and 2025, bib 2025.
