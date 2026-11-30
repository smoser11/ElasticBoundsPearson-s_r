# 20261130_shrink_bes-mc-checks.R
#
# Recomputes, from the pipeline's saved outputs, the BES and Monte Carlo numbers stated in
# Notes/20261130_shrink_bes-audit.md and Notes/20261130_infer_inference-simulation.md
# that are not already checked in checks/20261030_multi_memo-checks.
#
# Run from the repository root:
#   Rscript Notes/checks/20261130_shrink_bes-mc-checks.R > Notes/checks/20261130_shrink_bes-mc-checks_output.txt 2>&1
#
# Reads: output/data/bes_bounds.rds, output/data/mc_bounds.rds,
#        output/data/bes_tau_bounds.rds, output/data/bes_perm_zscores.rds

section <- function(s) cat("\n==============================\n", s, "\n==============================\n")
f <- function(x, d = 3) formatC(x, digits = d, format = "f")
bes <- readRDS("output/data/bes_bounds.rds")
mc  <- readRDS("output/data/mc_bounds.rds")
tau <- readRDS("output/data/bes_tau_bounds.rds")
pz  <- readRDS("output/data/bes_perm_zscores.rds")

section("1. BES: C1 and C2 descriptives (compare Cees's memo of 9 Sep 2026)")
cat("pairs:", nrow(bes), " (123 items give 123 x 122 / 2 =", 123 * 122 / 2, "pairs)\n")
q <- quantile(bes$C1, c(0, .05, .5, .95, 1))
cat("C1: min", f(q[1]), " 5%", f(q[2]), " median", f(q[3]), " mean", f(mean(bes$C1)), " SD", f(sd(bes$C1)),
    " 95%", f(q[4]), " max", f(q[5]), "\n")
cat("C1 formula check: max |C1 - (|r_min| + r_max)/2| =", format(max(abs(bes$C1 - (abs(bes$r_min) + bes$r_max) / 2)), digits = 3), "\n")
cat("C2: min", f(min(bes$C2)), " median", f(median(bes$C2)), " max", f(max(bes$C2)), "\n")
cat("C2 formula check: max |C2 - (r_min^2 + r_max^2)/2| =", format(max(abs(bes$C2 - (bes$r_min^2 + bes$r_max^2) / 2)), digits = 3), "\n")
cat("r_max: median", f(median(bes$r_max)), " min", f(min(bes$r_max)), "| r_min: median", f(median(bes$r_min)), " max", f(max(bes$r_min)), "\n")
cat("pairs reaching r_max = 1:", sum(bes$r_max > 1 - 1e-9), " | reaching r_min = -1:", sum(bes$r_min < -1 + 1e-9), "\n")

section("2. BES: which bound is tighter")
d <- abs(bes$r_min) - bes$r_max
cat("share with |r_min| > r_max:", f(mean(d > 1e-12)), " | share with r_max > |r_min|:", f(mean(d < -1e-12)), "\n")
cat("median | |r_min| - r_max |:", f(median(abs(d))), " 90th percentile:", f(quantile(abs(d), .9)), "\n")

section("3. BES: C1 against skew and entropy")
cat("cor(C1, s1^2 + s2^2) =", f(cor(bes$C1, bes$skew1^2 + bes$skew2^2)), "\n")
cat("cor(C1, |s1 - s2|)   =", f(cor(bes$C1, abs(bes$skew1 - bes$skew2))), "\n")
cat("cor(C1, mean entropy H_mean) =", f(cor(bes$C1, bes$H_mean)), " (Spearman", f(cor(bes$C1, bes$H_mean, method = "spearman")), ")\n")
cat("cor(|r_min| - r_max, H_mean) =", f(cor(d, bes$H_mean)), "\n")

section("4. BES: number of categories")
print(table(K1 = bes$K1, K2 = bes$K2))
tb <- aggregate(C1 ~ K_label, data = bes, FUN = function(x) c(n = length(x), median = median(x)))
print(do.call(data.frame, tb))

section("5. BES: the 'spur' (high r_max, weak r_min)")
cat("pairs with r_max > .8 and r_min > -.5:", sum(bes$r_max > .8 & bes$r_min > -.5),
    "| with r_min > -.3:", sum(bes$r_min > -.3), "\n")

section("6. Monte Carlo (mc_bounds.rds): C1 by number of categories, square pairs")
sq <- mc[mc$K1 == mc$K2, ]
for (k in sort(unique(sq$K1))) { x <- sq$C1[sq$K1 == k]
  cat(sprintf("K = %2d: n = %6d  5%% %s  median %s  95%% %s  share > .9 %s\n", k, length(x),
              f(quantile(x, .05)), f(median(x)), f(quantile(x, .95)), f(mean(x > .9)))) }
dm <- abs(mc$r_min) - mc$r_max
cat("MC share with |r_min| > r_max:", f(mean(dm > 1e-12)), " (rows:", nrow(mc), ")\n")
cat("MC K values:", paste(sort(unique(c(mc$K1, mc$K2))), collapse = ", "), "\n")

section("7. Rescaling in BES: split rescaling (r / r_max or r / |r_min|) vs raw r")
dd <- abs(tau$r_adj_split_warrens - tau$r_obs)
cat("median |r* - r| =", f(dd[order(dd)][ceiling(length(dd) / 2)]), " 95th percentile", f(quantile(dd, .95)), " max", f(max(dd)), "\n")
cat("median |r| =", f(median(abs(tau$r_obs))), " median |r*| =", f(median(abs(tau$r_adj_split_warrens))), "\n")

section("8. Permutation null in BES (R/07): theoretical vs simulated SD of r")
rel <- abs(pz$sd_r_perm_emp - pz$sd_r_perm_theory) / pz$sd_r_perm_theory
cat("theory SD = 1/sqrt(N - 1): max |N-based formula - stored theory SD| =",
    format(max(abs(pz$sd_r_perm_theory - 1 / sqrt(pz$N - 1))), digits = 3), "\n")
cat("simulated vs theory SD: median relative difference", f(median(rel), 4), " max", f(max(rel), 4), "\n")
cat("simulated permutation mean: max |mean| =", f(max(abs(pz$mean_r_perm_emp)), 4), "\n")
cat("BES N per pair: min", min(pz$N), " median", median(pz$N), " max", max(pz$N), "\n")
cat("share of pairs with |z_raw| > 1.96:", f(mean(abs(pz$z_raw) > 1.96)), "\n")
