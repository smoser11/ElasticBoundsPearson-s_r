# Merge record: notes consolidation and folder reorganisation

*Written 30 November 2026, when the work was merged into `main`.* This file records what was merged, the exact commits involved, and how to undo it. Once you're sure no rollback is needed, move it to `archive/absorbed/`.

## 1. What was merged

The branch `claude/repo-docs-audit-66262f` was merged into `main`. It did two things.

**1. It consolidated the notes (29–30 Nov 2026).**

- `Notes/` now holds only current material:
  - seven strand documents;
  - a register of contested points, `20261130_multi_contested-points.md`;
  - `INDEX.md`;
  - Cees's own documents.
- Everything the seven documents replaced is in `archive/`, unchanged except for renaming.

**2. It reorganised the folders.**

| Was | Now |
|---|---|
| `Notes/checks/` | `R/checks/` |
| `Notes/memos/`, then `Notes/correspondence/` | `correspondence/` |
| `Notes/archive/` | `archive/` |
| `old_papers/` | `archive/old_papers/` |
| `consolidation/` | `archive/absorbed/20261129_repo_overlap-map.md` and `archive/absorbed/20261130_repo_consolidation-plan.md` (the overlap map's §10 became `Notes/20261130_multi_contested-points.md`) |
| `R/data/raw/bes2019_pairs.dta` | `data/BES/bes2019_pairs.dta` |
| `varnames and varlabels for min-max_r data.xlsx` | `data/BES/bes2019_pairs_varlabels.xlsx` |
| live manuscript `paper/ElasticBounds-r_v6b.qmd` | `paper/ElasticBounds-r_v7.qmd` (v6b with the author order changed; v6b kept as it was) |

**Old → new name for every file:** see the two tables in `archive/absorbed/20261130_repo_consolidation-plan.md`. Git also follows each file across its rename: `git log --follow -- <new path>`.

**Size of the change, from `main` before to the merge commit:**

- 187 files: 152 renamed, 22 added, 9 modified and 4 deleted.
- The four deleted files are three exact duplicates of files kept in `archive/` and a BibTeX dump (`paper/dup.txt`). They are listed in the consolidation plan.

**After the merge, in the commit that adds this file:**

- The master BibTeX library, `paper/scottAll5-BBL-URLdoi2026.bib`, was untracked. It stays on disk and is gitignored (`/paper/scottAll*.bib`).
- It is still in the history from commit `aa249f1` onwards, so it can still be downloaded from GitHub's history. Removing it from history would mean rewriting history, which was not done.

## 2. The commits

| What | Commit | Where |
|---|---|---|
| `main` before the merge | `a2caa35` | tagged **`pre-consolidation-merge`** (locally and on GitHub) |
| Branch commits | `6301568`, `ae73c7c`, `0741f15`, `8c34328`, `e401513` | branch `claude/repo-docs-audit-66262f`, kept on GitHub as a backup |
| Merge commit | `e07c5cf` | `main` (its tree is identical to the branch tip, `e401513`) |
| Follow-up | the commit after `e07c5cf` (`git log --oneline -3 main`) | `main`: untracks the master bib; adds this record; updates `Notes/INDEX.md` and the project log |

## 3. How to roll back

**Before choosing a method:** Overleaf pulls the repository from GitHub (`paper/render.sh`), so `main` on GitHub has been seen by others. Prefer method A, which adds new commits and never rewrites history.

### A. Undo it with a new commit (recommended)

Run from the repository root, with nothing uncommitted:

```bash
git switch main
git restore --source=pre-consolidation-merge --staged --worktree -- .
git commit -m "Roll back the 30 Nov 2026 notes consolidation and reorganisation"
git push origin main
```

This makes the files exactly as they were at `a2caa35`: it deletes the files added since and restores the ones moved or deleted. The consolidation stays in the history, so you can return to it later with `git restore --source=e07c5cf ...`.

### B. Rewind `main` (only if nobody else has pulled it)

This discards the merge from `main`'s history. It needs a force-push, which changes history on GitHub.

```bash
git switch main
git reset --hard pre-consolidation-merge
git push --force-with-lease origin main
```

### C. Get back one file or folder

You don't need to undo the rest:

```bash
git restore --source=pre-consolidation-merge -- "Notes/LitNotes_Shojima2024.md"
```

To look at the old layout without changing anything, check out a detached copy, then come back:

```bash
git switch --detach pre-consolidation-merge
git switch main
```

### What a rollback does not touch

Git does not track these, so they stay where they are now:

- **Local-only folders:** `Meetings/`, `literature/` and `data/ANES/`.
- **The master bib, `paper/scottAll5-BBL-URLdoi2026.bib`.** After a rollback, git tracks it again, because the old `main` tracked it.
- **The local literature table** (`archive/ai_reviews/20261124_lit_ordinal-association-table.csv`, gitignored). Before the consolidation it was `Notes/Ordinal Data & Association Methods.csv`. After a rollback, move and rename it back by hand if you want it there.

## 4. Checks made before and after merging

- `main`, the branch and GitHub were in sync before the merge (`a2caa35` and `e401513`). `main` was an ancestor of the branch, so the merge could not conflict.
- After the merge, the tree of `main` was identical to the branch tip.
- In the working folder, every path cited in `Notes/` resolves.
- Three check scripts reproduce their saved output exactly from their new location in `R/checks/`: `20261030_multi_memo-checks`, `20261130_shrink_bes-mc-checks` and `20261130_matrix_pairwise-psd`.
- `R/01`, `R/06` and `R/07` load all 7,503 BES pairs from `data/BES/`.
- The 31 Oct memo renders.
- Rollback methods A and B were each tested on a throwaway clone. Both give a tree identical to `pre-consolidation-merge`.
