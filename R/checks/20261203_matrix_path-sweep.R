# Run from the repo root: Rscript R/checks/20261203_matrix_path-sweep.R
# Fixed margins in every generated battery and every randomisation.
library(ggplot2)
n <- 1000L
p <- 10L
reps <- 160L
null_reps <- 399L
protected_reps <- 200L
epsilon <- .02
grid <- seq(0, 1, by = .125)
settings <- rbind(data.frame(path = "S(t)", value = grid),
                  data.frame(path = "A(c)", value = grid))
levels_per_item <- c(5L,7L,7L,5L,5L,7L,5L,5L,7L,7L)
shifts <- list(Symmetric = rep(0,p), Same = rep(1.5,p),
               Alternating = rep(c(1.5,-1.5),5L), Block = rep(c(1.5,-1.5),each=5L))
off <- upper.tri(diag(p))
roots <- function(x) eigen(x, symmetric=TRUE, only.values=TRUE)$values
rms <- function(x) sqrt(mean(x[off]^2))
output_stem <- "R/checks/20261203_matrix_path-sweep"
figure_stem <- "output/figures/20261203_matrix_path-sweep"

design <- function(q) {
  block <- switch(q, rep(1L,p), rep(1:2,each=5L), rep(1:3,c(4L,3L,3L)))
  loading <- if (q <= 2L) rep(c(.90,.32),each=5L) else c(rep(.90,4),rep(.65,3),rep(.40,3))
  lambda <- matrix(0,p,q)
  lambda[cbind(seq_len(p),block)] <- loading
  list(block=block, loading=loading, axes=qr.Q(qr(lambda)))
}

signal <- function(q, id, sorted) {
  set.seed(710000L + id)
  d <- design(q)
  common <- rnorm(n)
  independent <- matrix(rnorm(n*3L),n)
  factors <- sqrt(.65)*common + sqrt(.35)*independent
  errors <- matrix(rnorm(n*p),n)
  z <- sweep(factors[,d$block,drop=FALSE],2L,d$loading,"*") +
    sweep(errors,2L,sqrt(1-d$loading^2),"*")
  vapply(seq_len(p),function(j) sorted[rank(z[,j],ties.method="first"),j],integer(n))
}

matrices <- function(x, hi, lo) {
  raw <- cor(x)
  stopifnot(all(raw <= hi+1e-9), all(raw >= lo-1e-9))
  split <- raw / ifelse(raw < 0, abs(lo), hi)
  diag(split) <- 1
  raw_path <- lapply(grid,function(t) (1-t)*raw+t*split)
  identity_path <- lapply(grid,function(c) (1-c)*diag(p)+c*split)
  c(raw_path,identity_path)
}

regular_model <- function(s, k) {
  # Zero retained components means no common loadings to interpret.
  if (k == 0L || (p-k)^2 < p+k) return(NULL)
  starts <- cbind((1-1/p)/diag(solve(s)),rep(.25,p),rep(.75,p))
  fit <- tryCatch(stats::factanal(covmat=s, factors=k, rotation="none", start=starts),
                  error=function(e) NULL)
  if (is.null(fit) || !isTRUE(fit$converged) || any(fit$uniquenesses <= .00501)) return(NULL)
  unclass(fit$loadings)
}

run_shape <- function(shape, item_levels=levels_per_item, pair_costs=FALSE) {
  counts <- Map(function(k, shift) {
    cuts <- seq(-1.5,1.5,length.out=k-1L)+shift
    diff(as.integer(c(0,round(n*pnorm(cuts)),n)))
  }, item_levels, shifts[[shape]])
  sorted <- vapply(seq_len(p),function(j) rep(seq_len(item_levels[j]),counts[[j]]),integer(n))
  hi <- cor(sorted)
  lo <- cor(sorted,sorted[n:1L,])
  checked_matrices <- function(x) {
    for (j in seq_len(p)) stopifnot(identical(tabulate(x[,j],item_levels[j]),counts[[j]]))
    matrices(x,hi,lo)
  }
  pair_levels <- outer(item_levels,item_levels,function(a,b) paste(pmin(a,b),pmax(a,b),sep="x"))[off]
  by_format <- split(seq_along(pair_levels),pair_levels)
  spectra <- function(mats) vapply(mats,roots,numeric(p))
  null <- lapply(seq_len(null_reps),function(id) {
    set.seed(810000L+id)
    spectra(checked_matrices(apply(sorted,2L,sample)))
  })
  cutoffs <- apply(simplify2array(null),c(1L,2L),quantile,probs=.95,names=FALSE)
  count <- function(ev) apply(ev > cutoffs+1e-12,2L,function(pass)
    match(FALSE,pass,nomatch=p+1L)-1L)
  summarise_survey <- function(q,id) {
    mats <- checked_matrices(signal(q,id,sorted))
    ev <- spectra(mats)
    k <- count(ev)
    good <- ev[p,] >= epsilon-1e-9
    stopifnot(all(k[settings$path=="A(c)" & settings$value>0] == k[length(grid)]),
              k[length(grid)+1L] == 0L)
    raw <- mats[[1]]
    split <- mats[[length(grid)]]
    truth <- design(q)$axes
    # Remove true factor directions from the signed marginal-shift contrast.
    # This is a simulation diagnostic. The adjustment selector cannot see it.
    shift_contrast <- shifts[[shape]] - truth %*% crossprod(truth,shifts[[shape]])
    contrast_norm <- sqrt(sum(shift_contrast^2))
    fits <- vector("list",length(mats))
    for (j in which(good & k>0L)) {
      if (j == length(mats)) fits[j] <- fits[length(grid)] else
        fits[j] <- list(regular_model(mats[[j]],k[j]))
    }
    regular <- !vapply(fits,is.null,logical(1))
    cosine <- rep(NA_real_,length(mats))
    skew_overlap <- rep(NA_real_,length(mats))
    for (j in which(regular & k==q)) {
      basis <- qr.Q(qr(fits[[j]]))
      angles <- svd(crossprod(truth,basis),nu=0)
      cosine[j] <- angles$d[q]
      if (contrast_norm > 1e-9) {
        worst <- basis %*% angles$v[,q]
        skew_overlap[j] <- abs(sum(worst * shift_contrast)) / contrast_norm
      }
    }
    d <- data.frame(settings,q=q,id=id,estimate=k,over=k>q,under=k<q,correct=k==q,
                    floor=good,fit=regular,correct_fit=regular & k==q,cosine=cosine,skew_overlap=skew_overlap,
                    recovery=!is.na(cosine) & cosine>=.80,
                    raw_rms=vapply(mats,function(s) rms(s-raw),numeric(1)),
                    split_rms=vapply(mats,function(s) rms(s-split),numeric(1)))
    if (pair_costs) {
      difference <- vapply(mats,function(s) (s-raw)[off],numeric(sum(off)))
      for (label in names(by_format)) {
        d[[paste0("pair_",label)]] <- sqrt(colMeans(difference[by_format[[label]],,drop=FALSE]^2))
      }
    }
    # The selector sees only the selected count, matrix and fit checks.
    # Failure anywhere on the chosen grid is retained in the denominator.
    choose <- function(path) {
      eligible <- which(d$path==path & d$fit)
      if (length(eligible)) {
        row <- d[tail(eligible,1L),]
      } else {
        row <- d[1L,]
        row[,c("value","estimate","over","under","correct","floor","cosine","skew_overlap","raw_rms","split_rms")] <- NA
        row[,c("fit","correct_fit","recovery")] <- FALSE
      }
      row$path <- paste("adaptive",path)
      row
    }
    rbind(d,choose("S(t)"),choose("A(c)"))
  }
  cells <- expand.grid(q=1:3,id=seq_len(reps))
  draws <- parallel::mclapply(seq_len(nrow(cells)),function(i)
    summarise_survey(cells$q[i],cells$id[i]),mc.cores=if (.Platform$OS.type=="windows") 1L else 4L,
    mc.set.seed=FALSE)
  stopifnot(all(vapply(draws,is.data.frame,logical(1))))
  obs <- do.call(rbind,draws)
  # Preserve the whole 5 x 7 empirical table for items 1 and 2, and
  # eliminate cross-item dependence elsewhere by independent permutations.
  template <- signal(2L,9001L,sorted)
  joint <- table(template[,1],template[,2])
  protected <- vapply(seq_len(protected_reps),function(id) {
    set.seed(910000L+id)
    x <- apply(template,2L,sample)
    x[,1:2] <- template[sample.int(n),1:2]
    stopifnot(identical(unname(table(x[,1],x[,2])),unname(joint)))
    count(spectra(checked_matrices(x)))
  },integer(nrow(settings)))
  list(cutoffs=cutoffs,obs=transform(obs,shape=shape),
       protected=data.frame(shape=shape, settings, pair_r=cor(template[,1],template[,2]),
                            mean_dimensions=rowMeans(protected), second=rowMeans(protected>=2L)))
}

# Source this file to reuse the design and fitting code in follow-up checks.
if (sys.nframe() == 0L) {
runs <- lapply(names(shifts),function(shape) {
  message("Running ",shape)
  run_shape(shape)
})
obs <- do.call(rbind,lapply(runs,"[[","obs"))
fixed <- subset(obs,!startsWith(path,"adaptive"))
adaptive <- subset(obs,startsWith(path,"adaptive"))
by_group <- function(d, columns) {
  groups <- split(d,interaction(d[columns],drop=TRUE))
  do.call(rbind,lapply(groups,function(x) {
    avg <- function(v) if (all(is.na(v))) NA_real_ else mean(v,na.rm=TRUE)
    metrics <- c("over","under","correct","floor","fit","correct_fit","recovery","raw_rms","split_rms")
    cbind(x[1L,columns,drop=FALSE], data.frame(n=nrow(x),median_value=median(x$value,na.rm=TRUE),
            cosine_when_correct_fit=median(x$cosine,na.rm=TRUE)),as.data.frame(lapply(x[metrics],avg)))
  }))
}
rates <- by_group(fixed,c("shape","q","path","value"))
selectors <- by_group(adaptive,c("shape","q","path"))
stopifnot(nrow(rates)==length(shifts)*3*nrow(settings),all(rates$n==reps),
          all(abs(rates$over+rates$under+rates$correct-1)<1e-10),
          all(rates$recovery<=rates$correct_fit & rates$correct_fit<=rates$fit & rates$fit<=rates$floor))
matched <- subset(fixed,path=="S(t)" & value %in% c(0,1))
paired <- merge(subset(matched,value==0),subset(matched,value==1),by=c("shape","q","id"),
                suffixes=c("_raw","_split"))
pair_stats <- do.call(rbind,lapply(split(paired,interaction(paired$shape,paired$q)),function(x) {
  on_both <- x$correct_fit_raw & x$correct_fit_split
  delta <- as.numeric(x$recovery_split)-as.numeric(x$recovery_raw)
  data.frame(shape=x$shape[1],q=x$q[1],both_correct_regular=sum(on_both),
             raw_cosine=median(x$cosine_raw[on_both]),split_cosine=median(x$cosine_split[on_both]),
             raw_skew_overlap=median(x$skew_overlap_raw[on_both]),
             split_skew_overlap=median(x$skew_overlap_split[on_both]),
             recovery_gain=mean(delta),paired_mcse=sd(delta)/sqrt(nrow(x)))
}))
# A varying bivariate table with fixed margins and an odds-ratio parameter.
# Fisher's conditional law weights the ordinary hypergeometric by theta^a.
binary_draws <- function(theta) {
  total <- 100L
  row_yes <- 35L
  col_yes <- 45L
  a <- seq.int(max(0L,row_yes+col_yes-total),min(row_yes,col_yes))
  weights <- dhyper(a,row_yes,total-row_yes,col_yes,log=TRUE) + a*log(theta)
  prob <- exp(weights-max(weights))
  prob <- prob/sum(prob)
  set.seed(940000L+theta)
  x <- sample(a,4000L,replace=TRUE,prob=prob)
  cells <- cbind(x,row_yes-x,col_yes-x,total-row_yes-col_yes+x)
  stopifnot(all(rowSums(cells)==total),all(cells[,1]+cells[,2]==row_yes),
            all(cells[,1]+cells[,3]==col_yes),all(cells>=0))
  data.frame(model_odds_ratio=theta,draws=length(x),distinct_tables=length(unique(x)),
             expected_both_yes=sum(a*prob),mean_both_yes=mean(x),
             mcse_both_yes=sd(x)/sqrt(length(x)))
}
binary <- do.call(rbind,lapply(c(1L,4L),binary_draws))
out <- file(paste0(output_stem,"_output.txt"),"w")
for (entry in list(list("Fixed settings",rates),list("Adaptive rules",selectors),
                   list("Both endpoints on the same surveys",pair_stats),
                   list("Preserved pair randomisation",do.call(rbind,lapply(runs,"[[","protected"))),
                   list("Fixed-margin binary odds-ratio simulation",binary))) {
  writeLines(entry[[1]],out)
  write.table(entry[[2]],out,sep="\t",row.names=FALSE,quote=FALSE)
}
close(out)

plot_shape <- function(shape_name) {
  d <- subset(rates,shape==shape_name)
  titles <- c(correct="Correct count (%)",floor="Clears floor (%)",recovery="Count, fit and directions (%)",
              raw_rms="RMS from Pearson",split_rms="RMS from split")
  long <- do.call(rbind,lapply(names(titles),function(key) {
    y <- d[[key]]
    if (key %in% c("correct","floor","recovery")) y <- 100*y
    data.frame(d[c("path","value","q")],metric=titles[[key]],y=y)
  }))
  long$metric <- factor(long$metric,levels=unname(titles))
  long$q <- factor(long$q,levels=1:3,labels=c("One true factor","Two true factors","Three true factors"))
  segments <- subset(long,!(path=="A(c)" & value==0 &
                      metric %in% c("Correct count (%)","Count, fit and directions (%)")))
  percent_range <- subset(long,!startsWith(as.character(metric),"RMS"))
  ggplot(long,aes(value,y,colour=path,linetype=path,group=path))+
    geom_blank(data=transform(percent_range,y=0))+
    geom_blank(data=transform(percent_range,y=100))+
    geom_line(data=segments,linewidth=.8)+geom_point(size=1.3)+
    facet_grid(metric~q,scales="free_y",switch="y")+
    scale_colour_manual(values=c("A(c)"="#B74C16","S(t)"="#005B83"),
                       labels=c("A(c)"="Identity to split (c)","S(t)"="Pearson to split (t)"))+
    scale_linetype_manual(values=c("A(c)"="dashed","S(t)"="solid"),
                          labels=c("A(c)"="Identity to split (c)","S(t)"="Pearson to split (t)"))+
    scale_x_continuous(breaks=c(0,.25,.5,.75,1))+
    labs(title=paste(shape_name,"item margins"),subtitle="Ten mixed 5/7-category items. Each point uses 160 surveys of 1,000 respondents.",
         x="Fraction of the full bound adjustment along each path",y=NULL,colour=NULL,linetype=NULL,
         caption="Directions pass when the worst loading-space cosine reaches .80.\nCount, fit and directions uses all surveys. At c = 0 the identity has no retained components.")+
    theme_minimal(base_size=11)+theme(legend.position="top",strip.text.y.left=element_text(angle=0),
      panel.grid.minor=element_blank(),plot.caption=element_text(hjust=0))
}
plot_tradeoffs <- function(rates) {
  d <- subset(rates,q==2 & floor >= .95)
  d <- d[order(d$shape,d$path,d$value),]
  tol <- 1e-12
  d$frontier <- vapply(seq_len(nrow(d)),function(i) {
    other <- subset(d,shape==d$shape[i])
    close <- other$raw_rms <= d$raw_rms[i]+tol
    accurate <- other$recovery >= d$recovery[i]-tol
    better <- other$raw_rms < d$raw_rms[i]-tol | other$recovery > d$recovery[i]+tol
    !any(close & accurate & better)
  },logical(1))
  ggplot(d,aes(raw_rms,100*recovery,colour=path,shape=path))+
    geom_point(size=2.8,alpha=.85)+
    geom_point(data=subset(d,frontier),shape=1,size=5.2,colour="black",stroke=.6)+
    facet_wrap(~shape,nrow=2)+
    scale_colour_manual(values=c("A(c)"="#B74C16","S(t)"="#005B83"),
                        labels=c("A(c)"="Identity to split","S(t)"="Pearson to split"))+
    scale_shape_manual(values=c("A(c)"=17,"S(t)"=16),
                       labels=c("A(c)"="Identity to split","S(t)"="Pearson to split"))+
    labs(title="Recovering two factors as the associations move away from Pearson",
         subtitle="Each point is one grid setting. Upper left favours both outcomes. Rings mark the empirical frontier.",
         x="Mean RMS change from scored Pearson correlations",y="Correct count, regular fit and aligned loading space (%)",
         colour=NULL,shape=NULL,
         caption="Each panel uses 160 matched surveys. Eligibility requires the .02 matrix floor on at least 95% of surveys.\nA ring means no eligible setting was at least as good on both outcomes and better on one. Sampling uncertainty can change the frontier.")+
    theme_minimal(base_size=12)+theme(legend.position="top",panel.grid.minor=element_blank(),
                                      plot.caption=element_text(hjust=0))
}
pdf(paste0(figure_stem,".pdf"),width=10,height=8.7)
for (shape in names(shifts)) print(plot_shape(shape))
print(plot_tradeoffs(rates))
invisible(dev.off())
ggsave(paste0(figure_stem,".png"),plot_tradeoffs(rates),width=10,height=7,dpi=140)
}
