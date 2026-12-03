# Notes index

Start here. `Notes/` holds only the project's current notes: **seven documents, one per research strand, and a register of contested points**. Everything they replaced is in `archive/`, unchanged.

## The current documents

| Document | What it covers |
|---|---|
| `20261130_theory_bounds.md` | Constructing r_min and r_max; formulas (binary items, equally likely categories, the Wasserstein form, the dual); symmetry and asymmetry; links to other literatures |
| `20261130_shrink_bes-audit.md` | The BES audit: how far the bounds shrink (C1–C4), Cees's beta regressions, what drives the bounds, which bound is tighter, the "spur" |
| `20261130_infer_inference-simulation.md` | The permutation null; t-test vs permutation; z-scores; why correlations aren't comparable; percentile in the feasible polytope; simulation design |
| `20261130_matrix_factor-analysis.md` | PSD and invertibility; rescaling methods (`R/06`); spurious factors and the R_max diagnostic (`R/10`); rescaling vs polychorics |
| `20261130_trends_mechanical-substantive.md` | Framing A: the decomposition identity, the ANES re-analysis, the moral-issue result, Miller & Stouthard, where to look next, related methods |
| `20261130_lit_literature-review.md` | The literature by topic, reading statuses, the AI reviews, a reading list; Appendix A indexes every cited work and every PDF in `literature/` |
| `20261130_plan_project-log.md` | Where things stand, decisions D1–D8, homework, timeline, corrections, the meetings and correspondence index, housekeeping |
| `20261130_multi_contested-points.md` | The fourteen points (C1–C14) on which earlier notes contradict each other, with both sides and where each is discussed |

The matrix strand also has a [3 December research note](20261203_matrix_adjustments-frontiers.qmd) on method-specific parallel analysis, the feasibility of pairwise corrections, and trade-offs in recovering latent dimensions. Its [bibliography](20261203_matrix_adjustments-frontiers.bib) is self-contained.

The [matrix research ideas to-do list](20261203_matrix_research-ideas.md) records the proposed fitted-factor comparisons, a sharp worst-case shrinkage bound, and the question for discussion with Cees.

The [fixed-margin sweep of the two adjustment paths](20261203_matrix_path-sweep.md) compares factor counts and loading directions and traces the empirical trade-offs for one, two and three generating factors.

The [frontiers by dimension and category count](20261203_matrix_category-frontiers.md) compare 5-, 7- and 11-category batteries and their mixtures, with a separate view of each type of item pair.

**Shared conventions.**

- **Citations:** every statement cites its source note. Published works use Better BibTeX keys from the master bib, and works not yet read are marked.
- **Numbers:** every number is backed by a script in `R/checks/`.
- **Contested points:** marked **⚠ C*n*** and listed in `20261130_multi_contested-points.md`. They are tabled, and each document gives both sides.
- **Paths** are given from the repository root. Documents in `Notes/` are named by file name alone.

## Related folders

| Folder | Contents |
|---|---|
| `R/checks/` | R scripts, each with its `_output.txt`, that recompute the numbers in the documents and memos. Run each from the repository root, as its header says. They are not part of the pipeline. Three were added on 30 Nov 2026: `20261130_theory_consolidated-checks`, `20261130_shrink_bes-mc-checks` and `20261130_matrix_pairwise-psd` |
| `correspondence/` | Scott's memos to Cees, kept as sent or drafted: the novelty memo of 15/20 Oct 2026 (`20261020_lit_novelty-memo.md`, `.pdf`) and the memo of 31 Oct 2026 on the 23 Oct meeting (`20261031_plan_memo-to-cees.qmd`, `.docx`, `.pdf`, `.bib`; not yet sent) |
| `archive/2025_chatgpt/` | The 2025 ChatGPT conversations and related 2025 notes, under their original names |
| `archive/absorbed/` | 2025–26 notes whose content is now in the current documents: meeting summaries, the outline, the voice memo, the plain-language bank, the consolidated analysis, the distribution-families note, the Shojima and factor-analysis reading notes, the session indexes, the repository checkpoint, and the record of the 29–30 Nov 2026 consolidation (`20261129_repo_overlap-map.md`, `20261130_repo_consolidation-plan.md`) |
| `archive/superseded/` | Older versions of files: the 30 Oct draft of the memo, the first outline, the rougher voice-memo transcript, the older Markdown and PDF of the consolidated analysis |
| `archive/ai_reviews/` | The two AI-generated literature reviews, kept but not checked: the Consensus report (`20260429_lit_ai-review-consensus.docx`, `.pdf`) and the "compass" overview (`20250811_lit_ai-review-compass.md`). Also the local, gitignored literature table (`20261124_lit_ordinal-association-table.csv`). The literature document summarises all three |
| `archive/old_papers/` | Earlier and separate papers; `legacy_unique/` (unique files kept from a removed nested copy of the repository); `notes_render_archive/` (older rendered notes, whose source is `archive/absorbed/20250821_theory_consolidated-analysis.qmd`) |
| `data/` | All raw data. `data/BES/` holds `bes2019_pairs.dta` (built by Cees) and `bes2019_pairs_varlabels.xlsx` (his variable list of 9 Sep 2026). `data/ANES/` holds the ANES Cumulative Data File, which is local and gitignored |

Archived code is the one exception: it stays next to the live code, in `R/_archive/`.

**Cees's own documents** stay at the top level of `Notes/`, under their original names:

- `determinants of shrinkage - beta regressions.docx`;
- `memo to Scott about betareg analyses.docx`;
- `CvdE to SM - Options from discussion 27-10-20205.docx`, with a PDF copy (dated 11 Nov 2026; the filename date is wrong);
- `memoP1.png`, `memoP2.png` (his early-2025 note).

His draft documents are in `paper/`. `LICENSE` (CC0) also stays.

**Local-only folders.**

- `Meetings/`: transcripts, emails and Claude session exports, indexed in the project log §6.
- `literature/`: PDFs, indexed in the literature document's Appendix A.

Both are gitignored and kept as they are.

**Repository record.** `20261130_repo_merge-record.md` records the 30 Nov 2026 merge of this reorganisation into `main`, with the commits involved and how to roll it back. Move it to `archive/absorbed/` once no rollback is needed.

## Naming conventions

| What | Pattern | Example |
|---|---|---|
| Notes, correspondence, check scripts | `YYYYMMDD_strand_topic`: the date written, a strand, then a hyphenated topic, all lower case | `20261130_theory_bounds.md` |
| Check-script output | the script's name plus `_output.txt` | `20261130_theory_consolidated-checks_output.txt` |
| Pipeline scripts | `R/NN_topic.R`, numbered in run order; a letter suffix marks a companion module | `R/07_permutation_zscore.R`, `R/02a_…` |
| Data | `data/SOURCE/`, with lower-case snake_case file names | `data/BES/bes2019_pairs.dta` |
| Manuscript | `paper/ElasticBounds-r_vN.qmd`; the live version is the highest N | `paper/ElasticBounds-r_v7.qmd` |

**Strands in use:** `theory`, `asym` (asymmetry), `shrink` (shrinkage), `infer` (inference), `matrix`, `trends`, `lit` (literature), `plan` (planning and meetings), `multi` (more than one strand), `repo` and `session` (repository and session records).

**Exceptions, kept on purpose:**

- ANES files keep the names they are downloaded under, because `R/08` reads them by name.
- Cees's documents keep his names.
- Archived files keep the names they had when archived. The exception is `archive/absorbed/`, whose files were renamed to the dated pattern when they were absorbed.
