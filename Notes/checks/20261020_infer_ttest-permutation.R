# 20261020_infer_ttest-permutation.R (formerly 20261020_ttest_permutation_check.R)
#
# Does the usual t-test for Pearson's r go wrong when the attainable bounds are tight?
# Supports the "Hypothesis Testing" discussion in the 20 Oct 2026 novelty memo
# (Notes/correspondence/20261020_lit_novelty-memo.md). Recreated on 29 Nov 2026
# from the code run in the 13-20 Oct 2026 Claude session (originals were in /tmp).
#
# Part A: marginals sampled afresh each replication (the usual sampling model).
# Part B: marginals held fixed (the permutation null), with tail-by-tail rejection rates.
# Item distribution p = (.85, .10, .04, .01) against its reverse, so r_max is about .14-.15.
#
# Run from the repository root:
#   Rscript Notes/checks/20261020_infer_ttest-permutation.R > Notes/checks/20261020_infer_ttest-permutation_output.txt 2>&1

px <- c(.85, .10, .04, .01)

cat("== Part A: Type I error of the two-sided t-test at .05, marginals sampled each time ==\n")
set.seed(42)
sim_A <- function(n, py, reps = 20000) {
  rej <- replicate(reps, {
    x <- sample(0:3, n, TRUE, px); y <- sample(0:3, n, TRUE, py)
    if (var(x) == 0 || var(y) == 0) return(NA)
    cor.test(x, y)$p.value < .05
  })
  mean(rej, na.rm = TRUE)
}
for (n in c(50, 200, 1000))
  cat(sprintf("n = %4d: opposite skew %.4f | same skew %.4f\n", n, sim_A(n, rev(px)), sim_A(n, px)))

cat("\n== Part B: fixed marginals (permutation null), 40,000 permutations per row ==\n")
set.seed(7)
mk <- function(n, p) { k <- round(n * p); k[1] <- n - sum(k[-1]); k }
run_B <- function(n, reps = 40000) {
  x <- rep(0:3, mk(n, px)); y <- rep(0:3, rev(mk(n, px)))
  r_max <- cor(sort(x), sort(y)); r_min <- cor(sort(x), sort(y, decreasing = TRUE))
  tcrit <- qt(.975, n - 2); rcrit <- tcrit / sqrt(n - 2 + tcrit^2)
  r <- replicate(reps, cor(x, sample(y)))
  c(n = n, r_min = r_min, r_max = r_max, crit_r = rcrit, null_sd = sd(r), one_over_sqrt_n1 = 1 / sqrt(n - 1),
    lower_tail = mean(r <= -rcrit), upper_tail = mean(r >= rcrit), two_sided = mean(abs(r) >= rcrit))
}
print(round(t(sapply(c(20, 50, 100, 200, 1000), run_B)), 4))
cat("\nReading: two-sided size stays near .05, but when r_max < critical r the upper tail is empty\n",
    "(no power for positive association), and the tails stay unequal even at n = 1000.\n", sep = "")
