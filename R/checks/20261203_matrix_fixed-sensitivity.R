# Rscript R/checks/20261203_matrix_fixed-sensitivity.R
# Focused two-state comparison: one vs two correlated Gaussian factors.
# All procedures see the same data. Their second-eigenvalue cutoffs are trained
# on an independent two-factor sample. This is not permutation parallel analysis.
stopifnot(requireNamespace("Matrix", quietly=TRUE))
n <- 1000L
p <- 10L
epsilon <- .02
beta <- .10
n_train <- 399L
n_test <- 400L
extra <- c(.01,.025,.05,.10,.20,.40)
methods <- c("raw","split","split_identity","split_raw_target","split_nearest",
             paste0("nearest_then_I_",extra),paste0("nearest_then_raw_",extra))
levels <- c(5L,7L,7L,5L,5L,7L,5L,5L,7L,7L)
shift <- rep(c(1.5,-1.5),5L)
sorted <- vapply(seq_len(p), function(j) {
  cuts <- seq(-1.5,1.5,length.out=levels[j]-1L)+shift[j]
  counts <- diff(as.integer(c(0L, round(n*pnorm(cuts)), n)))
  rep(seq_len(levels[j]), counts)
}, integer(n))
hi <- cor(sorted)
lo <- cor(sorted, sorted[n:1,])
off <- upper.tri(diag(p))
axes <- cbind(rep(c(1,0),each=5L),rep(c(0,1),each=5L))/sqrt(5)
skew_contrast <- drop(shift - axes %*% crossprod(axes,shift))
skew_contrast <- skew_contrast / sqrt(sum(skew_contrast^2))
rms <- function(a,b) sqrt(mean((a[off]-b[off])^2))
roots <- function(s) eigen(s,symmetric=TRUE,only.values=TRUE)$values

generate <- function(q, seed) {
  set.seed(seed)
  f1 <- rnorm(n)
  extra <- rnorm(n)
  f2 <- if (q==2L) .65*f1 + sqrt(1-.65^2)*extra else f1
  latent <- cbind(matrix(f1,n,5),matrix(f2,n,5))
  load <- rep(c(.90,.32),each=5L)
  latent <- sweep(latent,2,load,"*") +
    sweep(matrix(rnorm(n*p),n),2,sqrt(1-load^2),"*")
  vapply(seq_len(p), function(j) sorted[rank(latent[,j],ties.method="first"),j], integer(n))
}

assess <- function(q, seed, check_loadings=FALSE) {
  x <- generate(q,seed)
  raw <- cor(x)
  split <- raw / ifelse(raw<0, abs(lo), hi)
  diag(split) <- 1
  raw_min <- min(roots(raw))
  split_min <- min(roots(split))
  # The raw-anchor experiment requires the observed scores to supply a feasible target.
  stopifnot(raw_min > epsilon)
  identity_repair <- raw_repair <- nearest <- split
  if (split_min < epsilon) {
    keep <- (1-epsilon)/(1-split_min)
    identity_repair <- (1-keep)*diag(p)+keep*split
    raw_path <- function(t) (1-t)*raw + t*split
    t <- uniroot(function(t) min(roots(raw_path(t)))-epsilon,c(0,1),tol=1e-12)$root
    raw_repair <- raw_path(t)
    # Affine change of variables converts the floor constraint into ordinary PSD.
    fit <- Matrix::nearPD((split-epsilon*diag(p))/(1-epsilon),corr=TRUE,
                          do2eigen=FALSE,eig.tol=1e-12,conv.tol=1e-10,maxit=1000)
    stopifnot(fit$converged)
    nearest <- epsilon*diag(p)+(1-epsilon)*as.matrix(fit$mat)
    stopifnot(rms(nearest,split)<=min(rms(identity_repair,split),rms(raw_repair,split))+1e-7)
  }
  matrices <- c(list(raw,split,identity_repair,raw_repair,nearest),
                lapply(extra,function(h) (1-h)*nearest+h*diag(p)),
                lapply(extra,function(h) (1-h)*nearest+h*raw))
  # Reuse a fit when several repairs returned the identical matrix.
  fitted <- list()
  if (check_loadings) {
    for (s in unique(matrices)) {
      if (min(roots(s)) < epsilon-1e-7) next
      starts <- cbind((1-1/p)/diag(solve(s)),rep(.25,p),rep(.75,p))
      fa <- tryCatch(stats::factanal(covmat=s,factors=2L,rotation="none",start=starts),
                     error=function(e) NULL)
      converged <- !is.null(fa) && isTRUE(fa$converged)
      proper <- converged && all(fa$uniquenesses > .00501)
      cosine <- NA_real_
      skew_overlap <- NA_real_
      if (q==2L && proper) {
        fitted_axes <- qr.Q(qr(unclass(fa$loadings)))
        angles <- svd(crossprod(axes,fitted_axes),nu=0)
        cosine <- angles$d[2L]
        worst_direction <- drop(fitted_axes %*% angles$v[,2L])
        skew_overlap <- abs(sum(worst_direction * skew_contrast))
      }
      fitted[[length(fitted)+1L]] <- list(matrix=s,converged=converged,proper=proper,
                                         cosine=cosine,skew_overlap=skew_overlap)
    }
  }
  out <- do.call(rbind,lapply(seq_along(matrices),function(j) {
    s <- matrices[[j]]
    eig <- roots(s)
    usable <- min(eig)>=epsilon-1e-7
    if(j>=3L) stopifnot(usable)
    converged <- proper <- FALSE
    cosine <- NA_real_
    skew_overlap <- NA_real_
    if (check_loadings && usable) {
      idx <- which(vapply(fitted,function(f) identical(f$matrix,s),logical(1)))
      stopifnot(length(idx)==1L)
      fit <- fitted[[idx]]
      converged <- fit$converged
      proper <- fit$proper
      cosine <- fit$cosine
      skew_overlap <- fit$skew_overlap
    }
    data.frame(method=methods[j],usable=usable,score=if (usable) eig[2] else -Inf,
               cost_split=rms(s,split),converged=converged,proper=proper,cosine=cosine,
               skew_overlap=skew_overlap)
  }))
  out
}

run <- function(q,seeds,check_loadings=FALSE) {
  draws <- parallel::mclapply(seeds,function(s) assess(q,s,check_loadings),
                mc.cores=if (.Platform$OS.type=="windows") 1L else 4L,mc.set.seed=FALSE)
  stopifnot(all(vapply(draws,is.data.frame,logical(1))))
  do.call(rbind,draws)
}
train <- run(2L,seq_len(n_train)+20260000L,check_loadings=TRUE)
# Paired one- and two-factor test samples share latent draws and residuals;
# only the dependence between the two blocks changes. Training seeds are disjoint.
one <- run(1L,seq_len(n_test)+20280000L,check_loadings=TRUE)
two <- run(2L,seq_len(n_test)+20280000L,check_loadings=TRUE)
cat("10 fixed-margin mixed 5/7 items, alternating strong skews, n=1000.\n")
cat("Block loadings .90/.32 in both populations. Block dependence 1 versus .65.\n")
cat("399 two-factor calibration draws; 400 independent test draws per truth.\n")
cat("Positive = usable matrix (minimum eigenvalue >= .02, numerical tolerance 1e-7) and second root above cutoff.\n")
cat("All percentages use all draws unless labelled conditional. No positive on an unusable input.\n")
cat("Costs are off-diagonal RMS distances to the sample sign-specific matrix; nearest uses equal weights.\n")
cat("After minimum repair, also examine additional mixing fractions .01, .025, .05, .10, .20, .40 towards I or raw.\n")
cat("FA check: ML common-factor fit from three deterministic starts, two factors supplied on usable inputs; regular = converged, all uniquenesses > .00501.\n")
eligible <- tapply(train$proper,train$method,mean)>=1-beta
train_cost <- tapply(train$cost_split,train$method,mean)
best <- names(which.min(train_cost[eligible]))
cat("Least mean split distortion among grid candidates meeting fitted calibration coverage:",best,"\n")
for (m in methods) {
  tr <- subset(train,method==m)
  a <- subset(one,method==m)
  b <- subset(two,method==m)
  k <- floor((n_train+1L)*beta)
  cutoff <- sort(tr$score)[k]
  cat("\n",m,"\n",sep="")
  print(round(c(train_usable_pct=100*mean(tr$usable),one_usable_pct=100*mean(a$usable),
                two_usable_pct=100*mean(b$usable),
                one_cost=mean(a$cost_split),two_cost=mean(b$cost_split),
                one_max_cost=max(a$cost_split),two_max_cost=max(b$cost_split),
                two_converged_pct=100*mean(b$converged),two_regular_fit_pct=100*mean(b$proper),
                two_cosine_on_regular=median(b$cosine,na.rm=TRUE)),4))
  fit_cutoff <- sort(ifelse(tr$proper,tr$score,-Inf))[k]
  if (is.finite(fit_cutoff)) {
    print(round(c(train_regular_coverage_pct=100*mean(tr$proper), fit_cutoff=fit_cutoff,
                  fit_gate_test_false_positive_pct=100*mean(a$proper & a$score>fit_cutoff),
                  fit_gate_test_sensitivity_pct=100*mean(b$proper & b$score>fit_cutoff)),4))
  } else {
    cat(sprintf("Fitted-solution target unattainable on calibration data: regular two-factor fits %.2f%%.\n",
                100*mean(tr$proper)))
  }
  if (!is.finite(cutoff)) {
    cat("Target unattainable on training draws by thresholding usable matrices.\n")
    next
  }
  detect_one <- a$score>cutoff
  detect_two <- b$score>cutoff
  print(round(c(score_cutoff=cutoff,train_sensitivity_pct=100*mean(tr$score>cutoff),
                heldout_false_positive_pct=100*mean(detect_one),
                heldout_sensitivity_pct=100*mean(detect_two),
                one_exact_usable_pct=100*mean(a$usable & !detect_one),
                two_exact_and_regular_fit_pct=100*mean(detect_two & b$proper)),4))
}

# Each run returns one row per method per seed, in seed order. Compare the
# two loading spaces on exactly the same two-factor surveys.
raw_two <- subset(two, method == "raw")
split_two <- subset(two, method == "split")
stopifnot(nrow(raw_two) == n_test, nrow(split_two) == n_test)
both_regular <- raw_two$proper & split_two$proper
cat("\nLoading recovery on the same two-factor test surveys.\n")
cat(sprintf("Both fits regular: %d/%d. Median worst-direction cosine on these surveys: raw %.4f, split %.4f.\n",
            sum(both_regular), n_test, median(raw_two$cosine[both_regular]),
            median(split_two$cosine[both_regular])))
cat(sprintf("Median absolute overlap of the worst fitted direction with the skew contrast outside the true loading space on those same surveys: raw %.4f, split %.4f.\n",
            median(raw_two$skew_overlap[both_regular]),median(split_two$skew_overlap[both_regular])))
