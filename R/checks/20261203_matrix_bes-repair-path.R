# Run from the repository root. This is the 12-item BES battery in R/10's
# accompanying memo check. Each pair's observed r and margins use the same cases.
items <- 25:36
floor_value <- 0.02
raw_pairs <- haven::read_dta("data/BES/bes2019_pairs.dta",
                             col_select = c("var1", "var2", "corr", "nobs"))
bounds <- readRDS("output/data/bes_bounds.rds")
rows <- which(raw_pairs$var1 %in% items & raw_pairs$var2 %in% items)
index <- match(rows, bounds$pair_id)
i <- match(raw_pairs$var1[rows], items)
j <- match(raw_pairs$var2[rows], items)
stopifnot(length(rows) == choose(length(items), 2), all(i < j),
          !anyDuplicated(cbind(i, j)), !anyNA(index))
r <- as.numeric(raw_pairs$corr[rows])
stopifnot(isTRUE(all.equal(r, bounds$r_obs[index], check.attributes = FALSE)))
split <- r / ifelse(r < 0, abs(bounds$r_min[index]), bounds$r_max[index])
stopifnot(all(is.finite(split)), all(abs(split) <= 1 + 1e-9))

as_matrix <- function(values) {
  result <- diag(length(items))
  result[cbind(i, j)] <- result[cbind(j, i)] <- values
  result
}
raw_matrix <- as_matrix(r)
adjusted_matrix <- as_matrix(split)
off <- upper.tri(raw_matrix)
path_matrix <- function(t) (1 - t) * raw_matrix + t * adjusted_matrix

cat(sprintf("BES 2019 v25-v36: %d pairwise-complete correlations; pair N ranges from %d to %d.\n",
            length(r), min(raw_pairs$nobs[rows]), max(raw_pairs$nobs[rows])))
cat("t = fraction of sign-specific adjustment; RMS and maximum are over 66 pairs.\n")
report <- do.call(rbind, lapply(c(0, 0.5, 1), function(t) {
  current <- path_matrix(t)
  values <- eigen(current, symmetric = TRUE, only.values = TRUE)$values
  change <- current[off] - raw_matrix[off]
  data.frame(t = t, min_eigenvalue = min(values), second_eigenvalue = values[2],
             condition_number = max(values) / min(values),
             rms_from_raw = sqrt(mean(change^2)), max_change_from_raw = max(abs(change)))
}))
print(report, digits = 6, row.names = FALSE)
stopifnot(all(report$min_eigenvalue[c(1, 3)] >= floor_value))
cat("Both endpoints clear .02. Convexity gives t_max = 1 and zero minimum repair for the split matrix.\n")
largest <- which.max(abs(split - r))
cat(sprintf("Largest change: v%d/v%d, raw %.4f, split %.4f.\n",
            items[i[largest]], items[j[largest]], r[largest], split[largest]))
