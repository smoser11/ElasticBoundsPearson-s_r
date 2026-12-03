# Run from the repository root:
# Rscript R/checks/20261203_matrix_mixed-levels.R > R/checks/20261203_matrix_mixed-levels_output.txt
# Mixed-category extension of the 19 November ten-item and 2 December fixed-margin checks.
stopifnot(requireNamespace("pbivnorm", quietly = TRUE),
          requireNamespace("mvtnorm", quietly = TRUE))
n <- 1000L
p <- 10L
reps <- 100L
null_reps <- 200L
phi <- .30
layouts <- list(all3 = rep(3L, p), all5 = rep(5L, p), all7 = rep(7L, p),
                mixed57 = c(5L,7L,7L,5L,5L,7L,5L,5L,7L,7L))
shifts <- list(symmetric = rep(0, p), same = rep(1.5, p),
               crossed = rep(c(1.5,-1.5), p/2), aligned = rep(c(1.5,-1.5), each=p/2),
               mixed_strength = rep(c(0,.75,-.75,1.5,-1.5),2L))
design <- data.frame(q=c(1L,1L,1L,2L,2L,2L,3L,3L,3L),
                     loading=c(".50",".70",".90",".70",".90","weak",".70",".90","weak"))
methods <- c("Pearson","U1","U3","split","tight","polychoric")
pairs <- which(upper.tri(diag(p)), arr.ind=TRUE)

# The November threshold spacing is retained. Ranks impose the rounded category
# counts exactly, so all replicates in a marginal condition share the same PA null.
category_counts <- function(k, shift) {
  thresholds <- seq(-1.5, 1.5, length.out=k-1L) + shift
  diff(as.integer(c(0, round(n * pnorm(thresholds)), n)))
}

# Two-step polychoric likelihood, as in Olsson (1979). Cache thresholds and the
# boundary CDF values because every contingency table has these exact margins.
pair_estimator <- function(nx, ny) {
  kx <- length(nx)
  ky <- length(ny)
  fx <- c(0, cumsum(nx)/sum(nx))
  fy <- c(0, cumsum(ny)/sum(ny))
  corners <- matrix(0, kx+1L, ky+1L)
  corners[kx+1L, ] <- fy
  corners[, ky+1L] <- fx
  tx <- rep(qnorm(fx[2:kx]), ky-1L)
  ty <- rep(qnorm(fy[2:ky]), each=kx-1L)
  function(counts) {
    used <- counts > 0
    log_likelihood <- function(rho) {
      corners[2:kx, 2:ky] <- pbivnorm::pbivnorm(tx, ty, rho)
      prob <- corners[-1,-1] - corners[-(kx+1L),-1] -
        corners[-1,-(ky+1L)] + corners[-(kx+1L),-(ky+1L)]
      sum(counts[used] * log(pmax(prob[used], 1e-300)))
    }
    optimize(log_likelihood, c(-.9999,.9999), maximum=TRUE, tol=1e-5)$maximum
  }
}

# Independent numerical check: integrate each occupied rectangle directly.
# Zero-count cells contribute zero log likelihood, even if their probability
# underflows to zero in a tail. Calibration and signal use the same estimator.
reference_polychoric <- function(tbl) {
  cuts <- function(counts) c(-Inf, qnorm(head(cumsum(counts),-1L)/sum(counts)), Inf)
  xcut <- cuts(rowSums(tbl))
  ycut <- cuts(colSums(tbl))
  cells <- which(tbl > 0, arr.ind=TRUE)
  log_likelihood <- function(rho) {
    corr <- matrix(c(1,rho,rho,1),2L)
    prob <- vapply(seq_len(nrow(cells)),function(h) {
      i <- cells[h,1]
      j <- cells[h,2]
      as.numeric(mvtnorm::pmvnorm(c(xcut[i],ycut[j]),c(xcut[i+1L],ycut[j+1L]),corr=corr))
    },numeric(1))
    sum(tbl[cells] * log(pmax(prob,1e-300)))
  }
  optimize(log_likelihood,c(-.9999,.9999),maximum=TRUE,tol=1e-6)$maximum
}

latent_ranks <- function(cell, rep_id) {
  # Common draws pair methods, marginal conditions and loading settings.
  set.seed(300000L + 1000L * cell$q + rep_id)
  block <- switch(cell$q, rep(1L,p), rep(1:2,each=5L), rep(1:3,c(4L,3L,3L)))
  loading <- if (cell$loading == "weak") ifelse(block==cell$q,.50,.90) else
    rep(as.numeric(cell$loading),p)
  common <- rnorm(n)
  factors <- sqrt(phi)*common + sqrt(1-phi)*matrix(rnorm(n*cell$q), n)
  noise <- matrix(rnorm(n*p), n)
  scores <- sweep(factors[,block,drop=FALSE],2,loading,"*") +
    sweep(noise,2,sqrt(1-loading^2),"*")
  apply(scores,2,rank, ties.method="first")
}

run_condition <- function(scale_name, shape_name) {
  levels <- layouts[[scale_name]]
  counts <- Map(category_counts, levels, shifts[[shape_name]])
  stopifnot(all(unlist(counts)>0L))
  sorted <- vapply(seq_len(p), function(j) rep(seq_len(levels[j]), counts[[j]]), integer(n))
  hi <- cor(sorted)
  lo <- cor(sorted, sorted[n:1,])
  width <- hi-lo
  estimators <- lapply(seq_len(nrow(pairs)), function(h)
    pair_estimator(counts[[pairs[h,1]]], counts[[pairs[h,2]]]))
  # Columns 1 and 2 are a five-by-seven pair in the mixed condition.
  analyse <- function(x, reference=FALSE) {
    for (j in seq_len(p)) stopifnot(identical(tabulate(x[,j],levels[j]),counts[[j]]))
    raw <- cor(x)
    stopifnot(all(raw >= lo-1e-9), all(raw <= hi+1e-9))
    pc <- diag(p)
    ref_diff <- 0
    for (h in seq_len(nrow(pairs))) {
      i <- pairs[h,1]
      j <- pairs[h,2]
      tbl <- matrix(tabulate(x[,i] + levels[i]*(x[,j]-1L), levels[i]*levels[j]), levels[i])
      if (i==1L && j==2L) {
        stopifnot(all(rowSums(tbl)==counts[[i]]),all(colSums(tbl)==counts[[j]]))
      }
      pc[i,j] <- pc[j,i] <- estimators[[h]](tbl)
      if (reference && i==1L && j %in% c(2L,3L,6L)) {
        ref_diff <- max(ref_diff, abs(pc[i,j] - reference_polychoric(tbl)))
      }
    }
    stopifnot(is.finite(ref_diff), ref_diff < .001)
    mats <- list(Pearson=raw, U1=raw/width, U3=2*raw/width,
                 split=raw/ifelse(raw<0,abs(lo),hi), tight=2*(raw-lo)/width-1,
                 polychoric=pc)
    eigenvalues <- vapply(mats, function(a) {
      diag(a) <- 1
      eigen(a,symmetric=TRUE,only.values=TRUE)$values
    }, numeric(p))
    stopifnot(all(is.finite(eigenvalues)))
    list(ev=eigenvalues, pair=vapply(mats,function(a) a[1,2],numeric(1)), diff=ref_diff)
  }

  map_reps <- function(ids, f) {
    out <- parallel::mclapply(ids, f, mc.cores=if (.Platform$OS.type=="windows") 1L else 4L,
                              mc.set.seed=FALSE)
    errors <- which(!vapply(out,is.list,logical(1)))
    if (length(errors)) stop(sprintf("Worker for job %d: %s",ids[errors[1]],out[[errors[1]]]))
    out
  }
  null <- map_reps(seq_len(null_reps), function(b) {
    set.seed(200000L+b)
    analyse(apply(sorted,2,sample), reference=b==1L)
  })
  null_ev <- simplify2array(lapply(null,"[[","ev"))
  cutoff <- apply(null_ev,c(1,2),quantile,probs=.95,names=FALSE)
  cmp <- function(x,y) abs(x-y) < 1e-12
  stopifnot(all(cmp(cutoff[,"U1"], (1+cutoff[,"U3"])/2)))
  results <- map_reps(seq_len(nrow(design)*reps), function(i) {
    cell <- design[(i-1L)%/%reps+1L,]
    b <- (i-1L)%%reps+1L
    ranks <- latent_ranks(cell,b)
    x <- vapply(seq_len(p),function(j) sorted[ranks[,j],j],integer(n))
    ans <- analyse(x,reference=b==1L)
    ev <- ans$ev
    k <- apply(ev > cutoff,2,function(pass) match(FALSE,pass,nomatch=p+1L)-1L)
    tol <- 1e-8 * apply(abs(ev),2,max)
    stopifnot(k["U1"] == k["U3"])
    pd <- ev[p,] > tol
    df <- data.frame(q=cell$q, loading=cell$loading, method=methods,
                     second=k>=2L, under=k<cell$q, over=k>cell$q, correct=k==cell$q,
                     indefinite=ev[p,] < -tol, singular=apply(abs(ev),2,min)<=tol,
                     joint=pd & k==cell$q, pair=ans$pair)
    list(df=df, diff=ans$diff)
  })
  observed <- do.call(rbind,lapply(results,"[[","df"))
  rates <- aggregate(100*observed[c("second","under","over","correct","indefinite","singular","joint")],
                     observed[c("q","loading","method")],mean)
  pair <- aggregate(pair~q+loading+method,observed,mean)
  maximum_difference <- max(vapply(c(null,results),"[[",numeric(1),"diff"))
  list(rates=cbind(scale=scale_name,shape=shape_name,rates),
       pair=cbind(scale=scale_name,shape=shape_name,pair),
       geometry=data.frame(scale=scale_name,shape=shape_name,
                           X1=paste(counts[[1]],collapse="/"), X2=paste(counts[[2]],collapse="/"),
                           L12=lo[1,2],U12=hi[1,2],L13=lo[1,3],U13=hi[1,3],
                           max_reference_diff=maximum_difference))
}

cells <- expand.grid(scale=names(layouts),shape=names(shifts),stringsAsFactors=FALSE)
runs <- lapply(seq_len(nrow(cells)),function(i) {
  message(sprintf("Condition %d/%d: %s, %s",i,nrow(cells),cells$scale[i],cells$shape[i]))
  run_condition(cells$scale[i],cells$shape[i])
})
collect <- function(key) do.call(rbind,lapply(runs,"[[",key))
rates <- collect("rates")
pair <- collect("pair")
geometry <- collect("geometry")

cat("10 items, 1000 respondents, Gaussian factors, factor correlation .30, complete unweighted data.\n")
cat("100 replicates per factor/loading cell, 200 independent column permutations per scale/shape.\n")
cat("Factors occupy contiguous blocks (5/5 or 4/3/3); weak = .90 except the last factor at .50.\n")
cat("same = all thresholds shifted +1.5; crossed = alternating +1.5/-1.5; aligned = first five +1.5, last five -1.5.\n")
cat("mixed_strength = shifts 0, +.75, -.75, +1.5, -1.5 repeated twice, with symmetric and differently skewed items in the same battery.\n")
cat("All counts and rectangular pair margins were checked on every signal and null draw.\n")
cat("Pairwise polychorics use unsmoothed two-step ML, cross-checked by direct mvtnorm rectangle integration on 3 pairs in the first draw of every signal cell and null series.\n")
cat("Percentages use all replicates; all matrix estimates finite. joint = numerically PD and exactly q components.\n\n")
cat("A. Marginal counts, bounds for items 1/2 and 1/3, and polychoric validation (CSV)\n")
write.csv(geometry, row.names=FALSE, quote=FALSE)
cat("\nB. Component retention and matrix outcomes by design (CSV)\n")
write.csv(rates, row.names=FALSE, quote=FALSE)
cat("\nC. Mean pairwise estimates for items 1 and 2, five-by-seven design (CSV)\n")
write.csv(subset(pair, scale=="mixed57"),row.names=FALSE,quote=FALSE)
