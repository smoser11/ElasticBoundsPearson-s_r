# Notes index

Start here. The project's notes are consolidated into **seven current documents**. Everything they replaced is in `archive/`, unchanged.

## The seven documents

| Document | What it covers |
|---|---|
| `20261130_theory_bounds.md` | Constructing r_min and r_max; formulas (binary items, equally likely categories, the Wasserstein form, the dual); symmetry and asymmetry; links to other literatures |
| `20261130_shrink_bes-audit.md` | The BES audit: how far the bounds shrink (C1–C4), Cees's beta regressions, what drives the bounds, which bound is tighter, the "spur" |
| `20261130_infer_inference-simulation.md` | The permutation null; t-test vs permutation; z-scores; why correlations aren't comparable; percentile in the feasible polytope; simulation design |
| `20261130_matrix_factor-analysis.md` | PSD and invertibility; rescaling methods (`R/06`); spurious factors and the R_max diagnostic (`R/10`); rescaling vs polychorics |
| `20261130_trends_mechanical-substantive.md` | Framing A: the decomposition identity, the ANES re-analysis, the moral-issue result, Miller & Stouthard, where to look next, related methods |
| `20261130_lit_literature-review.md` | The literature by topic, reading statuses, the AI reviews, a reading list; Appendix A indexes every cited work and every PDF in `literature/` |
| `20261130_plan_project-log.md` | Where things stand, decisions D1–D8, homework, timeline, corrections, the meetings and correspondence index, housekeeping |

**Shared conventions.**

- **Citations:** every statement cites its source note. Published works use Better BibTeX keys from the master bib, and works not yet read are marked.
- **Numbers:** every number is backed by a script in `checks/`.
- **Contested points:** numbered C1–C14 in `../consolidation/overlap-map.md` §10. They are tabled, and each document gives both sides.

## Supporting folders

| Folder | Contents |
|---|---|
| `checks/` | R scripts, each with its `_output.txt`, that recompute the numbers in the documents and memos. Run each from the repository root, as its header says. Three were added on 30 Nov 2026: `20261130_theory_consolidated-checks`, `20261130_shrink_bes-mc-checks` and `20261130_matrix_pairwise-psd` |
| `correspondence/` | Correspondence to Cees, kept as sent or drafted: the novelty memo of 15/20 Oct 2026 (`20261020_lit_novelty-memo.md`, `.pdf`) and the memo of 31 Oct 2026 on the 23 Oct meeting (`20261031_plan_memo-to-cees.qmd`, `.docx`, `.pdf`, `.bib`; not yet sent) |
| `archive/2025_chatgpt/` | The 2025 ChatGPT conversations and related 2025 notes, under their original names |
| `archive/absorbed/` | 2025–26 notes whose content is now in the seven documents: meeting summaries, the outline, the voice memo, the plain-language bank, the consolidated analysis, the distribution-families note, the Shojima and factor-analysis reading notes, the session indexes and the repository checkpoint |
| `archive/superseded/` | Older versions of files: the 30 Oct draft of the memo, the first outline, the rougher voice-memo transcript, the older Markdown and PDF of the consolidated analysis |
| `archive/ai_reviews/` | The two AI-generated literature reviews, kept but not checked: the Consensus report (`20260429_lit_ai-review-consensus.docx`, `.pdf`) and the "compass" overview (`20250811_lit_ai-review-compass.md`). Also the local, gitignored literature table (`20261124_lit_ordinal-association-table.csv`). The literature document summarises all three |

**Cees's own documents** stay at the top level of `Notes/`, under their original names:

- `determinants of shrinkage - beta regressions.docx`;
- `memo to Scott about betareg analyses.docx`;
- `CvdE to SM - Options from discussion 27-10-20205.docx` (dated 11 Nov 2026; the filename date is wrong);
- `memoP1.png`, `memoP2.png` (his early-2025 note).

His draft documents are in `paper/`. `LICENSE` (CC0) also stays.

**Local-only folders.**

- `../Meetings/`: transcripts, emails and Claude session exports, indexed in the project log §6.
- `../literature/`: PDFs, indexed in the literature document's Appendix A.

Both are gitignored and kept as they are.
