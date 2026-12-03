# Can the same observed item marginals conceal one, two or three factors?
# Run from the project root with Rscript R/checks/20261202_matrix_factor-recovery.R
# Compare the six methods in the 19 November check, plus a prespecified fallback.
# Parallel analysis uses a separate null for each method with the same margins.
options(mc.cores = 1L) # psych should not start nested workers
stopifnot(requireNamespace("psych", quietly = TRUE))
n <- 600L
p <- 12L
reps <- 100L
null_reps <- 200L
phi <- 0.55
set.seed(20261202)

# Columns of this matrix are sorted values of the 12 items. The lower and
# upper bounds are the correlations under reverse and same-order matching.
low <- rep(1:3, times = c(480L, 90L, 30L))
high <- 4L - rev(low)
sorted <- cbind(matrix(low, n, p / 2), matrix(high, n, p / 2))
hi <- cor(sorted)
lo <- cor(sorted, sorted[n:1, ])
width <- hi - lo
base_methods <- c("raw", "U1", "U3", "split", "tight", "polychoric")
all_methods <- c(base_methods, "poly_else_raw")

spectrum <- function(m) {
  if (is.null(m) || any(!is.finite(m))) return(rep(NA_real_, p))
  diag(m) <- 1
  eigen(m, symmetric = TRUE, only.values = TRUE)$values
}

candidate_matrices <- function(x) {
  r <- cor(x)
  pc <- tryCatch(suppressMessages(suppressWarnings(
    psych::polychoric(x, smooth = FALSE, correct = 0)$rho
  )), error = function(e) NULL)
  mats <- list(raw = r, U1 = r / width, U3 = 2 * r / width,
               split = r / ifelse(r < 0, abs(lo), hi),
               tight = 2 * (r - lo) / width - 1, polychoric = pc)
  lapply(mats, function(m) {
    if (!is.null(m)) diag(m) <- 1
    m
  })
}

latent_draw <- function(count, family) {
  z <- rnorm(count)
  if (family == "Gaussian") return(z)
  # A centred, unit-variance lognormal component.
  s <- 0.9
  expm1(s * z - s^2 / 2) / sqrt(expm1(s^2))
}

factor_groups <- function(q, layout) {
  # Aligned: items 1:6 and 7:12 have opposite skews. With q=2 these blocks
  # match the true factors exactly. With q=3 the middle factor spans both skews.
  if (layout == "crossed") rep(seq_len(q), length.out = p) else
    rep(seq_len(q), each = p / q)
}

generate_items <- function(q, group, family) {
  common <- latent_draw(n, family)
  unique_part <- matrix(latent_draw(n * q, family), n, q)
  factors <- sqrt(phi) * common + sqrt(1 - phi) * unique_part
  loadings <- ifelse(group == 1L, 0.80, 0.60)
  errors <- matrix(rnorm(n * p), n, p)
  scores <- sweep(factors[, group, drop = FALSE], 2, loadings, "*") +
    sweep(errors, 2, sqrt(1 - loadings^2), "*")
  # Use empirical cutpoints to impose identical counts in every replication.
  vapply(seq_len(p), function(j) sorted[rank(scores[, j]), j], integer(n))
}

map_jobs <- function(ids, f) {
  cores <- if (.Platform$OS.type == "windows") 1L else 3L
  parallel::mclapply(ids, f, mc.cores = cores, mc.set.seed = FALSE)
}

# Reapply each transformation to independent column permutations. Seeding each
# job separately makes the results independent of the worker count.
seeds <- sample.int(100000000L, null_reps + 10L * reps)
null <- map_jobs(seq_len(null_reps), function(i) {
  set.seed(seeds[i])
  x <- apply(sorted, 2, sample)
  vapply(candidate_matrices(x), spectrum, numeric(p))
})
null <- simplify2array(null)
stopifnot(all(is.finite(null)))
cutoff <- apply(null, c(1, 2), quantile, probs = 0.95, names = FALSE)

design <- data.frame(q = c(1L, 2L, 2L, 3L, 3L),
                     layout = c("single", "crossed", "aligned", "crossed", "aligned"))
jobs <- merge(design, expand.grid(family = c("Gaussian", "skewed"),
                                  replicate = seq_len(reps), stringsAsFactors = FALSE),
              by = NULL, sort = FALSE)
evaluate <- function(i) {
  cell <- jobs[i, ]
  set.seed(seeds[null_reps + i])
  group <- factor_groups(cell$q, cell$layout)
  x <- generate_items(cell$q, group, cell$family)
  stopifnot(all(apply(x, 2, sort) == sorted))
  mats <- candidate_matrices(x)
  available <- vapply(mats, function(m) !is.null(m) && all(is.finite(m)), logical(1))
  # Rotation-invariant comparison against the population loading space. The
  # group indicators span it because loadings are constant within each block.
  basis <- vapply(seq_len(cell$q), function(g) (group == g) / sqrt(sum(group == g)),
                  numeric(p))
  k <- rep(NA_integer_, length(base_methods))
  weakest_cos <- rep(NA_real_, length(base_methods))
  pd <- indefinite <- singular <- rep(FALSE, length(base_methods))
  for (j in which(available)) {
    fit <- eigen(mats[[j]], symmetric = TRUE)
    ev <- fit$values
    tol <- 1e-8 * max(abs(ev))
    pd[j] <- min(ev) > tol
    indefinite[j] <- min(ev) < -tol
    singular[j] <- min(abs(ev)) <= tol
    k[j] <- match(FALSE, ev > cutoff[, j], nomatch = p + 1L) - 1L
    if (pd[j] && k[j] == cell$q) {
      axes <- fit$vectors[, seq_len(cell$q), drop = FALSE]
      weakest_cos[j] <- min(svd(crossprod(basis, axes), nu = 0, nv = 0)$d)
    }
  }
  # Select without knowing q. Both candidates use their own null cutoffs.
  fallback <- if (pd[6L]) 6L else 1L
  take <- c(seq_along(base_methods), fallback)
  data.frame(cell, method = all_methods, k = k[take], pd = pd[take], cosine = weakest_cos[take],
             indefinite = indefinite[take], singular = singular[take],
             failed = !available[take], row.names = NULL)
}
results <- do.call(rbind, map_jobs(seq_len(nrow(jobs)), evaluate))
results$under <- with(results, !failed & k < q)
results$over <- with(results, !failed & k > q)
results$joint <- with(results, !failed & pd & k == q)
results$method <- factor(results$method, all_methods)
stopifnot(nrow(results) == nrow(jobs) * length(all_methods))

cat("12 items, 600 cases, three categories; counts (480,90,30) or the reverse.\n")
cat("Factor correlation .55; first loading .80, others .60. 100 replicates per cell.\n")
cat("200 fixed-margin null permutations per method; no matrix smoothing.\n")
cat("Outcomes in percent. Joint = numerically positive definite and correct count.\n\n")
print(aggregate(100 * results[c("under", "over", "indefinite", "singular", "failed", "joint")],
                results[c("q", "method")], mean), row.names = FALSE)
cat("\nJoint success percentages by design (100 datasets per row)\n")
print(round(100 * with(results, tapply(joint, list(interaction(q, layout, family, drop = TRUE),
                                                     method), mean)), 1))
cat("\nAmong PD matrices retaining exactly q: median cosine of largest principal angle\n")
cat("between the retained component space and the true loading space (1 = agreement).\n")
print(round(with(results, tapply(cosine, list(q, method), median, na.rm = TRUE)), 3))
cat("\nEigenvalues of the common ceiling matrix (every dataset):\n")
print(round(spectrum(hi), 4))

cat("\nDeclares at least two dimensions (% of all datasets, including indefinite inputs)\n")
print(round(100 * with(subset(results, q <= 2),
                       tapply(!failed & k >= 2, list(method, q), mean)), 2))

three <- subset(results, q == 3, select = c(layout, family, replicate, method, joint, cosine))
paired <- merge(subset(three, method == "raw"), subset(three, method == "polychoric"),
                by = c("layout", "family", "replicate"), suffixes = c(".raw", ".poly"))
stopifnot(nrow(paired) == sum(jobs$q == 3))
cat("\nThree-factor datasets: PD and correct count by method, on the same replicates\n")
print(with(paired, table(Pearson = joint.raw, polychoric = joint.poly)))
shared <- subset(paired, joint.raw & joint.poly)
cat("\nMedian subspace agreement on shared successes (paired difference = polychoric - Pearson)\n")
print(with(shared, round(c(n = nrow(shared), Pearson = median(cosine.raw),
                           polychoric = median(cosine.poly),
                           paired_difference = median(cosine.poly - cosine.raw)), 4)))
