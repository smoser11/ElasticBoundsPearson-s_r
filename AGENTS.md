# AGENTS.md

## Project Overview

Scott Moser and Cees van der Eijk study the attainable range of Pearson's correlation for two ordinal items with specified category scores and marginal distributions. The project asks when these bounds affect comparisons between survey groups, items or waves, and how they affect analyses built from a correlation matrix. On 23 October 2026 the authors agreed that much of the underlying theory was already published. The paper's framing remains open.

### Reading the current research (30 November 2026)

1. Start with [the notes index](Notes/INDEX.md), then read §§1–3 of [the project log](Notes/20261130_plan_project-log.md) for decisions D1–D8 and each author's homework. [The contested-points register](Notes/20261130_multi_contested-points.md) records fourteen disagreements among earlier sources.
2. Read [Cees's 11 November options memo](<Notes/CvdE to SM - Options from discussion 27-10-20205.pdf>) and [Scott's unsent 31 October memo](correspondence/20261031_plan_memo-to-cees.qmd). Cees sets out methodological, practitioner and package-led articles. Scott's §7.3 gives the proposed screen for comparisons. Later November checks qualify some claims in the October draft.
3. Match the question to its strand below. The notes point to the original papers, data, scripts and saved checks. The [working manuscript](paper/ElasticBounds-r_v7.qmd) is v6b with the author order changed. Several November findings have yet to enter its prose or figures.

| Research question | Where to look |
|---|---|
| Which tables attain the two bounds? What depends on category scoring or on how missing answers are handled? | [Theory](Notes/20261130_theory_bounds.md) and [literature review](Notes/20261130_lit_literature-review.md), especially Shojima (2025). Match each pair's marginals, cases and weights to its observed correlation. |
| How much of the attainable range do BES correlations use? What explains each bound? | [BES audit](Notes/20261130_shrink_bes-audit.md), Cees's two beta-regression documents in `Notes/`, and the 2019 pair summaries in `data/BES/`. The pooled summaries cannot identify subgroups. |
| What reference distribution answers the inference question? | [Inference and simulation](Notes/20261130_infer_inference-simulation.md). Randomly pairing individuals with fixed marginals, weighting each feasible integer table equally with fixed marginals, and drawing tables with only the total fixed are three different experiments. See stages 07, 02c and 02 respectively. |
| How much of a difference in correlations can be attributed to changed marginals? | [Trends and comparisons](Notes/20261130_trends_mechanical-substantive.md), especially §§3.3 and 5.1 for the revised ANES moral-issue result and the first BES subgroup screen. D7 distinguishes the share of the sign-appropriate bound used from an odds-ratio-preserving comparison at common marginals. |
| Does adjusting pairs improve factor retention, and is the resulting matrix valid? | [Matrices and factor analysis](Notes/20261130_matrix_factor-analysis.md), especially §§4–5. Stage 10 studies a diagnostic based on item frequencies. The 18–19 November checks separately compare adjustments against known factor structures and test positive semidefiniteness. |

The BES rescaling plot in v7 (`08a_bes_r_vs_rescaled.pdf`) stretches the whole interval to [−1, 1]. The trends note uses a sign-specific rescaling that preserves zero. Both use the symbol `r*`. There is a third convention in print. Shojima (2025, p. 522) divides a negative correlation by the signed lower bound, giving a positive fraction. The project's `split_warrens` divides by the absolute lower bound, retaining the negative sign.

For the political science argument, Fowler (2026, Figs. 1 and 3) distinguishes a hypothetical comparison under maximal constraint from an empirical comparison across binary cutpoints. The 1978–79 *AJPS* exchange covers response format and marginality. Miller and Stouthard (1975, pp. 227–229) provide an empirical precedent for holding conditional voting rates fixed while varying group composition. The trends note reconstructs their Dutch example from the published tables.

## Common Commands

### Randomisation in future matrix simulations (3 December 2026)

Randomise respondent-level item responses and verify the exact realised category counts of every item in every replicate. Generate each candidate matrix from the same randomised records. Independently permute item columns for an independence reference. For the dependence-preserving arm Scott identified Diaconis and Gangolli (1995) and Diaconis and Sturmfels (1998). Specify the fibre (the tables with the chosen sufficient statistics), the conditional sampling law and which associations can still vary. Two-way row and column totals alone allow the pair association to vary. To retain a chosen feature, condition on a further statistic, for example a designated pair's high–high count as well as its item margins. A direct conditional draw is available for this example. For a Markov chain use moves connecting the specified fibre and transitions targeting the stated law. Label the reference distribution used for every reported error rate.

### Run the full pipeline
```r
# From the project root (where ElasticBoundsPearson-s_r.Rproj lives):
source("R/00_run_pipeline.R")
```
```bash
# Equivalently, from a shell at the project root:
Rscript R/00_run_pipeline.R
```
This runs `R/01_bes_compute_bounds.R` through `R/07_permutation_zscore.R` in order and regenerates everything in `output/data/` and `output/figures/` that the manuscript pulls in.

### Run a single pipeline stage
Run individual scripts from the repository root, with any saved inputs they read already present. For example:
```r
source("R/02_mc_simulation.R")       # just the Monte Carlo simulation
source("R/05_hypothesis_testing.R")  # just the permutation-test figure
```

### Render the manuscript
```bash
# From the project root
quarto render paper/ElasticBounds-r_v7.qmd --to pdf
quarto render paper/ElasticBounds-r_v7.qmd --to docx
```
The manuscript executes an R setup chunk and includes pre-generated figure PDFs via `knitr::include_graphics()`. The setup reads Scott's 2026 master bibliography under `~/Dropbox/Bibliog/`. After changing an analysis, regenerate the affected figures before rendering. For the publication render using `paper/render.sh`, run `bash render.sh ElasticBounds-r_v7` from `paper/`. The helper defaults to v6b if the version is omitted.

### Required R Packages
```r
install.packages(c("haven", "dplyr", "tidyr", "ggplot2", "patchwork", "scales"))
```
(`scales` ships as a transitive dependency of `ggplot2` but is called directly —
`scales::pseudo_log_trans()` — in `03_exploratory_plots.R`/`04_additional_analyses.R`.)

## Code Architecture

### The pipeline (`R/`)

The live, current analysis pipeline is a flat set of numbered scripts directly under `R/`. Numbering reflects execution order; each stage reads/writes the top-level `output/` directory.

| Script | Purpose | Reads | Writes |
|---|---|---|---|
| `00_run_pipeline.R` | Runs stages 01 through 07 in order | — | — |
| `01_bes_compute_bounds.R` | Computes r_min, r_max, and constraint metrics (C1, C2, entropy, TV, Bhattacharyya, overlap, asymmetry, skew) for all 7,503 BES 2019 variable pairs | `data/BES/bes2019_pairs.dta` | `output/data/bes_bounds.rds` |
| `02_mc_simulation.R` | Uniform draws over integer contingency tables with fixed grand total. Computes observed r and both bounds from each draw. | — | `output/data/mc_bounds.rds` |
| `03_exploratory_plots.R` | Core exploratory figures (r_min/r_max cloud, C1 distributions, rescaling comparisons) | `output/data/*.rds` | `output/figures/01_*.pdf`–`09_*.pdf` |
| `04_additional_analyses.R` | "Spur" structure analysis + asymmetry-magnitude-vs-K analysis | `output/data/*.rds` | `output/figures/10_*.pdf`–`14_*.pdf` |
| `05_hypothesis_testing.R` | Permutation-test vs. t-test comparison figure for the manuscript's Hypothesis Testing section | — | `output/figures/15_*.pdf` |
| `06_correlation_adjustment.R` | Computes Kendall's tau-b bounds for BES pairs. Compares raw correlations with four adjustments and checks positive semidefiniteness on synthetic and BES item sets. A positive semidefinite matrix can be singular. | `data/BES/bes2019_pairs.dta` | `output/data/bes_tau_bounds.rds`, `output/data/adjustment_psd_synthetic.rds`, `output/data/adjustment_psd_bes_real.rds` |
| `07_permutation_zscore.R` | Permutation-null z-scores for all BES pairs: `z_raw` (closed-form, r_obs standardized by the exact 1/sqrt(N-1) permutation-null sd — shape-invariant, depends only on N) and `z_split` (simulated, mean-centered z-score on split_warrens — folds the bound-tightness correction and the sampling-noise correction into one statistic) | `data/BES/bes2019_pairs.dta` | `output/data/bes_perm_zscores.rds` |

Note: prose in the "Reads" / "Writes" columns omits the implicit project-root working directory; all paths in these scripts are relative to the repo root (run via `Rscript` from the root, or in an R session opened at the `.Rproj`).

### Standalone sampling modules and research analyses

| Script | Purpose |
|---|---|
| `02a_mc_sampling_uniform_crosstab.R` | Uniform sampling of J×K cross-tab tables with fixed total N (stars-and-bars method) |
| `02b_mc_sampling_crosstab_given_r.R` | Builds on 02a: samples J×K tables conditioned on a target Pearson's r via simulated annealing + Metropolis swap moves |
| `02c_mc_sampling_margin_fixed_polytope.R` | Margin-fixed (not just N-fixed) uniform sampling over the feasible polytope, via a 2x2 corner-swap Metropolis chain with a variable-magnitude ("bigger swap step") proposal; provides `percentile_in_polytope()` and a polytope-mean/sd-based `polytope_zscore()` — the "Version B" companion to `07_permutation_zscore.R`'s closed-form `z_raw`. Includes built-in validation against exact enumeration and a real-BES-pairs demo. |
| `08_anes_pairs_bounds.R` | Computes weighted ANES pair-year correlations and bounds from the local cumulative file. Writes `anes_pairs_bounds.rds` and `anes_item_marginals.rds` under `output/data/`. The recodes follow Kozlowski and Murphy's scripts in `replication/reproduce_partisans_ssr/`. |
| `09_anes_alignment_decomposition.R` | Reads both stage 08 outputs and produces trend estimates and figures 16–17. Its existing decomposition uses the upper bound for negative correlations as well. See the trends note before interpreting those pairs. |
| `10_fa_ceiling_diagnostic_pilot.R` | Simulates one- and two-factor models, compares the ceiling matrix with the observed factor structure, and writes `output/data/fa_ceiling_pilot.rds`. |

Stage 02 implements the stars-and-bars sampler from 02a inline. The row and column counts each range over 3, 4, 5, 6, 7, 9, 10 and 11 categories. The eight sample sizes range from 20 to 5,000, with 500 draws per design cell and 256,000 tables overall. The saved results use this design. V7 and §6.1 of the November inference note describe an earlier design with independent Dirichlet marginals.

Stages 08 and 09 use `data.table`. Stage 09 also uses `lme4` and `ggplot2`. Stage 10 uses `data.table` and `MASS`. Run 08 before 09 to regenerate the ANES results. Stage 10 can run independently.

### Data (`data/`)
The main analysis inputs are under `data/`, grouped by survey.
- `data/BES/bes2019_pairs.dta` — British Election Study 2019 pairwise variable data, built by Cees; the only data dependency the live pipeline needs. `data/BES/bes2019_pairs_varlabels.xlsx` is his variable list (sent 9 Sep 2026 as `varnames and varlabels for min-max_r data.xlsx`).
- `data/ANES/` — the ANES Cumulative Data File for `R/08`–`R/09`; local and gitignored. Its files keep their download names, because `R/08` reads them by name.

`output/data/` holds computed results, not input data (see Output below).

The 30 November BES subgroup check takes the path to a separate 2019 respondent-level file as a command-line argument. Its Y09 item measures self-described gender. The referendum comparison requires the 2016 panel waves 8 and 9.

### Check scripts (`R/checks/`)
Scripts that recompute the numbers stated in `Notes/` and `correspondence/`, each with its saved `_output.txt`. They are not part of the pipeline: the master script runs a fixed list of stages. They are named `YYYYMMDD_strand_topic.R`, like the notes that cite them. Run each from the repo root, as its header says.

### Archived / superseded code (`R/_archive/`)
Archived code stays here, next to the live code; all other archived material is in the top-level `archive/`.
Everything below was explored at some point but is **not** part of the live pipeline. Kept for reference/history, not for use in new work:
- `core/` — an earlier reusable function library (`correlation_bounds_core.R`, `correlation_bounds_visualization.R`, `correlation_bounds_bes.R`, `correlation_matrix_test.R`). The numbered pipeline scripts redefine the bound functions they need inline rather than sourcing this.
- `ordinal_correlation_analysis/` — a deep nested modular architecture (begun, never finished — large parts of it reference files that were never written). Superseded by the flat numbered pipeline above.
- `examples_legacy/` — older worked-example/demo scripts, plus one early draft of the crosstab-given-r sampler (the current version lives at `R/02b_mc_sampling_crosstab_given_r.R`).
- `scratch/` — informal dev/prototype scripts.
- `scripts_demos/`, `scripts_tests/` — leftovers from an earlier `here()`-path-conversion effort.
- `WHAT_EACH_FILE_DOES.md`, `r_code_reorganization_notes.md`, `correlation-bounds-readme.md` — superseded planning/orientation docs from earlier reorganizations.

### Manuscripts, notes, and historical material

- `paper/` — manuscript sources, intentionally retained versioned drafts and build artifacts, render helpers, and Cees's draft documents (`Rough draft text CvdE v3.docx`, `Min-Max of r - New Introduction v2.*`, `Tables 1 and 2.*`). `references.bib` is copied from the master BibTeX library by the setup chunk of the current `.qmd` at render; a local copy of that library, `paper/scottAll*.bib`, is gitignored.
- `Notes/` holds the current research documents. Use `R/checks/` for recomputed results and the cited originals for published figures and Cees's reported Stata regressions. Cees's documents retain their original names. File-naming conventions are in `Notes/INDEX.md`.
- `correspondence/` — Scott's memos to Cees (the 15/20 Oct novelty memo; the 31 Oct memo), kept as written.
- `archive/` — everything that is no longer current, apart from archived code (which stays in `R/_archive/`):
  - `2025_chatgpt/` — the 2025 ChatGPT conversations and related notes, under their original names.
  - `absorbed/` — 2025–26 notes whose content is now in the current documents, renamed to the dated pattern; includes the record of the November 2026 consolidation (`20261129_repo_overlap-map.md`, `20261130_repo_consolidation-plan.md`). `absorbed/20260620_asym_distribution-families.md` is the research note formerly named `ClaudeMD.md`, not an agent instructions file.
  - `superseded/` — older versions of files.
  - `ai_reviews/` — the two AI-generated literature reviews (not checked) and the local literature table.
  - `old_papers/` — separate or historical papers and reference-only archives, not live analysis code.
    - `legacy_unique/` — unique files retained from the removed `ElasticBoundsPearson_s_r_GH/` nested copy (pruned after byte-for-byte duplicate checks), with their original relative paths. Includes historical code variants, bibliography snapshots, and rendered documents; do not treat these as current implementations.
    - `notes_render_archive/` — older consolidated-analysis HTML, its supporting `_files/` assets, and generated LaTeX. Keep the HTML and assets together so relative links work. Its source is `archive/absorbed/20250821_theory_consolidated-analysis.qmd` (content merged into the theory and matrices documents); the older Markdown version and the PDF are in `archive/superseded/`.
- `Meetings/` — local, gitignored meeting transcripts. `Meetings/Claude_sessions/` holds exported Claude Code session transcripts (indexed, with the meeting transcripts, in `Notes/20261130_plan_project-log.md` §6).
- `literature/` — local, gitignored full-text PDFs (publisher copyright); catalogued in Appendix A of `Notes/20261130_lit_literature-review.md`.
- `tools/` — helper scripts outside the analysis pipeline: `tools/zotero_pdf/` (DOI → Zotero import, attaching PDFs via Zotero's local API, Chrome snippets for UoN PDF access) and `tools/transcript_to_markdown.py` (readable version of a session export).
- Empty legacy directories `R/analysis/`, `R/examples/`, `docs/`, `scripts/`, and `test_files/` were removed. The live pipeline remains directly under `R/`, not in those former locations.
- The duplicate `R/02c_mc_sampling_polytope_margin_fixed.R` was removed; use `R/02c_mc_sampling_margin_fixed_polytope.R`.

### Output (`output/`)
- `output/data/*.rds` — computed bounds data frames (BES + Monte Carlo)
- `output/figures/*.pdf` — all manuscript figures, numbered to match the section/script that produces them

### Visualization conventions
Several quantities in this project are bounded (r_min ∈ [-1,0), r_max ∈ (0,1], abs_asym ≥ 0) and pile up
hard against those bounds, so a plain linear axis often overplots the most interesting region. When adding
or editing a figure, check the actual distribution first and pick a transform that fits how the variable
is bounded, rather than defaulting to a raw linear scale:
- **Variables strictly bounded away from a hard limit** (e.g. the bounds on the 7,503 observed BES pairs all lie strictly inside [−1, 1]) → log-transform the *distance to the bound* (`1 + r_min`, `1 - r_max`), as
  in Figures 1-2 of `03_exploratory_plots.R`. A plain `log10()` is safe here because the distance is always
  strictly positive.
- **Variables that can legitimately equal their bound** (e.g. abs_asym can be exactly 0) → do not use a
  plain log (undefined/-Inf at 0); use `scales::pseudo_log_trans()` instead, as in Figure 13 of
  `04_additional_analyses.R`. It behaves linearly near 0 and logarithmically beyond a chosen `sigma`, so it
  compresses a long right tail without blowing up at the boundary.
- Always update the subtitle/axis labels to say what's plotted (e.g. "distance from bound, log scale") —
  don't silently change a figure's axes without explaining the new geometry, since e.g. a symmetry
  reference line's "above/below" interpretation can flip under one of these transforms.

## Mathematical Framework
The project implements Fréchet–Hoeffding bounds adapted for categorical variables:
- **Comonotonic coupling**: Both variables sorted in same direction (maximum correlation)
- **Anti-comonotonic coupling**: Variables sorted in opposite directions (minimum correlation)
- **Permutation inference**: Random permutation preserves marginals for null hypothesis testing

## Data Structures
Functions typically work with:
- Marginal distributions as probability vectors or count vectors
- Results returned as data frames with one row per variable pair (BES) or per simulated pair (Monte Carlo)
- Constraint-severity metrics: C1 = (|r_min| + r_max)/2, C2 = (r_min² + r_max²)/2
- Marginal-shape measures: Shannon entropy, total variation distance vs. reversed marginal, Bhattacharyya coefficient, overlap coefficient

## Inference with fixed marginals
The project explores how theoretical bounds affect statistical inference by comparing:
- Traditional t-tests for correlation significance
- Permutation-based randomization tests that respect marginal constraints
- How bounds influence interpretation of "significant" correlations

## Manuscript Generation

The project uses Quarto for academic manuscript generation with:
- PDF output via XeLaTeX with mathematical theorem environments
- Bibliography management with APA style (`apa.csl`)
- Multiple output formats (PDF, DOCX, HTML) configured in `quarto.yml`
- Version control of manuscripts with descriptive commit messages
- The current/live manuscript is `paper/ElasticBounds-r_v7.qmd` (v6b with the author order changed); the `paper/` directory contains many earlier versioned drafts (v1–v6b and variants) kept for history

## Key Research Questions

1. How do marginal distributions constrain possible correlation values?
2. When do empirical bounds closely approximate theoretical bounds?
3. How do these constraints affect statistical significance testing?
4. What are the implications for survey research and categorical data analysis?

This codebase represents statistical research combining rigorous mathematical theory with practical applications in survey data analysis. The live pipeline (`R/00_run_pipeline.R` plus the numbered scripts in `R/`) is intentionally flat and self-contained so each stage can be read, run, and edited independently.
