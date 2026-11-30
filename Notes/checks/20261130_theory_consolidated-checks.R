# 20261130_theory_consolidated-checks.R
#
# Recomputes every number and checks every formula stated in
# Notes/20261130_theory_bounds.md that is not already checked elsewhere.
# Numbers already checked elsewhere are cited there instead:
#   Wasserstein formulas, skew-product rule, Shojima's tables -> checks/20261030_multi_memo-checks
#   continuous examples                                        -> checks/20261020_asym_continuous-examples
#   three-category shape examples                              -> checks/20261118_asym_bounds-shape
#   LP dual ("elasticity")                                     -> checks/20261020_theory_dual-elasticity
#
# Run from the repository root:
#   Rscript Notes/checks/20261130_theory_consolidated-checks.R > Notes/checks/20261130_theory_consolidated-checks_output.txt 2>&1
#
# Uses base R only. Random draws use set.seed(20261130).

set.seed(20261130)
section <- function(s) cat("\n==============================\n", s, "\n==============================\n")
f <- function(x, d = 6) formatC(x, digits = d, format = "f")

# ---- tools -------------------------------------------------------------------
# Bounds by sorting the expanded observations ("Lane A" in the 2025 notes)
r_sort <- function(nx, ny, sx = seq_along(nx), sy = seq_along(ny)) {
  x <- rep(sx, nx); y <- rep(sy, ny)
  stopifnot(length(x) == length(y))
  c(rmin = cor(sort(x), sort(y, decreasing = TRUE)), rmax = cor(sort(x), sort(y)))
}
# Pearson r of a joint probability table
r_table <- function(P, sx = seq_len(nrow(P)), sy = seq_len(ncol(P))) {
  px <- rowSums(P); py <- colSums(P)
  mx <- sum(sx * px); my <- sum(sy * py)
  vx <- sum((sx - mx)^2 * px); vy <- sum((sy - my)^2 * py)
  (sum(outer(sx, sy) * P) - mx * my) / sqrt(vx * vy)
}
cellwise <- function(px, py, g) {
  Fx <- c(0, cumsum(px)); Fy <- c(0, cumsum(py))
  outer(seq_along(px), seq_along(py), Vectorize(function(i, j) g(Fx, Fy, i, j)))
}
# Frechet-Hoeffding upper table: overlap of [F_X(i-1), F_X(i)] and [F_Y(j-1), F_Y(j)]
P_upper <- function(px, py) cellwise(px, py, function(Fx, Fy, i, j)
  max(0, min(Fx[i + 1], Fy[j + 1]) - max(Fx[i], Fy[j])))
# Frechet-Hoeffding lower table: rectangle mass of W(u, v) = max(u + v - 1, 0)
W <- function(u, v) max(u + v - 1, 0)
P_lower <- function(px, py) cellwise(px, py, function(Fx, Fy, i, j)
  W(Fx[i + 1], Fy[j + 1]) - W(Fx[i], Fy[j + 1]) - W(Fx[i + 1], Fy[j]) + W(Fx[i], Fy[j]))
# The lower-table formula as written in Notes/archive/2025_chatgpt/Ordinal Variables and Correlation.md
P_lower_chat <- function(px, py) cellwise(px, py, function(Fx, Fy, i, j)
  max(0, Fx[i + 1] + Fy[j + 1] - 1 - max(Fx[i] + Fy[j + 1], Fx[i + 1] + Fy[j] - 1)))
rand_counts <- function(K, N) as.vector(rmultinom(1, N, rgamma(K, 1)))

# ---- 1 -----------------------------------------------------------------------
section("1. Sorting vs the Frechet-Hoeffding tables (random marginals)")
res <- t(replicate(5000, {
  N <- 60; Kx <- sample(2:7, 1); Ky <- sample(2:7, 1)
  nx <- rand_counts(Kx, N); ny <- rand_counts(Ky, N)
  if (any(c(var(rep(seq_along(nx), nx)), var(rep(seq_along(ny), ny))) == 0)) return(rep(NA, 3))
  s <- r_sort(nx, ny); px <- nx / N; py <- ny / N
  c(abs(r_table(P_upper(px, py)) - s["rmax"]),
    abs(r_table(P_lower(px, py)) - s["rmin"]),
    max(abs(rowSums(P_lower_chat(px, py)) - px), abs(colSums(P_lower_chat(px, py)) - py)))
}))
res <- res[complete.cases(res), ]
cat("pairs checked:", nrow(res), "(N = 60, K_X and K_Y from 2 to 7)\n")
cat("max |r(upper FH table) - r_max(sorting)| =", format(max(res[, 1]), digits = 3), "\n")
cat("max |r(lower FH table) - r_min(sorting)| =", format(max(res[, 2]), digits = 3), "\n")
cat("lower-table formula from the long 2025 chat: margins violated in",
    f(mean(res[, 3] > 1e-9), 3), "of pairs (max margin error", f(max(res[, 3]), 3), ")\n")

# ---- 2 -----------------------------------------------------------------------
section("2. Two binary items: closed forms vs sorting")
phi_max <- function(n1x, n1y, N) (min(n1x, n1y) * N - n1x * n1y) / sqrt(n1x * (N - n1x) * n1y * (N - n1y))
phi_min <- function(n1x, n1y, N) (max(0, n1x + n1y - N) * N - n1x * n1y) / sqrt(n1x * (N - n1x) * n1y * (N - n1y))
d <- t(replicate(2000, {
  N <- sample(10:200, 1); a <- sample(1:(N - 1), 1); b <- sample(1:(N - 1), 1)
  s <- r_sort(c(N - a, a), c(N - b, b))
  c(abs(phi_max(a, b, N) - s["rmax"]), abs(phi_min(a, b, N) - s["rmin"]))
}))
cat("max error, r_max formula:", format(max(d[, 1]), digits = 3), " r_min formula:", format(max(d[, 2]), digits = 3), "\n")
for (ex in list(list("70/30 vs 70/30", c(30, 70), c(30, 70)),
                list("90/10 vs 50/50", c(90, 10), c(50, 50)),
                list("90/10 vs 10/90", c(90, 10), c(10, 90)))) {
  s <- r_sort(ex[[2]], ex[[3]])
  cat(sprintf("%-16s r_min = %s  r_max = %s\n", ex[[1]], f(s["rmin"], 4), f(s["rmax"], 4)))
}

# ---- 3 -----------------------------------------------------------------------
section("3. Two formulas from the 2025 chats that do not hold")
nx <- c(5, 5); ny <- c(5, 5)
cat("m_ij = min(n_X=i, n_Y=j) for two 50/50 items with N = 10: table total =",
    sum(outer(nx, ny, pmin)), "(should be 10)\n")
eq_formula <- function(Kx, Ky) {
  a <- min(Kx, Ky); b <- max(Kx, Ky)
  ((a^2 - 1) / 12 + (a - 1) * (b - a) / 4) / (sqrt((a^2 - 1) / 12) * sqrt((b^2 - 1) / 12))
}
cat("Equal-probability categories (scores 1..K): chat's closed form vs exact\n")
for (kk in list(c(2, 3), c(2, 5), c(3, 5), c(4, 5), c(5, 7), c(5, 11), c(4, 4))) {
  px <- rep(1 / kk[1], kk[1]); py <- rep(1 / kk[2], kk[2])
  cat(sprintf("  K_X = %2d, K_Y = %2d: formula %s | exact r_max %s, r_min %s\n", kk[1], kk[2],
              f(eq_formula(kk[1], kk[2]), 4), f(r_table(P_upper(px, py)), 4), f(r_table(P_lower(px, py)), 4)))
}

# ---- 4 -----------------------------------------------------------------------
section("4. Cees's Tables 1 and 2 (n = 12, scores 1..4 unless stated)")
tabs <- list(a = list(c(6,3,2,1), c(3,5,2,2)), b = list(c(6,3,2,1), c(1,2,3,6)), c = list(c(6,3,2,1), c(6,3,2,1)),
             d = list(c(2,4,4,2), c(2,4,4,2)), e = list(c(2,4,4,2), c(1,5,5,1)), f = list(c(4,2,2,4), c(4,2,2,4)),
             g = list(c(4,2,2,4), c(5,1,1,5)), h = list(c(2,4,4,2), c(4,2,2,4)), i = list(c(1,1,1,9), c(8,2,1,1)))
for (nm in names(tabs)) { s <- r_sort(tabs[[nm]][[1]], tabs[[nm]][[2]])
  cat(sprintf("(%s) r_min = %s  r_max = %s\n", nm, f(s["rmin"], 5), f(s["rmax"], 5))) }
s <- r_sort(c(1,1,1,9), c(8,2,1,1), sx = c(1, 2.25, 2.75, 4), sy = c(1, 2.25, 2.75, 4))
cat(sprintf("(j) scores 1, 2.25, 2.75, 4: r_min = %s  r_max = %s\n", f(s["rmin"], 5), f(s["rmax"], 5)))

# ---- 5 -----------------------------------------------------------------------
section("5. Examples A-C in the consolidated analysis (2025)")
s <- r_sort(c(100,200,300,200,200), c(100,100,100,300,400))
cat("A  same K = 5, Y skewed:            r_max =", f(s["rmax"], 9), " r_min =", f(s["rmin"], 9), "\n")
s <- r_sort(c(100,200,300,200,200), c(100,100,100,300,400), sx = seq(10, 50, 10), sy = seq(10, 50, 10))
cat("A  affine recode 10..50:            r_max =", f(s["rmax"], 9), " r_min =", f(s["rmin"], 9), "\n")
s <- r_sort(c(100,200,300,200,200), c(100,100,100,300,400), sy = c(0, 1, 1.5, 3, 10))
cat("A  Y recoded 0,1,1.5,3,10:          r_max =", f(s["rmax"], 9), " r_min =", f(s["rmin"], 9), "\n")
s <- r_sort(c(100,200,300,400), c(100,200,400,200,100))
cat("B  K = 4 vs 5, Y palindromic:       r_max =", f(s["rmax"], 9), " r_min =", f(s["rmin"], 9), "\n")
s <- r_sort(c(100,200,300,400), c(100,200,400,200,100), sy = c(0, 1, 1.5, 3, 10))
cat("B  Y recoded 0,1,1.5,3,10:          r_max =", f(s["rmax"], 9), " r_min =", f(s["rmin"], 9), "\n")
rx <- rank(rep(1:4, c(100,200,300,400))); ry <- rank(rep(1:5, c(100,200,400,200,100)))
cat("C  Spearman (midranks), same data:  r_max =", f(cor(sort(rx), sort(ry)), 9),
    " r_min =", f(cor(sort(rx), sort(ry, decreasing = TRUE)), 9), "\n")

# ---- 6 -----------------------------------------------------------------------
section("6. Cees's BES counterexample (|r_min| > r_max)")
nx <- c(641, 1648, 806, 306); ny <- c(66, 820, 750, 1223, 542)
s <- r_sort(nx, ny, sx = 0:3, sy = 0:4)
cat("N =", sum(nx), "| r_max =", f(s["rmax"], 7), "| r_min =", f(s["rmin"], 7), "\n")
cat("same values from the FH tables: r_max =", f(r_table(P_upper(nx / sum(nx), ny / sum(ny)), 0:3, 0:4), 7),
    " r_min =", f(r_table(P_lower(nx / sum(nx), ny / sum(ny)), 0:3, 0:4), 7), "\n")
cat("means: X =", f(sum(0:3 * nx) / sum(nx), 3), " Y =", f(sum(0:4 * ny) / sum(ny), 3), "\n")

# ---- 7 -----------------------------------------------------------------------
section("7. Symmetry conditions")
# (a) identity S_max + S_min = sum_i x'_i z_i with z_i = y'_i + y'_(n+1-i)
nx <- rand_counts(4, 50); ny <- rand_counts(5, 50)
x <- sort(rep(1:4, nx), decreasing = TRUE); y <- sort(rep(1:5, ny), decreasing = TRUE)
xp <- x - mean(x); yp <- y - mean(y); z <- yp + rev(yp)
cat("identity S_max + S_min = sum x'z: difference =", format(sum(xp * yp) + sum(xp * rev(yp)) - sum(xp * z), digits = 3), "\n")
# (b) palindromic Y with affine scores: |r_min| = r_max for every X
ny <- c(10, 30, 20, 30, 10)
gap <- replicate(2000, { K <- sample(2:7, 1); nx <- rand_counts(K, 100)
  if (var(rep(seq_along(nx), nx)) == 0) return(0); s <- r_sort(nx, ny); abs(s["rmax"] + s["rmin"]) })
cat("palindromic Y (10,30,20,30,10), 2000 random X: max | r_max + r_min | =", format(max(gap), digits = 3), "\n")
# (c) same Y with non-affine scores, or a non-palindromic Y: some X break equality
s1 <- max(replicate(500, { nx <- rand_counts(5, 100); s <- r_sort(nx, ny, sy = c(0, 1, 1.5, 3, 10)); abs(s["rmax"] + s["rmin"]) }))
s2 <- max(replicate(500, { nx <- rand_counts(5, 100); s <- r_sort(nx, c(10, 30, 20, 25, 15)); abs(s["rmax"] + s["rmin"]) }))
cat("same Y, scores 0,1,1.5,3,10: max | r_max + r_min | over 500 X =", f(s1, 3), "\n")
cat("Y = (10,30,20,25,15), not palindromic: max | r_max + r_min | over 500 X =", f(s2, 3), "\n")
# (d) sign of r_max and r_min
sg <- replicate(2000, { nx <- rand_counts(sample(2:6, 1), 40); ny <- rand_counts(sample(2:6, 1), 40)
  if (min(var(rep(seq_along(nx), nx)), var(rep(seq_along(ny), ny))) == 0) return(TRUE)
  s <- r_sort(nx, ny); s["rmin"] < 0 && s["rmax"] > 0 })
cat("r_min < 0 < r_max in all of 2000 random non-constant pairs:", all(sg), "\n")

# ---- 8 -----------------------------------------------------------------------
section("8. Equally likely categories: exact bounds (scores 1..K)")
Ks <- c(2, 3, 4, 5, 7, 10, 11)
M <- outer(Ks, Ks, Vectorize(function(a, b) r_table(P_upper(rep(1 / a, a), rep(1 / b, b)))))
dimnames(M) <- list(paste0("K_X=", Ks), paste0("K_Y=", Ks))
print(round(M, 3))
cat("r_min = -r_max in every cell (both marginals are palindromic): max |r_max + r_min| =",
    format(max(outer(Ks, Ks, Vectorize(function(a, b) abs(r_table(P_upper(rep(1/a, a), rep(1/b, b))) +
      r_table(P_lower(rep(1/a, a), rep(1/b, b))))))), digits = 3), "\n")
