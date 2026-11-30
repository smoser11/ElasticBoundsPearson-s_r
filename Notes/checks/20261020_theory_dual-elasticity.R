# 20261020_theory_dual-elasticity.R (formerly 20261020_dual_elasticity_check.R)
#
# The LP dual of the r_max problem as "elasticity" of the bounds (Shojima 2025, Sect. 4;
# see Notes/archive/absorbed/20261020_lit_shojima-2025.md). Checks, on Shojima's Table 3 example:
#   1. closed form for the dual price differences:
#        alpha_{r+1} - alpha_r = (w_{r+1} - w_r) * v*(A_r),
#      v*(A_r) = item B's score at item A's cumulative cut-point A_r
#      (compared with Shojima's printed duals, p. 517: q = [5 7 9 12 15 -4 -3]);
#   2. derivative of r_max and r_min when mass moves from category r to r+1 of A:
#        d r_max = dw * [ (v* - m_B)/(s_A s_B) - r_max (w_r + w_{r+1} - 2 m_A)/(2 s_A^2) ],
#      against finite differences of the exact bounds;
#   3. a kink (Shojima's "ridge") where the two items' cut-points coincide.
# Recreated on 29 Nov 2026 (R port of the Python check run on 20 Oct 2026).
#
# Run from the repository root:
#   Rscript Notes/checks/20261020_theory_dual-elasticity.R > Notes/checks/20261020_theory_dual-elasticity_output.txt 2>&1

rmax_from_props <- function(sx, px, sy, py) {
  cx <- cumsum(px); cy <- cumsum(py); cx[length(cx)] <- 1; cy[length(cy)] <- 1
  br <- sort(unique(c(0, cx, cy))); mid <- (head(br, -1) + tail(br, -1)) / 2; w <- diff(br)
  qx <- sx[pmin(findInterval(mid, cx) + 1, length(sx))]; qy <- sy[pmin(findInterval(mid, cy) + 1, length(sy))]
  mx <- sum(px * sx); my <- sum(py * sy)
  (sum(w * qx * qy) - mx * my) / (sqrt(sum(px * sx^2) - mx^2) * sqrt(sum(py * sy^2) - my^2))
}
bounds <- function(sx, px, sy, py) c(r_min = -rmax_from_props(sx, px, -rev(sy), rev(py)),
                                     r_max = rmax_from_props(sx, px, sy, py))
score_at <- function(s, p, u) s[min(findInterval(u, cumsum(p), left.open = TRUE) + 1, length(s))]
mom <- function(s, p) { m <- sum(p * s); c(m = m, v = sum(p * s^2) - m^2) }

pa <- c(.12, .36, .52); pb <- c(.16, .16, .28, .26, .14); wa <- 1:3; wb <- 1:5
b0 <- bounds(wa, pa, wb, pb)
cat(sprintf("Shojima Table 3: r_max = %.4f, r_min = %.4f (p. 513/518: .858, -.845)\n\n", b0["r_max"], b0["r_min"]))

cat("1. Dual price differences\n")
ca <- cumsum(pa); cb <- cumsum(pb)
cat("   alpha diffs, closed form:", sapply(1:2, function(r) (wa[r + 1] - wa[r]) * score_at(wb, pb, ca[r])),
    "| Shojima alpha = (-4, -3, 0) -> diffs (1, 3)\n")
cat("   beta diffs,  closed form:", sapply(1:4, function(c) (wb[c + 1] - wb[c]) * score_at(wa, pa, cb[c])),
    "| Shojima beta = (5, 7, 9, 12, 15) -> diffs (2, 2, 3, 3)\n\n")

cat("2. Change per percentage point of item A moved from category r to r+1: formula vs finite difference\n")
A <- mom(wa, pa); B <- mom(wb, pb); eps <- 1e-5
for (r in 1:2) {
  dw <- wa[r + 1] - wa[r]
  v_max <- score_at(wb, pb, ca[r]); v_min <- score_at(rev(wb), rev(pb), ca[r])
  f_max <- dw * ((v_max - B["m"]) / sqrt(A["v"] * B["v"]) - b0["r_max"] * (wa[r] + wa[r + 1] - 2 * A["m"]) / (2 * A["v"]))
  f_min <- dw * ((v_min - B["m"]) / sqrt(A["v"] * B["v"]) - b0["r_min"] * (wa[r] + wa[r + 1] - 2 * A["m"]) / (2 * A["v"]))
  p2 <- pa; p2[r] <- p2[r] - eps; p2[r + 1] <- p2[r + 1] + eps; b2 <- bounds(wa, p2, wb, pb)
  cat(sprintf("   A%d -> A%d: d r_max formula %+.4f, finite diff %+.4f | d r_min formula %+.4f, finite diff %+.4f\n",
              r, r + 1, 0.01 * f_max, 0.01 * (b2["r_max"] - b0["r_max"]) / eps,
              0.01 * f_min, 0.01 * (b2["r_min"] - b0["r_min"]) / eps))
}

cat("\n3. Kink where item A's first cut-point equals item B's (.16)\n")
pk <- c(.16, .32, .52); rk <- bounds(wa, pk, wb, pb)["r_max"]; e <- 1e-4
up <- bounds(wa, pk + c(-e, e, 0), wb, pb)["r_max"]; dn <- bounds(wa, pk + c(e, -e, 0), wb, pb)["r_max"]
cat(sprintf("   r_max change per pp: moving mass up %+.4f, moving mass down %+.4f (both negative = local peak)\n",
            0.01 * (up - rk) / e, 0.01 * (dn - rk) / e))
