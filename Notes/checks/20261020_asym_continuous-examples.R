# 20261020_asym_continuous-examples.R (formerly 20261020_continuous_bounds_examples.R)
#
# Asymmetric bounds are not caused by discreteness: continuous examples.
# Supports the "Asymmetry is not caused by discreteness" paragraph in the 20 Oct 2026
# novelty memo. Recreated on 29 Nov 2026 from the 13-20 Oct 2026 Claude session.
# Bounds via the comonotone / countermonotone coupling on a fine quantile grid.
#
# Run from the repository root:
#   Rscript Notes/checks/20261020_asym_continuous-examples.R > Notes/checks/20261020_asym_continuous-examples_output.txt 2>&1

u  <- (1:200000 - .5) / 200000
ln <- qlnorm(u); ex <- qexp(u); nr <- qnorm(u)
b <- function(a, z) c(r_max = cor(a, z), r_min = cor(a, rev(z)))
cat("Two identical lognormal(0,1):", round(b(ln, ln), 3), "\n")
cat("Two identical exponentials:  ", round(b(ex, ex), 3), " (exact r_min = 1 - pi^2/6 =", round(1 - pi^2 / 6, 3), ")\n")
cat("Normal vs lognormal:         ", round(b(nr, ln), 3), " (equal size because the normal is symmetric)\n")
