# 20261130_matrix_pairwise-psd.R
#
# Supports a correction in Notes/20261130_matrix_factor-analysis.md: listwise deletion keeps a
# correlation matrix positive semi-definite (it is the correlation matrix of the complete cases),
# whereas pairwise deletion can produce an indefinite matrix. The 2025 notes said "listwise".
#
# Run from the repository root:
#   Rscript Notes/checks/20261130_matrix_pairwise-psd.R > Notes/checks/20261130_matrix_pairwise-psd_output.txt 2>&1

# Three variables observed in different subsets of 300 cases:
#   cases   1-100: x1 and x2 only, with x2 =  x1 + noise
#   cases 101-200: x2 and x3 only, with x3 =  x2 + noise
#   cases 201-300: x1 and x3 only, with x3 = -x1 + noise
set.seed(20261130)
n <- 100; e <- function() rnorm(n, sd = .1)
a <- rnorm(n); b <- rnorm(n); cc <- rnorm(n)
d <- rbind(data.frame(x1 = a, x2 = a + e(), x3 = NA),
           data.frame(x1 = NA, x2 = b, x3 = b + e()),
           data.frame(x1 = cc, x2 = NA, x3 = -cc + e()))
R_pair <- cor(d, use = "pairwise.complete.obs")
cat("pairwise-deletion correlation matrix:\n"); print(round(R_pair, 3))
cat("eigenvalues:", round(eigen(R_pair, only.values = TRUE)$values, 3), "\n")

# Listwise deletion: the same three variables, now with some cases complete on all three
set.seed(1)
m <- 200; z <- rnorm(m)
d2 <- data.frame(x1 = z + rnorm(m), x2 = z + rnorm(m), x3 = -z + rnorm(m))
d2[sample(m, 60), "x1"] <- NA; d2[sample(m, 60), "x3"] <- NA
R_list <- cor(d2, use = "complete.obs")
cat("\nlistwise-deletion matrix on", sum(complete.cases(d2)), "complete cases: smallest eigenvalue",
    round(min(eigen(R_list, only.values = TRUE)$values), 3), "\n")
