# Consolidation of notes, memos and literature

> **Archived 30 Nov 2026.** This plan describes the layout as of commit `8c34328`. Later the same day the folders were reorganised again, so most paths below are out of date; the last section maps them to where they are now. The current layout is described in `Notes/INDEX.md`.

**Goal.** Update, reorganise and consolidate the notes, memos, results and references, so the research can go on from a small set of clear, current documents.

**How we work.**

1. Changes are staged on a branch and reviewed there.
2. They are then applied to your main folder, committed and pushed.
3. Nothing reaches `main` or GitHub without your OK.

**Status on 30 Nov 2026: consolidation committed and pushed on its own branch; a small follow-up simplification is staged.**

- The work is on branch `claude/repo-docs-audit-66262f` (on GitHub, separate from `main`). Your project folder is checked out on it.
- The branch already includes `main` up to `a2caa35` (the 2026 bib and the memo's repointed links).
- Staged, not committed: `Notes/memos/` renamed `Notes/correspondence/`, and the two AI-generated reviews moved from `Notes/literature/` to `Notes/archive/ai_reviews/`, which removes the clash with the top-level `literature/` folder.
- `consolidation/overlap-map.md` records the duplicates, versions and contradictions found before consolidating. It is a dated snapshot and uses the old file names; the table at the end translates them.

## Decisions (30 Nov 2026)

| Question | Answer |
|---|---|
| Scope | Everything in the local repo. **`Meetings/` and `literature/` survive as they are:** nothing inside them is renamed, deleted or added. They are indexed from `Notes/` |
| End result | A small number of consolidated documents, one per research strand, plus an index. Overlapping notes are merged and the originals archived |
| 2025 ChatGPT conversations | Condensed into the theory document and archived (pilot approved 30 Nov) |
| Exact duplicates | Removed (outside `Meetings/` and `literature/`) |
| Cees's own documents | Unchanged, under their original names |
| `paper/` | Manuscript material only; planning notes moved out |
| AI-generated reviews | Kept in `Notes/archive/ai_reviews/` (first placed in `Notes/literature/`, moved there on 30 Nov to avoid the clash with the top-level `literature/`), summarised in the literature document, marked "not checked" |
| Memos to Cees | In `Notes/correspondence/` (renamed from `memos/` on 30 Nov) |
| `Final Improved Response- Structured Paper Outline.md` | Moved to `Meetings/` (done) |
| File names | `YYYYMMDD_strand_topic` |
| Framing (A, B or the R Journal option) | Not settled |
| `Cees- r_min MAGNITUDE …` and `Cheemera v1.1 - Cees_ …` | Scott's files: archived with the 2025 conversations |
| Master bib `paper/scottAll5-BBL-URLdoi2026.bib` | Keep local (gitignored); `paper/references.bib` is produced at render |
| Meeting dates | Voice 046 = 28 Feb 2025; Voice 047 = about 3 Apr 2025 |
| Contradictions between notes (overlap map §10) | Tabled; each document gives both sides |

## Result: `Notes/` now holds seven current documents

| Document | Replaces or absorbs |
|---|---|
| `20261130_theory_bounds.md` | the 2025 conversations, `untitled text 28`, Cees's r_min note, the Cheemera files, the consolidated analysis (theory part), the distribution-families note, the theory parts of the Shojima note and of the memos |
| `20261130_shrink_bes-audit.md` | the shrinkage parts of the memos, the 23 Oct summary, the June 2026 homework and the March 2026 voice memo; it summarises (and leaves unchanged) Cees's beta-regression documents |
| `20261130_infer_inference-simulation.md` | the inference parts of the 2025 conversations, the t-test check, the plain-language bank, the June 2026 simulation design, the distribution families |
| `20261130_matrix_factor-analysis.md` | the 2025 PSD notes, the consolidated analysis's PSD chapter, the `R/06` and `R/10` sections of the 31 Oct memo, the two factor-analysis checks, the factor-analysis reading note |
| `20261130_trends_mechanical-substantive.md` | the trend parts of the memos and the 23 Oct summary, the Miller–Stouthard and ANES moral-issue checks |
| `20261130_lit_literature-review.md` | the Shojima and factor-analysis notes, the literature sections of the memos, the CSV table and the separate literature index (now its Appendix A); it summarises both AI reviews |
| `20261130_plan_project-log.md` | the three meeting summaries, the outlines, the voice memo, both Claude session indexes, the repository checkpoint and the meetings index |

**New check scripts,** each with its saved output. Every number in the documents not already checked elsewhere is in one of these:

- `Notes/checks/20261130_theory_consolidated-checks.R`
- `Notes/checks/20261130_shrink_bes-mc-checks.R`
- `Notes/checks/20261130_matrix_pairwise-psd.R`

**What the checks found that changes earlier notes:**

- **Two formulas in the 2025 chats are wrong:** the lower-table formula, and the closed form for equally likely categories.
- **Evidence on contradiction C1:** sorting in opposite orders equals the Fréchet–Hoeffding lower bound in 4,944 random pairs.
- **"Listwise" should read "pairwise"** in the 2025 PSD notes.
- **The saved Monte Carlo has moved on:** it now covers K = 3–11, and its K = 4 figures differ from the March 2026 description.
- **The ANES moral-issue result is weaker** than the 31 Oct memo said. This was already recorded on 18 Nov.

## Still to do

| Step | What |
|---|---|
| 1 | Review and commit the staged simplification on the branch |
| 2 | When you're ready: merge the branch into `main`, and untrack the master bib (`git rm --cached paper/scottAll5-BBL-URLdoi2026.bib`, so the `.gitignore` entry takes effect; it stays in history). The local CSV is already moved to `Notes/archive/ai_reviews/20261124_lit_ordinal-association-table.csv` (gitignored). `Meetings/` and `literature/` are untouched |
| 3 | Push `main` to GitHub, with your OK |
| 4 | Update Claude's project memory notes, which name some of the old paths |
| — | Optional housekeeping listed in the project log §7: `CLAUDE.md` details (stages 01–07; `R/10`; Monte Carlo K values); the `R/06` reporting bugs |

## Layout

```
Notes/
  INDEX.md                         start here
  20261130_theory_bounds.md        \
  20261130_shrink_bes-audit.md      |
  20261130_infer_inference-simulation.md
  20261130_matrix_factor-analysis.md    the seven current documents
  20261130_trends_mechanical-substantive.md
  20261130_lit_literature-review.md |
  20261130_plan_project-log.md     /
  checks/            R scripts + outputs backing every number
  correspondence/    memos to Cees (novelty memo; 31 Oct memo)
  archive/2025_chatgpt/  archive/absorbed/  archive/superseded/  archive/ai_reviews/
  [Cees's documents and LICENSE at the top level, unchanged]
Meetings/    unchanged (local only)
literature/  unchanged (local only)
paper/       manuscripts, build files, bibliographies, Cees's draft documents
```

## Old → new file names (all staged changes)

| Old | New |
|---|---|
| `Notes/20250228_Summarize Voice Memo Discussion.md` | `Notes/archive/absorbed/20250228_plan_meeting-summary.md` |
| `Notes/20260618_Homework_Scott_Cees_ElasticBounds.md` | `Notes/archive/absorbed/20260618_plan_meeting-homework.md` |
| `Notes/20260618_Homework_Scott_Cees_ElasticBounds.pdf` | `Notes/archive/absorbed/20260618_plan_meeting-homework.pdf` |
| `Notes/20261020_Claude_session_index.md` | `Notes/archive/absorbed/20261020_session_index-betareg-anes.md` |
| `Notes/20261020_Memo_Scott_Cees_ElasticBounds_Novelty.md` | `Notes/correspondence/20261020_lit_novelty-memo.md` |
| `Notes/20261020_Memo_Scott_Cees_ElasticBounds_Novelty.pdf` | `Notes/correspondence/20261020_lit_novelty-memo.pdf` |
| `Notes/20261020_continuous_bounds_examples.R` | `Notes/checks/20261020_asym_continuous-examples.R` |
| `Notes/20261020_continuous_bounds_examples_output.txt` | `Notes/checks/20261020_asym_continuous-examples_output.txt` |
| `Notes/20261020_dual_elasticity_check.R` | `Notes/checks/20261020_theory_dual-elasticity.R` |
| `Notes/20261020_dual_elasticity_check_output.txt` | `Notes/checks/20261020_theory_dual-elasticity_output.txt` |
| `Notes/20261020_ttest_permutation_check.R` | `Notes/checks/20261020_infer_ttest-permutation.R` |
| `Notes/20261020_ttest_permutation_check_output.txt` | `Notes/checks/20261020_infer_ttest-permutation_output.txt` |
| `Notes/20261023_Meeting_Summary_Homework_Scott_Cees.md` | `Notes/archive/absorbed/20261023_plan_meeting-summary.md` |
| `Notes/20261030_Memo_Scott_Cees_Meeting20261023.docx` | `Notes/archive/superseded/20261030_Memo_Scott_Cees_Meeting20261023.docx` |
| `Notes/20261030_Memo_Scott_Cees_Meeting20261023.pdf` | `Notes/archive/superseded/20261030_Memo_Scott_Cees_Meeting20261023.pdf` |
| `Notes/20261030_Memo_Scott_Cees_Meeting20261023.qmd` | `Notes/archive/superseded/20261030_Memo_Scott_Cees_Meeting20261023.qmd` |
| `Notes/20261030_Memo_Scott_Cees_Meeting20261031.docx` | `Notes/correspondence/20261031_plan_memo-to-cees.docx` |
| `Notes/20261030_Memo_Scott_Cees_Meeting20261031.pdf` | `Notes/correspondence/20261031_plan_memo-to-cees.pdf` |
| `Notes/20261030_Memo_Scott_Cees_Meeting20261031.qmd` | `Notes/correspondence/20261031_plan_memo-to-cees.qmd` |
| `Notes/20261030_Memo_checks.R` | `Notes/checks/20261030_multi_memo-checks.R` |
| `Notes/20261030_Memo_checks_output.txt` | `Notes/checks/20261030_multi_memo-checks_output.txt` |
| `Notes/20261030_Memo_references.bib` | `Notes/correspondence/20261031_plan_memo-to-cees.bib` |
| `Notes/20261116_MillerStouthard_check.R` | `Notes/checks/20261116_trends_miller-stouthard.R` |
| `Notes/20261116_MillerStouthard_check_output.txt` | `Notes/checks/20261116_trends_miller-stouthard_output.txt` |
| `Notes/20261118_ANES_moral_check.R` | `Notes/checks/20261118_trends_anes-moral.R` |
| `Notes/20261118_ANES_moral_check_output.txt` | `Notes/checks/20261118_trends_anes-moral_output.txt` |
| `Notes/20261118_FA_rescaling_check.R` | `Notes/checks/20261118_matrix_fa-rescaling.R` |
| `Notes/20261118_FA_rescaling_check_output.txt` | `Notes/checks/20261118_matrix_fa-rescaling_output.txt` |
| `Notes/20261118_bounds_shape_examples.R` | `Notes/checks/20261118_asym_bounds-shape.R` |
| `Notes/20261118_bounds_shape_examples_output.txt` | `Notes/checks/20261118_asym_bounds-shape_output.txt` |
| `Notes/20261119_FA_transform_comparison.R` | `Notes/checks/20261119_matrix_fa-transforms.R` |
| `Notes/20261119_FA_transform_comparison_output.txt` | `Notes/checks/20261119_matrix_fa-transforms_output.txt` |
| `Notes/20261129_Claude_session_index.md` | `Notes/archive/absorbed/20261129_session_index-directory-review.md` |
| `Notes/20261129_repository_checkpoint.md` | `Notes/archive/absorbed/20261129_repo_checkpoint.md` |
| `Notes/BFbounds.md` | `Notes/archive/2025_chatgpt/BFbounds.md` |
| `Notes/Cees- r_min MAGNITUDE   Asymmetry in Pearson Correlation.md` | `Notes/archive/2025_chatgpt/Cees- r_min MAGNITUDE   Asymmetry in Pearson Correlation.md` |
| `Notes/Cheemera v1.1 - Cees_ Pearson Correlation Analysis Implications.md` | `Notes/archive/2025_chatgpt/Cheemera v1.1 - Cees_ Pearson Correlation Analysis Implications.md` |
| `Notes/Cheemera v1.1 - Pearson Correlation Analysis Implications.md` | `Notes/archive/2025_chatgpt/Cheemera v1.1 - Pearson Correlation Analysis Implications.md` |
| `Notes/Chimera1.md` | `Notes/archive/2025_chatgpt/Chimera1.md` |
| `Notes/Extremal Pearson Correlation for Ordinal Variables- Consolidated Analysis.md` | `Notes/archive/superseded/Extremal Pearson Correlation for Ordinal Variables- Consolidated Analysis.md` |
| `Notes/Extremal Pearson Correlation for Ordinal Variables- Consolidated Analysis.qmd` | `Notes/archive/absorbed/20250821_theory_consolidated-analysis.qmd` |
| `Notes/Extremal-Pearson-Correlation-for-Ordinal-Variables--Consolidated-Analysis.pdf` | `Notes/archive/superseded/Extremal-Pearson-Correlation-for-Ordinal-Variables--Consolidated-Analysis.pdf` |
| `Notes/From Working Code to Research Publication_ Complete Workflow Guide.pdf` | `R/_archive/From Working Code to Research Publication_ Complete Workflow Guide.pdf` |
| `Notes/LLMconvos.md` | `Notes/archive/2025_chatgpt/LLMconvos.md` |
| `Notes/LitNotes_20261119_FA_categorization.md` | `Notes/archive/absorbed/20261119_lit_fa-categorization.md` |
| `Notes/LitNotes_Shojima2024.md` | `Notes/archive/absorbed/20261020_lit_shojima-2025.md` |
| `Notes/Math Proof GPT - Whitt 1976 Paper.md` | `Notes/archive/2025_chatgpt/Math Proof GPT - Whitt 1976 Paper.md` |
| `Notes/Ordinal Variables Pearson Correlation.md` | `Notes/archive/2025_chatgpt/Ordinal Variables Pearson Correlation.md` |
| `Notes/Ordinal Variables and Correlation.md` | `Notes/archive/2025_chatgpt/Ordinal Variables and Correlation.md` |
| `Notes/PCA and FA PSD requirement.md` | `Notes/archive/2025_chatgpt/PCA and FA PSD requirement.md` |
| `Notes/PermutationDist_ordinalR.pdf` | `Notes/archive/2025_chatgpt/PermutationDist_ordinalR.pdf` |
| `Notes/Proofs-OrdinalVariables.md` | `Notes/archive/2025_chatgpt/Proofs-OrdinalVariables.md` |
| `Notes/compass_artifact_wf-c1269738-2ad8-4ea3-a7ce-3bd081946a5a_text_markdown.md` | `Notes/archive/ai_reviews/20250811_lit_ai-review-compass.md` |
| `Notes/distribution_families_and_asymmetry.md` | `Notes/archive/absorbed/20260620_asym_distribution-families.md` |
| `Notes/untitled text 28.txt` | `Notes/archive/2025_chatgpt/untitled text 28.txt` |
| `Notes/vcov_PSD.html` | `Notes/archive/2025_chatgpt/vcov_PSD.html` |
| `Notes/vcov_PSD.md` | `Notes/archive/2025_chatgpt/vcov_PSD.md` |
| `Notes/witt1967.md` | `Notes/archive/2025_chatgpt/witt1967.md` |
| `paper/Cees Paper notes..txt` | `Notes/archive/absorbed/20260322_plan_voice-memo-draft-v4b.txt` |
| `paper/CeesPaperNotes.txt` | `Notes/archive/superseded/CeesPaperNotes.txt` |
| `paper/FromContingencyTables2Correlation.md` | `Notes/archive/superseded/FromContingencyTables2Correlation.md` |
| `paper/FromContingencyTables2Correlation_v1.md` | `Notes/archive/absorbed/20250620_plan_outline-contingency-to-correlation.md` |
| `paper/PlainLanguageExplanations.md` | `Notes/archive/absorbed/20260623_plan_plain-language-bank.md` |
| `paper/elastic_bounds_lit_review.docx` | `Notes/archive/ai_reviews/20260429_lit_ai-review-consensus.docx` |
| `paper/elastic_bounds_lit_review.pdf` | `Notes/archive/ai_reviews/20260429_lit_ai-review-consensus.pdf` |

**Added:** `consolidation/overlap-map.md`; `consolidation/consolidation-plan.md` (untracked until committed); `Notes/20261130_infer_inference-simulation.md`; `Notes/20261130_lit_literature-review.md`; `Notes/20261130_matrix_factor-analysis.md`; `Notes/20261130_plan_project-log.md`; `Notes/20261130_shrink_bes-audit.md`; `Notes/20261130_theory_bounds.md`; `Notes/20261130_trends_mechanical-substantive.md`; `Notes/INDEX.md`; `Notes/checks/20261130_matrix_pairwise-psd.R`; `Notes/checks/20261130_matrix_pairwise-psd_output.txt`; `Notes/checks/20261130_shrink_bes-mc-checks.R`; `Notes/checks/20261130_shrink_bes-mc-checks_output.txt`; `Notes/checks/20261130_theory_consolidated-checks.R`; `Notes/checks/20261130_theory_consolidated-checks_output.txt`

**Deleted** (exact duplicates, a BibTeX dump, and the outline moved to `Meetings/`): `Notes/20250228_Summarize Voice Memo Discussion.Rmd`; `Notes/LLMconvos.Rmd`; `Notes/Ordinal Variables and PearsonsR.md`; `paper/Final Improved Response- Structured Paper Outline.md`; `paper/dup.txt`

**Edited:** `.gitignore`; `AGENTS.md`; `CLAUDE.md`; `README.md`

## Later reorganisation (30 Nov 2026)

After commit `8c34328`, the supporting folders were moved out of `Notes/`, so that `Notes/` holds only current material:

| Was | Now |
|---|---|
| `Notes/checks/` | `R/checks/` |
| `Notes/correspondence/` | `correspondence/` |
| `Notes/archive/` | `archive/` |
| `old_papers/` | `archive/old_papers/` |
| `consolidation/overlap-map.md` | `archive/absorbed/20261129_repo_overlap-map.md` (its §10 became `Notes/20261130_multi_contested-points.md`) |
| `consolidation/consolidation-plan.md` | `archive/absorbed/20261130_repo_consolidation-plan.md` (this file) |
| `R/data/raw/bes2019_pairs.dta` | `data/BES/bes2019_pairs.dta` |
| `varnames and varlabels for min-max_r data.xlsx` | `data/BES/bes2019_pairs_varlabels.xlsx` |

The live manuscript became `paper/ElasticBounds-r_v7.qmd`, a copy of v6b with the author order changed. v6b was left as it was.
