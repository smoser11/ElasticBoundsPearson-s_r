# Elastic Bounds of Pearson's r

Research by Cees van der Eijk and Scott Moser on how marginal distributions
constrain the attainable range of Pearson's correlation for ordinal-categorical
variables, with implications for effect sizes, comparability, and inference.

## Directory structure

```text
ElasticBoundsPearson-s_r.Rproj    RStudio project; run analyses from this root
R/                              Live numbered analysis scripts
  data/raw/                     BES 2019 input data
  _archive/                     Superseded code, demos, and prototypes
output/
  data/                         Computed results (.rds)
  figures/                      Generated manuscript figures (.pdf)
paper/                          Current manuscript, earlier drafts, render helpers,
                                and Cees's draft documents
Notes/                          Seven consolidated research documents; start at Notes/INDEX.md
  checks/  memos/  literature/  archive/
Meetings/                       Local meeting and Claude-session transcripts (gitignored)
literature/                     Full-text reference PDFs (gitignored; publisher copyright)
data/ANES/                      Local ANES input data (gitignored)
replication/                    External replication code (Git submodule)
tools/                          Helper scripts (Zotero/PDF import, transcript export)
old_papers/                     Historical and separate papers
  legacy_unique/                Unique material preserved from the old nested copy
  notes_render_archive/         Older Notes HTML, its assets, and generated LaTeX
AGENTS.md / CLAUDE.md            Detailed guidance for coding assistants
```

The live pipeline is directly under `R/`, not `R/analysis/`. Empty legacy
directories and the nested `old_papers/ElasticBoundsPearson_s_r_GH/` copy have
been removed. Exact duplicates were pruned; unique historical material was
preserved in `old_papers/legacy_unique/`. These archives are reference-only.
Earlier manuscript versions and their intentionally retained build artifacts
remain in `paper/`.

## Run the main analysis

Use R/RStudio with the working directory set to the project root. Install the
main pipeline's packages:

```r
install.packages(c("haven", "dplyr", "tidyr", "ggplot2", "patchwork", "scales"))
```

Run all seven main stages:

```bash
Rscript R/00_run_pipeline.R
```

Or, from an R session opened at the project root:

```r
source("R/00_run_pipeline.R")
```

| Stage (under `R/`) | Purpose |
|---|---|
| `01_bes_compute_bounds.R` | BES 2019 attainable correlation bounds and marginal-shape/constraint metrics |
| `02_mc_simulation.R` | Monte Carlo analysis of random marginal distributions |
| `03_exploratory_plots.R` | Core BES and Monte Carlo figures |
| `04_additional_analyses.R` | Spur structure and asymmetry-magnitude analyses |
| `05_hypothesis_testing.R` | Permutation-test versus t-test comparison |
| `06_correlation_adjustment.R` | Kendall's tau-b bounds, candidate correlation adjustments, and positive-semidefiniteness checks |
| `07_permutation_zscore.R` | Closed-form and simulated permutation-null z-scores |

The master script runs stages 01–07 in order, using
`R/data/raw/bes2019_pairs.dta` and writing results to the top-level `output/`.
Individual stages can also be run directly; stages that read earlier results
require those outputs first. For example:

```bash
Rscript R/05_hypothesis_testing.R
```

### Additional analyses and development modules

These scripts are **not** run by `00_run_pipeline.R`:

- `02a_mc_sampling_uniform_crosstab.R`: fixed-total uniform cross-tab sampling.
- `02b_mc_sampling_crosstab_given_r.R`: cross-tab sampling conditional on a target correlation.
- `02c_mc_sampling_margin_fixed_polytope.R`: margin-fixed feasible-polytope sampling and diagnostics.
- `08_anes_pairs_bounds.R`: ANES year-by-item-pair correlations and attainable bounds.
- `09_anes_alignment_decomposition.R`: decomposition of ANES alignment/partisanship trends; run after stage 08.
- `10_fa_ceiling_diagnostic_pilot.R`: exploratory factor-retention ceiling-matrix diagnostic.

The ANES analyses require separately obtained input at
`data/ANES/csv/anes_timeseries_cdf_csv_20260205.csv`; the dataset is not
redistributed. Stages 08–09 additionally use `data.table` and `lme4` (plus
`ggplot2`); the factor-analysis pilot uses `data.table` and `MASS`.

The external replication code is a submodule at
`replication/reproduce_partisans_ssr`. To obtain it after cloning:

```bash
git submodule update --init --recursive
```

## Current manuscript

The live manuscript is **`paper/ElasticBounds-r_v6b.qmd`**. It includes
pre-generated figures from `output/figures/` rather than rerunning the analysis
pipeline during rendering. Regenerate the relevant analysis outputs first.

With Quarto installed, render from the project root:

```bash
quarto render paper/ElasticBounds-r_v6b.qmd --to pdf
quarto render paper/ElasticBounds-r_v6b.qmd --to docx
```

Rendering requires an R/knitr environment; PDF output also requires a LaTeX
installation with `pdflatex`. The manuscript setup uses `fs` and currently
expects author-local bibliography and CSS sources under `~/Dropbox/Bibliog/`
and `~/Dropbox/LaTeX/Stationary/Rmakrdown/`. On another machine, review those
setup paths before rendering. `paper/references.bib` is managed by that setup;
do not hand-edit it as the authoritative bibliography.

See `AGENTS.md` and `CLAUDE.md` for detailed architecture and visualization
conventions, and the archive README files for preservation details.
