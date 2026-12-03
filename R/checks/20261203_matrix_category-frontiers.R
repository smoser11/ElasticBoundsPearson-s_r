# From the repo root: Rscript R/checks/20261203_matrix_category-frontiers.R
# Use --compute or --plot to reproduce only the tables or figures.
source("R/checks/20261203_matrix_path-sweep.R")
stem <- "R/checks/20261203_matrix_category-frontiers"
figure <- "output/figures/20261203_matrix_category-frontiers"
layouts <- list("5"=rep(5L,p),"7"=rep(7L,p),"11"=rep(11L,p),
                "5/7"=levels_per_item,"5/11"=ifelse(levels_per_item==5L,5L,11L),
                "7/11"=ifelse(levels_per_item==5L,7L,11L),
                "5/7/11"=c(5L,7L,11L,5L,11L,7L,5L,11L,7L,5L))
metrics <- c("correct","under","over","floor","fit","correct_fit","recovery","raw_rms","split_rms")
mode <- commandArgs(trailingOnly=TRUE)
stopifnot(!length(mode) || (length(mode)==1L && mode %in% c("--compute","--plot")))

# Direct sampling on a nontrivial fibre: exact univariate margins plus the
# high-by-high count of items 1 and 2. Remaining dependencies are randomised.
# Uniform labelled records on this fibre induce factorial weights on tables.
fibre_check <- function(item_levels,shape,cutoffs) {
  sorted <- vapply(seq_len(p),function(j) {
    cuts <- seq(-1.5,1.5,length.out=item_levels[j]-1L)+shifts[[shape]][j]
    nn <- diff(as.integer(c(0,round(n*pnorm(cuts)),n)))
    rep(seq_len(item_levels[j]),nn)
  },integer(n))
  x0 <- signal(2L,9001L,sorted)
  x <- x0[,1]; y <- x0[,2]
  high_x <- x > (item_levels[1]+1)/2
  high_y <- y > (item_levels[2]+1)/2
  cells <- table(factor(high_x,levels=c(FALSE,TRUE)),factor(high_y,levels=c(FALSE,TRUE)))
  hi <- cor(sorted); lo <- cor(sorted,sorted[n:1L,])
  margin_counts <- lapply(seq_len(p),function(j) tabulate(sorted[,j],item_levels[j]))
  results <- vapply(seq_len(protected_reps),function(b) {
    set.seed(1210000L+b)
    new_high <- rep(FALSE,n)
    for (flag in c(FALSE,TRUE)) {
      group <- which(high_x==flag)
      number <- sum(high_y[group])
      new_high[group[sample.int(length(group),number)]] <- TRUE
    }
    yp <- integer(n)
    for (flag in c(FALSE,TRUE)) {
      labels <- y[high_y==flag]
      yp[new_high==flag] <- labels[sample.int(length(labels))]
    }
    xx <- apply(x0,2,sample)
    xx[,1] <- x; xx[,2] <- yp
    stopifnot(sum(high_x & new_high)==sum(high_x & high_y),
              all((yp > (item_levels[2]+1)/2)==new_high))
    for (j in seq_len(p)) stopifnot(identical(tabulate(xx[,j],item_levels[j]),margin_counts[[j]]))
    m <- matrices(xx,hi,lo)
    retained <- function(idx) match(FALSE,roots(m[[idx]]) > cutoffs[,idx]+1e-12,nomatch=p+1L)-1L
    c(r=cor(x,yp),raw_count=retained(1L),split_count=retained(length(grid)))
  },numeric(3))
  data.frame(shape=shape,draws=protected_reps,HH=as.integer(cells[2,2]),
             LH=as.integer(cells[1,2]),HL=as.integer(cells[2,1]),LL=as.integer(cells[1,1]),
             original_r=cor(x,y),min_r=min(results["r",]),max_r=max(results["r",]),
             raw_second=mean(results["raw_count",]>=2),split_second=mean(results["split_count",]>=2))
}

compute <- function() {
  rates <- fibres <- list()
  for (layout in names(layouts)) for (shape in names(shifts)) {
    message("Layout ",layout,", ",shape)
    item_levels <- layouts[[layout]]
    r <- run_shape(shape,item_levels,pair_costs=TRUE)
    fixed <- subset(r$obs,path %in% settings$path)
    pair_cols <- names(fixed)[startsWith(names(fixed),"pair_")]
    groups <- fixed[c("q","path","value")]
    stats <- aggregate(fixed[c(metrics,pair_cols)],groups,mean)
    sizes <- outer(item_levels,item_levels,function(a,b) paste(pmin(a,b),pmax(a,b),sep="x"))[off]
    stopifnot(all(table(interaction(groups)) %in% c(0L,reps)),
              length(unique(sizes))==length(pair_cols),length(sizes)==45L)
    key <- paste(layout,shape)
    blocks <- lapply(c("all",names(table(sizes))),function(pair) {
      tmp <- stats[c("q","path","value",metrics)]
      tmp$distance <- if (pair=="all") tmp$raw_rms else stats[[paste0("pair_",pair)]]
      tmp$n_pairs <- if (pair=="all") length(sizes) else sum(sizes==pair)
      transform(tmp,layout=layout,shape=shape,pair=pair,replicates=reps)
    })
    rates[[key]] <- do.call(rbind,blocks)
    fibres[[key]] <- transform(fibre_check(item_levels,shape,r$cutoffs),layout=layout)
  }
  d <- do.call(rbind,rates)
  d$eligible <- d$floor >= .95
  d$frontier <- FALSE
  cell <- interaction(d[c("layout","shape","pair","q")],drop=TRUE)
  for (rows in split(which(d$eligible),cell[d$eligible])) {
    x <- d$distance[rows]
    y <- d$recovery[rows]
    tol <- 1e-12
    d$frontier[rows] <- vapply(seq_along(rows),function(i)
      !any(x<=x[i]+tol & y>=y[i]-tol & (x<x[i]-tol | y>y[i]+tol)),logical(1))
  }
  stopifnot(sum(d$pair=="all")==length(layouts)*length(shifts)*3L*nrow(settings),
            all(abs(d$correct+d$under+d$over-1)<1e-10),all(d$recovery<=d$correct_fit),
            all(d$correct_fit<=d$fit),all(d$fit<=d$floor))
  write.table(d,paste0(stem,"_output.txt"),sep="\t",row.names=FALSE,quote=FALSE)
  write.table(do.call(rbind,fibres),paste0(stem,"_fibre-output.txt"),sep="\t",row.names=FALSE,quote=FALSE)
}
if (!length(mode) || mode=="--compute") compute()

make_figures <- function() {
  all_rates <- read.delim(paste0(stem,"_output.txt"),colClasses=c(layout="character"))
  pair_order <- c("5x5","5x7","5x11","7x7","7x11","11x11")
  build <- function(d,comparison,overview=FALSE) {
    pair_view <- comparison=="pair"
    d$panel <- if (pair_view) {
      labels <- c("5 × 5","5 × 7","5 × 11","7 × 7","7 × 11","11 × 11")
      factor(d$pair,levels=pair_order,labels=labels)
    } else {
      factor(d$layout,levels=names(layouts),labels=c("All 5","All 7","All 11",
                                   "Mix 5 / 7","Mix 5 / 11","Mix 7 / 11","Mix 5 / 7 / 11"))
    }
    d$truth <- factor(d$q,levels=1:3,labels=c("1 factor","2 factors","3 factors"))
    yes <- subset(d,eligible)
    best <- unique(yes[yes$frontier,c("distance","recovery","panel","truth")])
    best <- best[order(best$truth,best$panel,best$distance),]
    scope_group <- interaction(best$panel,best$truth,drop=TRUE)
    steps <- best[ave(seq_len(nrow(best)),scope_group,FUN=length)>1L,]
    range_data <- unique(d[c("panel","truth")])
    range_data$distance <- 0
    range_data$lower <- 0
    # All panels in a truth row share their y scale. Across pages, the range
    # stays fixed for that truth, so small three-factor probabilities stay visible.
    maxima <- tapply(100*all_rates$recovery[all_rates$eligible],all_rates$q[all_rates$eligible],max)
    upper <- pmax(5,5*ceiling(maxima/5))
    range_data$upper <- unname(upper[as.integer(range_data$truth)])
    neg <- subset(d,!eligible)
    title <- if (overview) "Which pairwise changes buy better factor recovery?" else
      if (pair_view) "Changing the pair format used to measure distortion" else "Changing the response scales across the battery"
    shape <- switch(as.character(d$shape[1L]),Alternating="Alternating skew",Same="Same-direction skew",
                    Symmetric="Symmetric margins",Block="Skew grouped by item block")
    condition <- if (overview) shape else paste(shape,unique(d$truth),sep="   /   ")
    scope <- if (pair_view) "One mixed 5/7/11 battery. Recovery uses all ten items; distortion uses the pairs in each panel." else
      "Each panel is a different ten-item battery. Distortion uses all 45 item pairs."
    graph <- ggplot(yes,aes(distance,100*recovery))+
      geom_blank(data=range_data,aes(distance,lower))+
      geom_blank(data=range_data,aes(distance,upper))+
      geom_point(data=neg,shape=4,colour="grey72",size=1.5)+
      geom_step(data=steps,aes(group=interaction(panel,truth)),direction="hv",colour="#557167",linewidth=.5)+
      geom_point(aes(colour=path,shape=path),size=if (overview) 1.7 else 2.4,alpha=.8)+
      geom_point(data=best,shape=1,colour="#232F29",size=if (overview) 3.6 else 4.9,stroke=.6)+
      scale_colour_manual(values=c("A(c)"="#B04D16","S(t)"="#006C89"),
                          labels=c("A(c)"="Identity to split (c)","S(t)"="Pearson to split (t)"))+
      scale_shape_manual(values=c("A(c)"=17,"S(t)"=16),
                         labels=c("A(c)"="Identity to split (c)","S(t)"="Pearson to split (t)"))+
      scale_x_continuous(limits=c(0,max(all_rates$distance)*1.005),breaks=seq(0,1,.1))+
      labs(title=title,subtitle=paste(condition,scope,sep="\n"),
           x="Mean RMS change from raw Pearson",y="Correct count, regular fit and aligned loadings (%)",
           colour=NULL,shape=NULL,
           caption="Circles around points mark nondominated settings. Steps show the best observed recovery at a distortion budget between settings.\nEligibility requires a .02 eigenvalue floor on at least 95% of 160 surveys. Grey crosses fail this gate. Frontiers are Monte Carlo estimates.")+
      theme_minimal(base_size=if (overview) 11 else 12)+
      theme(legend.position="top",plot.title=element_text(face="bold"),
            strip.text=element_text(face="bold"),panel.grid.minor=element_blank(),
            panel.spacing=grid::unit(.8,"lines"),plot.caption=element_text(hjust=0))
    if (overview) graph+facet_grid(truth~panel,scales="free_y") else graph+facet_wrap(~panel,ncol=3)
  }
  pdf(paste0(figure,".pdf"),width=12,height=8.7,useDingbats=FALSE)
  for (q0 in 1:3) for (sh in c("Alternating","Block","Symmetric","Same")) {
    z <- subset(all_rates,q==q0 & shape==sh)
    print(build(subset(z,layout=="5/7/11" & pair!="all"),"pair"))
    print(build(subset(z,pair=="all"),"battery"))
  }
  invisible(dev.off())
  overview <- subset(all_rates,shape=="Alternating" & layout=="5/7/11" & pair!="all")
  ggsave(paste0(figure,".png"),build(overview,"pair",TRUE),width=15,height=8.7,dpi=140)
}
if (!length(mode) || mode=="--plot") make_figures()
