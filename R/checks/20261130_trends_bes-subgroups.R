# Run from the repository root with the respondent-level BES 2019 Post-Election
# Random Probability Survey (UKDS 8875), including its CSES module:
# Rscript R/checks/20261130_trends_bes-subgroups.R /path/to/bes_rps_2019.dta
# The local teaching copy used for the saved output is named BES_panel.dta.

args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 1L) stop("Supply the path to the BES 2019 respondent-level .dta file.")

# The two questionnaires list the parties in different orders. Include every
# matching party asked across Britain. SNP and Plaid Cymru are country-specific.
parties <- data.frame(
  party = c("Conservative", "Labour", "Lib Dem", "Brexit Party", "Green"),
  liking = paste0("s01_", 1:5),
  propensity = paste0("Q10_CSES_", c(2, 1, 3, 8, 6))
)
columns <- c(parties$liking, parties$propensity, "a03", "y09", "wt_demog_cses")
bes <- haven::read_dta(args[1], col_select = tidyselect::all_of(columns))
bes <- as.data.frame(lapply(bes, as.numeric))
bes <- bes[is.finite(bes$wt_demog_cses) & bes$wt_demog_cses > 0, ]

# The weighted quantile coupling used in R/08, here on the full score grid.
scores <- 0:10
weighted_margin <- function(values, weights) {
  totals <- vapply(scores, function(k) sum(weights[values == k]), numeric(1))
  totals / sum(totals)
}

coupled_r <- function(px, py, reverse_y = FALSE) {
  y_scores <- scores
  if (reverse_y) {
    py <- rev(py)
    y_scores <- rev(y_scores)
  }
  cx <- cumsum(px)
  cy <- cumsum(py)
  cx[length(cx)] <- cy[length(cy)] <- 1
  breaks <- sort(unique(c(0, pmin(1, cx), pmin(1, cy))))
  mid <- (head(breaks, -1) + tail(breaks, -1)) / 2
  x <- scores[pmin(length(cx), findInterval(mid, cx) + 1L)]
  y <- y_scores[pmin(length(cy), findInterval(mid, cy) + 1L)]
  stats::cov.wt(cbind(x, y), wt = diff(breaks), cor = TRUE)$cor[1, 2]
}

summarise_pair <- function(data, x_name, y_name) {
  use <- data[[x_name]] %in% scores & data[[y_name]] %in% scores
  x <- data[[x_name]][use]
  y <- data[[y_name]][use]
  w <- data$wt_demog_cses[use]
  if (length(unique(x)) < 2 || length(unique(y)) < 2) {
    stop("Undefined correlation for ", x_name, " and ", y_name, " in this group.")
  }
  px <- weighted_margin(x, w)
  py <- weighted_margin(y, w)
  r <- stats::cov.wt(cbind(x, y), wt = w, cor = TRUE)$cor[1, 2]
  lo <- coupled_r(px, py, reverse_y = TRUE)
  hi <- coupled_r(px, py)
  stopifnot(lo <= r + 1e-10, hi >= r - 1e-10)
  bound <- if (r < 0) abs(lo) else hi
  list(n = length(x), eligible = nrow(data), px = px, py = py,
       r = r, lo = lo, hi = hi, bound = bound, share = r / bound)
}

screen <- function(groups) {
  rows <- vector("list", nrow(parties))
  for (i in seq_len(nrow(parties))) {
    pair <- lapply(groups, summarise_pair, parties$liking[i], parties$propensity[i])
    a <- pair[[1]]
    b <- pair[[2]]
    delta <- b$r - a$r
    mechanical <- (a$share + b$share) / 2 * (b$bound - a$bound)
    within <- (a$bound + b$bound) / 2 * (b$share - a$share)
    stopifnot(abs(delta - mechanical - within) < 1e-10)
    rows[[i]] <- data.frame(
      party = parties$party[i], n_A = a$n, n_B = b$n,
      valid_A = a$n / a$eligible, valid_B = b$n / b$eligible,
      TV_liking = sum(abs(b$px - a$px)) / 2,
      TV_propensity = sum(abs(b$py - a$py)) / 2,
      r_A = a$r, r_B = b$r, bound_A = a$bound, bound_B = b$bound,
      share_A = a$share, share_B = b$share,
      delta_r = delta, mechanical = mechanical, within = within
    )
  }
  do.call(rbind, rows)
}

cat("BES 2019 post-election survey. Positive CSES demographic weight.",
    "Row counts and valid fractions are unweighted; statistics are weighted.\n")
cat("A = very/fairly interested, B = not very/not at all interested (a03).\n")
interest <- list(bes[bes$a03 %in% 1:2, ], bes[bes$a03 %in% 3:4, ])
print(screen(interest), digits = 4, row.names = FALSE)
cat("\nA = male, B = female on self-described gender (y09).\n")
gender <- list(bes[bes$y09 %in% 1, ], bes[bes$y09 %in% 2, ])
print(screen(gender), digits = 4, row.names = FALSE)

# Do the two leading interest-group cases depend on weighting or on the
# changing set of respondents who answered each party's two items?
all_party_items <- c(parties$liking, parties$propensity)
complete_all <- Reduce(`&`, lapply(bes[all_party_items], function(x) x %in% scores))
common <- bes[complete_all, ]
common_interest <- list(common[common$a03 %in% 1:2, ], common[common$a03 %in% 3:4, ])
unweighted_interest <- lapply(interest, function(d) {
  d$wt_demog_cses <- 1
  d
})
cat("\nInterest contrast, sensitivity of all five pairs to sample and weights:\n")
for (method in c("unweighted", "common_respondents")) {
  groups <- if (method == "unweighted") unweighted_interest else common_interest
  cat(method, "\n")
  print(screen(groups)[c("party", "n_A", "n_B", "delta_r", "mechanical", "within")],
        digits = 4, row.names = FALSE)
}
