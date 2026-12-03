# Project log

*Consolidated 30 November 2026.* This is the single current record of meetings, decisions, homework, framing, correspondence and open items. It replaces:

- the three meeting summaries (Feb 2025, Jun 2026, Oct 2026);
- the 2025 outlines and the March 2026 voice memo;
- the two Claude session indexes and the repository checkpoint.

The research content is in the other five consolidated documents (§8).

**Citations.** [Code] cites a source; the codes are listed in §9. Meeting recordings are not cited by minute.

---

## 1. Where things stand (30 Nov 2026)

- **Most of the theory is already published** (Shojima 2025; Fowler 2026; the AJPS debate of 1978–79). Both authors accepted this at the 23 Oct meeting, and read the recent papers as confirming the approach rather than sinking it [MS; OM].
- **The framing is not settled.** Cees's options memo of 11 Nov 2026 sets out three options [CO]:

| Option | What | Possible outlets |
|---|---|---|
| A / 1 | Methodological: how far comparisons of correlations, over time, between groups or between items, reflect substantive information vs mechanical constraint | *Political Analysis*, PSRM, *Behaviormetrika* |
| B / 2 | For practitioners: the problem, the risk of wrong conclusions, the remedy, the R package | *Journal of Survey Statistics and Methodology*, *Survey Research Methods* (and *Political Behavior*, per [OM]) |
| 3 | An article in *The R Journal* built around the package (perhaps a Stata version too) | *The R Journal*, *Stata Journal* |

- **What Cees sees as still novel [CO]:** the R package; the descriptive analysis of shrinkage in real survey data; the implications for procedures built on correlations (factor analysis, SEM).
  - A check of 18 Nov found that no R package exists yet, and that CRAN's `GenOrd` already computes bound matrices [SI].
- **Unsent correspondence.** As of 29 Nov, neither the memo of 31 Oct (`correspondence/20261031_plan_memo-to-cees.qmd`) nor the email drafted in the November sessions has been sent [SI]. The drafts are in `Meetings/Claude_sessions/` (local).

## 2. Decisions waiting for the next meeting (from the 31 Oct memo)

| | Decision | Where discussed |
|---|---|---|
| D1 | Framing A, B, or both (and now Option 3) | §1 above |
| D2 | Analyse the two bounds separately; the role of the beta-regression section | `20261130_shrink_bes-audit.md` §5 |
| D3 | Use the ANES moral-issue result as the first example | `20261130_trends_mechanical-substantive.md` §3.3 (the result is weaker than first stated) |
| D4 | Adopt the case-selection screen (strong association *and* large marginal differences) | trends document §1 |
| D5 | Which remedy framing B recommends, and how to state the invertibility evidence | `20261130_matrix_factor-analysis.md` §3, §5 |
| D6 | The factor-analysis diagnostic: appendix, practitioner tool, or set aside | matrices document §4 |
| D7 | Define the "substantive" part as r\* or as margin-free odds ratios | trends document §1 |
| D8 | Date of the next meeting | Not scheduled [MS] |

## 3. Homework status (as of 30 Nov 2026)

| Item | Set | Who | Status |
|---|---|---|---|
| Monte Carlo design: K 3–11, square and rectangular, vary n, bipolar/tripolar/embedded-zero shapes, cell-allocation algorithm | 18 Jun 2026 | Scott | Partly implemented (`R/02a`–`02c`); not integrated [HW; `20261130_infer_inference-simulation.md` §6] |
| Compare the ways of adjusting r, including Kendall's τ | 18 Jun 2026 | Scott | Done in `R/06`; factor-analysis comparison 18–19 Nov [HW; matrices document] |
| Two examples: the 0.6-vs-0.5 rank reversal; factor analysis reusing *Risky Business* | 18 Jun 2026 | Scott | Not done; the factor-analysis example depends on D6 [OM] |
| Write the Implications section | 18 Jun 2026 | Scott | Not done; to be narrowed (inference document §2) |
| Finish checking the references found with Consensus AI (about 20% unchecked) | 18 Jun 2026 | Scott | Open [HW] |
| Narrow the Hypothesis Testing section; fix the two errors in the Asymmetry section; cite Shojima prominently | 15 Oct 2026 | Scott | Not done [OM] |
| ANES pilot (`R/08`, `R/09`) and factor-analysis pilot (`R/10`) | 15–20 Oct 2026 | Scott | Done; merged into `main` on 29 Nov [CP] |
| BES write-up as prose; introduction and literature review ("Problem 1" → "Problem 2"); the precedent for asymmetric stretching; footnote on the ordinal scope (Moss & Grønneberg) | 18 Jun 2026 | Cees | Open; the introduction now depends on D1 [HW; OM] |
| Corrections to Cees's draft section (BES 2024 → 2019; C1's name; footnote 3) | 15 Oct 2026 | Cees | Not discussed on 23 Oct [OM] |
| His own meeting summary; the Stouthard article; the missing-data check; cross-section comparisons and data; the reference for the dissertation on constraint (by Stefano Camettari's wife) | 23 Oct 2026 | Cees | Partly answered by the options memo of 11 Nov and an email of mid-November with three papers [SI] |
| Literature on mechanical vs substantive effects, decomposition, and constraint | 23 Oct 2026 | Scott | Partly done (31 Oct memo; Miller & Stouthard and Eisinga read) [OM; SI] |
| Re-read Shojima on proportions and missing data, and re-read Fowler | 23 Oct 2026 | Scott | Completed 30 Nov. The full-text findings are in `20261130_lit_literature-review.md` §§1 and 5. Cees's own missing-data check is still open. |
| Screen BES comparisons under §7.3 of the 31 Oct memo | 23 Oct 2026 | Scott | First 2019 interest and gender comparisons complete. Green and Brexit Party liking versus propensity to vote warrant discussion. The before/after referendum comparison awaits 2016 panel microdata. See `20261130_trends_mechanical-substantive.md` §5.1. D4 remains open. |
| Write a short ANES moral-issue example, correct the bound for negative correlations, and check robustness | 31 Oct 2026 memo | Scott | Conditional on agreement on D3. The existing November check covers the four-wave common pairs and the longer window. If adopted, use the sign-appropriate bound in each wave, distinguish sign crossings, and compare the balanced pairs, time windows, and results with and without gay-rights items. See the trends document §3.3. |
| Not this project: send Cees the outline of the ESRC grant idea | 23 Oct 2026 | Scott | Open [MS; OM] |
| Shelved: the copula-based "C function"; whether the critique covers all SEM with Likert items in political science | 18 Jun 2026 | — | Shelved [HW] |

**Questions for the next discussion (30 Nov).** Where is the BES Internet Panel extract covering waves 8 and 9? Does self-described gender answer the intended subgroup question, or is a separate measure of sex needed? Do Scott and Cees agree to use the narrower ANES moral-issue finding as a worked example (D3)? No deadline has been agreed for these items.

**Scott's brief for the next research discussion (2 December 2026).** Revisit the theoretical results and all strands in `Notes/` alongside the recent factor-recovery experiments. Scott will bring further ideas. For each proposed contribution, identify the closest published result, state precisely what the project would add, and look for a counterexample or an empirical comparison that could change the verdict. A useful new application, a theorem and a limit on what the data can identify are each worth considering on their own terms. Give a candid assessment if an idea is already known, too weak, or still untested. Novelty remains an open question.

## 4. Timeline

| Date | Event | Source |
|---|---|---|
| 2025-02-14 | First permutation-distribution plots | `archive/2025_chatgpt/PermutationDist_ordinalR.pdf` |
| 2025-02-28 | Meeting (Voice 046): non-PSD matrices; types of correlation; showing the bounds with heat maps and entropy; working title "How Long is a Piece of String?" | [FS] |
| 2025-03-02 | Cees's rough draft v3, with three title suggestions ("The problematic ‘elasticity’ of the Pearson correlation"; "The upper and lower boundaries of Pearson’s r when applied to ordered-categorical data"; "The uncalibrated correlation coefficient – or ‘how long is a piece of string?’") and an introduction | `paper/Rough draft text CvdE v3.docx` (Cees) |
| early 2025 | Cees's note: target journals with 5-year impact factors (PSRM 3.4, *Political Analysis* 7.8, POQ 4.5, *Survey Research Methods* 4.3, IJPOR 1.8, *Sociological Methods and Research* 6.0); outputs (manuscript, online appendices, R and perhaps Stata modules); structure; questions | `memoP1.png`, `memoP2.png` (Cees); [LC] |
| c. Mar 2025 | ChatGPT LaTeX outlines, titled "Elastic Limits of Pearson's r: …" and "Elastic Bounds of Pearson's r: Theoretical and Computational Insights for Ordinal Data" | [LC] |
| c. 3 Apr 2025 | Meeting (Voice 047); no written summary | Meetings index (§6) |
| 2025-05-12 | Cees's new abstract and introduction (v2) | `paper/Min-Max of r - New Introduction v2.docx` (Cees) |
| 2025-06-10 | Meetings (Voice 054 and 055): bounds and their asymmetry; t-test vs permutation (divergences in "<1% of cases" in BES); value assignment is "not central to this project"; alternative coefficients; terminology | [FO] (local) |
| Jun 2025 | Manuscript v1 (12 Jun) to v3a (20 Jun); outline "From Contingency Tables to Correlation" v1, separating the value-assignment problem from bounded measurement | `paper/`; [OL] |
| 2025-07-15, 07-29 | Meetings ("057", Voice 060); no written summaries | Meetings index |
| Jul–Aug 2025 | Manuscript v3b–v4 (Cees edited v3c, 26 Jul – 4 Aug); Cees's Tables 1 and 2 (4 Aug); email thread "FW: words" (from 4 Aug) | `paper/`; Meetings index |
| Aug 2025 | Cees's BES counterexample with \|r_min\| > r_max; the consolidated analysis; reorganisation of the R code (later archived) | [Theory §4.6]; `archive/absorbed/20250821_theory_consolidated-analysis.qmd`; `R/_archive/` |
| 2026-03-21/22 | Manuscript v5c and v6; Scott's voice memo on v4b (structure notes, then findings from Claude Code: asymmetry a "coin flip"; entropy and C1; categories; the spur) | `paper/`; [VM] |
| Mar–Apr 2026 | Scott's email of 21 Mar; Cees's email of 6 Apr, doubting how much is new [OM] (thread printed 7 Apr); v6a (12–23 Apr); Consensus literature review (29 Apr) | Meetings index; `paper/`; `archive/ai_reviews/20260429_lit_ai-review-consensus.docx` |
| 2026-06-18 | Meeting: agreed structure (introduction; literature review; theory, "metrics of constraint"; Monte Carlo (Scott); BES (Cees); implications (Scott)) and homework | [HW] |
| 2026-06-20/23 | Manuscript v6b; plain-language explanations | `paper/ElasticBounds-r_v6b.qmd`; `archive/absorbed/20260623_plan_plain-language-bank.md` |
| 2026-07-07 | Meeting; no written summary. Cees asked whether rescaling damages a correlation matrix, and raised difficulty factors | [OM] |
| Aug–Sep 2026 | Cees's beta-regression memo and draft section; variable list; email "more words" (9 Sep) | Cees's documents in `Notes/`; Meetings index |
| 2026-10-12/20 | Claude session: review of Cees's analysis; Wasserstein formula; t-test check; novelty search; Shojima read; ANES pilot; factor-analysis pilot | [SX]; novelty memo |
| 2026-10-15 / 20 | Novelty memo to Cees | `correspondence/20261020_lit_novelty-memo.md` |
| 2026-10-23 | Meeting: most theory in print; framings A and B; groups whose marginals differ; one measure or two bounds; invertibility | [MS]; [OM] |
| 2026-10-30 / 31 | Memo to Cees on the meeting, with checks, decisions D1–D8 and homework (not yet sent) | `correspondence/20261031_plan_memo-to-cees.qmd` |
| 2026-11-11 | Cees's options memo | `CvdE to SM - Options from discussion 27-10-20205.docx` (the filename date is wrong) |
| 2026-11-16/19 | Checks: Miller & Stouthard; ANES moral issues (the 31 Oct claim overstated); bound shapes; split rescaling and all rescalings in factor analysis; factor-analysis literature | `R/checks/`; [SI] |
| 2026-11-29 | ANES branch merged into `main`; nested old copy pruned; session materials archived | [CP]; [SI] |
| 2026-11-30 | Manuscript render switched to the 2026 master bib (commit `aa249f1`, which also added the bib itself to GitHub); notes consolidated into these documents and merged into `main` (`e07c5cf`; rollback in `20261130_repo_merge-record.md`); the folders reorganised (`correspondence/`, `archive/` and `data/` at the top level, the check scripts in `R/checks/`); manuscript v7 made from v6b, with the author order changed | git log; `archive/absorbed/20261130_repo_consolidation-plan.md`; `paper/ElasticBounds-r_v7.qmd` |

**Earlier titles** (from `archive/old_papers/`):

- "Marginal Extremes: Defining the Limits of Association in Cross-Tabulated Data", a name ChatGPT suggested in 2025 [PO];
- "Elastic Bounds of Pearson's r: Theoretical and Empirical Insights for Ordinal Data";
- "Bounding Pearson's Correlation for Ordinal Data: Theory, Symmetry, and Empirical Consequences".

## 5. Corrections made along the way

These were made in the October–November sessions [SX; SI]:

- **The first r_min function in `R/08` was wrong.** It used the wrong cut-points for the reversed item; this was caught before any results were reported.
- **The first Figure 17 was misleading.** It chained changes wave to wave; it was replaced by trend models.
- **Two claims were too strong:**
  - "the t-test is fine under tight bounds" holds for two-sided size, not for each tail;
  - the claim that bound-rescaled matrices "often" lose positive semi-definiteness held only for adversarial synthetic data, until the 18–19 Nov factor-analysis checks found otherwise for opposite-skew items (matrices document §5).
- **Shojima does fix the scores** at 1, …, R (p. 506); the point about his proof became narrower.
- **Sullivan et al. (1978)** is a 1976 split-ballot experiment, not over-time Vietnam-era data.
- **The Baldassarri & Gelman replication** depends on time centring and weighting.
- **The ANES moral-issue finding** was overstated in the 31 Oct memo.
- **The invertibility figures quoted at the meeting** were wrong.
- **"Every number is recomputed"** was an overclaim. The memo now separates our own numbers from quoted ones.
- **A privacy slip:** an email address was once sent to Crossref in DOI look-ups; the saved helper scripts don't do this.

## 6. Meetings and correspondence (local files in `Meetings/`, gitignored, kept as is)

| Date | Recording | Newest transcription | Other versions | Written record |
|---|---|---|---|---|
| 2025-02-28 | Voice 046 | `Voice 046_sdCE_transcriptV3.txt` | raw, `MultiSpeak`, `multiSpeakI` | [FS] |
| c. 2025-04-03 | Voice 047 | `Voice 047_sdCvdE_transcriptV3.txt` | raw | none |
| 2025-06-10 | Voice 054 | `Voice 054CvdE_transcriptV3.txt` | raw; `Voice 054_transcriptV3.txt` is a byte-identical copy | `Final Improved Response- Structured Paper Outline.md` (in `Meetings/`, covering 054 and 055) |
| 2025-06-10 | Voice 055 | `Voice 055CvdE_transcriptV3.txt` | raw; `Voice 055_transcriptV3.txt` is a byte-identical copy | as above |
| 2025-07-15 | "057" | `20250715_v3.txt` | raw `20250715.txt`; excerpts `20250715_research*.txt` | none |
| 2025-07-29 | Voice 060 | `Voice 060CvdE202500729_transcriptV3.txt` | raw | none |
| 2026-06-18 | two parts | `Voice 260618_sdCees_PREMIUM.txt` (combined) | raw combined; the four part files are contained in the combined ones | [HW] |
| 2026-07-07 | 260707 | `Voice 260707_134547_sdCvsE_PREMIUM.txt` | raw | none (some points recorded in [OM]) |
| 2026-10-23 | 261023 | `Voice 261023_133746_sd_PREMIUM.txt` | raw | [MS]; [OM] |

**Emails, printed to PDF:**

- `Gmail - FW_ words.pdf` (thread from 4 Aug 2025);
- `Gmail - FW_ words2.pdf` (7 Apr 2026);
- `Gmail - more words.pdf` (9 Sep 2026).

**Claude session exports** (local): `Meetings/Claude_sessions/20261012-20261129_ElasticBounds_session/` and `…_Directory_review_Notes_Meetings_session/`. Each holds a readable transcript, the full export and a snapshot of Claude's memory notes. The second also holds every draft email to Cees. Both snapshot folders contain the same nine memory files; one file differs.

## 7. Repository, tools and housekeeping

**Layout.** Since 30 Nov 2026:

- `Notes/` holds only current material: the seven strand documents, the register of contested points, `INDEX.md`, and Cees's own documents (unchanged);
- `R/checks/` holds the scripts that back the documents' numbers;
- `correspondence/` holds Scott's memos to Cees, kept as written;
- `archive/` holds everything replaced, including the two AI-generated reviews and the literature table (`archive/ai_reviews/`) and the earlier papers (`archive/old_papers/`); archived code stays in `R/_archive/`;
- `data/` holds all raw data: `data/BES/` and the local `data/ANES/`.

The naming conventions are listed in `Notes/INDEX.md`. The consolidation is recorded in `archive/absorbed/20261129_repo_overlap-map.md` and `archive/absorbed/20261130_repo_consolidation-plan.md`.

**Tools:**

- `tools/zotero_pdf/` adds references to the #Cees Zotero collection and attaches PDFs through UoN access;
- `tools/transcript_to_markdown.py` makes session exports readable.

**Open housekeeping:**

- **The master bib was on GitHub** from `aa249f1` until 30 Nov 2026, when it was untracked. `paper/scottAll5-BBL-URLdoi2026.bib` is now local and gitignored, but it stays in the history. It holds bibliographic fields only.
- **`CLAUDE.md` and `AGENTS.md` are out of date:**
  - the master script runs stages 01–07, not 01–05;
  - `R/10` isn't listed;
  - the Monte Carlo now covers K = 3–11 (3, 4, 5, 6, 7, 9, 10, 11).
- **`R/06` has two reporting bugs** (matrices document §3).
- **The manuscript.** Its render copies the master bib into `paper/references.bib` (setup chunk of `paper/ElasticBounds-r_v7.qmd`, pointing at the 2026 file). Overleaf pulls the repository from GitHub [`paper/render.sh`].

## 8. The consolidated documents

| Document | Covers |
|---|---|
| `20261130_theory_bounds.md` | Constructing the bounds, formulas, symmetry and asymmetry |
| `20261130_shrink_bes-audit.md` | The BES audit: how far the bounds shrink and why |
| `20261130_infer_inference-simulation.md` | Significance testing, comparing correlations, simulation design |
| `20261130_matrix_factor-analysis.md` | PSD, rescaling, spurious factors |
| `20261130_trends_mechanical-substantive.md` | Framing A: mechanical vs substantive change |
| `20261130_lit_literature-review.md` | The literature, with an index of every cited work and PDF |
| `20261130_plan_project-log.md` | This log |
| `20261130_multi_contested-points.md` | The register of contested points, C1–C14 |

Contested points between the old notes are numbered C1–C14 in `20261130_multi_contested-points.md`. They are tabled for discussion, and each document marks the ones it touches.

## 9. Sources

| Code | File | After this document |
|---|---|---|
| FS | `archive/absorbed/20250228_plan_meeting-summary.md` | Archived |
| LC | `archive/2025_chatgpt/LLMconvos.md` | Archived |
| PO | `archive/2025_chatgpt/Proofs-OrdinalVariables.md` | Archived |
| OL | `archive/absorbed/20250620_plan_outline-contingency-to-correlation.md` | Archived |
| FO | `Meetings/Final Improved Response- Structured Paper Outline.md` (local only) | Unchanged |
| VM | `archive/absorbed/20260322_plan_voice-memo-draft-v4b.txt` | Archived |
| HW | `archive/absorbed/20260618_plan_meeting-homework.md` (+ `.pdf`) | Archived |
| MS | `archive/absorbed/20261023_plan_meeting-summary.md` | Archived |
| OM | `correspondence/20261031_plan_memo-to-cees.qmd` | Stays (correspondence) |
| CO | `CvdE to SM - Options from discussion 27-10-20205.docx` (Cees) | Unchanged |
| SX | `archive/absorbed/20261020_session_index-betareg-anes.md` | Archived |
| SI | `archive/absorbed/20261129_session_index-directory-review.md` | Archived |
| CP | `archive/absorbed/20261129_repo_checkpoint.md` | Archived |
