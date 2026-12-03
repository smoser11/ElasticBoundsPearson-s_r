# Protecting a weak dimension at a fixed miss rate

## Which risk is fixed?

Let $q$ be the generating number of factors and $U$ indicate that the procedure returned a usable matrix. For the question of a second dimension define detection as $D_2=\{U,\widehat q\ge2\}$. The miss probability in a specified weak two-factor population is $1-P(D_2\mid q=2)$. The false-alarm probability is $P(D_2\mid q=1)$. If the analysis requires a converged, admissible factor fit, put that requirement inside $D_2$ and recalibrate the complete procedure. Report failures separately as well. Exact recovery is $P(U,\widehat q=q\mid q)$ for each generating state. If three or more dimensions can be selected, detecting the second and selecting exactly two differ.

The converse question fixes a tolerated miss rate and seeks low false alarms and low pairwise distortion under that constraint. Always declaring an extra dimension would make misses zero. A false-alarm budget or a joint comparison on both remaining outcomes is therefore essential. Fix sample size, loading strengths, factor correlations and item marginals (or a stated mixture of conditions) before comparing methods. If the second factor can be arbitrarily weak, its observable distribution can approach the one-factor distribution, and high sensitivity cannot uniformly coexist with low false alarms. For any decision event $D$, the difference of its probabilities is bounded by the total variation distance between the two observable distributions.

## What should the matrix represent?

For observed-score relationships the target is the population Pearson matrix and $S_0$ is its natural sample estimate. For a Gaussian threshold model the target can instead be the latent response correlation matrix. For an attainable-bound interpretation the estimand is the signed fraction of each pair's available association. With population correlation $\rho$, upper bound $H$ and lower bound $L$, its value is $\rho/H$ for $\rho\ge0$ and $\rho/|L|$ otherwise. Use the same category scoring, population and margins for the correlation and its bounds. The array of fractions exists pair by pair even when it is indefinite. The raw score correlations and the fractions can always be reported side by side.

Call the sample array for the chosen estimand $A$. The minimum RMS distortion required for a numerical floor $\epsilon$ is

$$
C_\epsilon(A)=\min_{S=S^\top,\ \mathrm{diag}(S)=\mathbf{1},\ S\succeq\epsilon I}
\sqrt{\frac{1}{\binom p2}\sum_{i<j}(s_{ij}-a_{ij})^2}.
$$

This quantity is zero whenever $A$ clears the floor. It is a lower bound on the distortion of any usable output satisfying additional fitted-model requirements. It measures change on the chosen scale. A procedure that increases an individual coefficient still incurs distortion. The observed departure from $A$ is a repair cost, distinct from estimation error relative to the population estimand. A cross-method comparison can use the same reference fractions for all procedures, report error against the true latent matrix separately, and report each method's alteration of its own inputs.

Shrinking from $A$ towards $I$ provides a simple benchmark. Shrinking from $A$ towards an eligible $S_0$ instead preserves more of the empirical pattern as adjustment strength falls. With $S(t)=(1-t)S_0+tA$, choose the largest $t\in[0,1]$ satisfying the floor. Either path is more restricted than minimising over all feasible matrices. If $A=S_0$ and $S_0$ already clears the floor, the optimal repair cost is zero. Selection of a dimension remains an inferential problem.

## Worst-case cost even when every matrix repair is allowed

For $p\ge2$, $0<\epsilon<1$ and the sign-specific sample array with nonconstant items, the worst possible minimum equal-weight RMS distortion, across jointly observed ordinal datasets including binary items, is

$$
\sup_X C_\epsilon(A_{\rm split}(X))=1-\frac{1-\epsilon}{p-1}.
$$

**Upper bound.** By the [uniform shrinkage result](20261203_matrix_research-ideas.md), $c=(1-\epsilon)/(p-1)$ makes $(1-c)I+cA$ feasible for every such $A$. Every off-diagonal changes by at most $1-c$, which bounds the RMS change.

**Lower bound attained by survey responses.** Take $p+1$ people. Each of the first $p$ endorses one distinct binary item and the last endorses none. The raw matrix has off-diagonals $-1/p$ and is PD. Every pair attains its lower marginal bound, so the signed fractions all equal $-1$. For any feasible $S$, the eigenvalue floor implies $\mathbf1^\top S\mathbf1\ge p\epsilon$. Hence the *average* off-diagonal is at least $-(1-\epsilon)/(p-1)$. The mean change from $-1$ is at least $1-c$, and the RMS change is at least the mean change. Setting every off-diagonal to $-c$ attains equality. For $p=3$ and $\epsilon=.02$ the exact minimum RMS change is .51, whereas $S_0$ itself needs zero repair.

This strengthens the earlier project benchmark from a statement about the best uniform shrinkage fraction into one about the best possible matrix repair under a specified loss. The equal-correlation geometry and nearest-correlation problem have published solutions. The empirical link is that a valid ordinal respondent table can attain the matrix extremum after normalisation. A sharper result for given margins and the typical cost for realistic survey batteries remain research questions. [Higham and Strabić, *Bounds for the Distance to the Nearest Correlation Matrix*, §3](https://eprints.maths.manchester.ac.uk/2496/1/15m1052007.pdf)

## What the fixed-sensitivity pilot evaluates

The [script](../R/checks/20261203_matrix_fixed-sensitivity.R) compares raw Pearson, unmodified sign-specific fractions, shrinkage of those fractions towards the identity or raw Pearson, and their nearest correlation matrix. All methods receive the same ordinal responses. Ten items have five or seven levels, with strong alternating marginal skews and 1,000 respondents. Five items have loading .90 and five have loading .32 in **both** generating populations. In the one-factor population the two blocks share the same factor. In the two-factor population the factors correlate .65. Reusing the same marginal counts and the same loadings makes dependence between the blocks the design change.

There are 399 two-factor calibration samples and 400 independent evaluation samples per truth. Each method declares a second dimension if it clears the usability requirement and its second eigenvalue exceeds a cutoff. The 40th order statistic of the calibration scores targets a 10% miss rate. Failures receive a score of negative infinity. If too few samples pass the usability requirement, mark the target infeasible. This is a supervised simulation comparison between one and two factors. Empirical use would require a scientifically justified calibration population.

The first analysis requires a matrix eigenvalue floor of .02. A second analysis also requires a converged two-factor maximum-likelihood fit with all uniquenesses above .00501, just above the optimiser's .005 lower bound. The cutoffs are independently recalibrated for that stronger definition. Three deterministic starting points are used. Reaching the optimisation bound is recorded separately from convergence. Where a regular fit exists, compare its loading space with the known generating space using the cosine of the largest principal angle. Near one indicates that both directions agree. Small values indicate poor agreement on at least one direction. Sampling error in calibration and evaluation remains even with a fixed nominal sensitivity.

The fitted-model extension should also evaluate three-factor populations, over-retention at the next rank, ordinal likelihood fit on held-out responses, and misspecified latent distributions. The existing competitors include binary coefficients and rotated component loadings, ordinal parallel analysis and matrix smoothing, and definiteness restoration along a shrinkage path. [Kaltenhauser and Lee](https://doi.org/10.1111/j.1538-4632.1976.tb00538.x) · [Debelak and Tran](https://doi.org/10.1371/journal.pone.0148143) · [Higham, Strabić and Šego](https://doi.org/10.1137/140996112)

## What one observed survey can tell us

For an observed battery, define the scientific target in words, including the population, item coding, weights and treatment of missing answers. Use $S_0$ for associations among the scored answers. The sign-specific adjustment estimates the signed fraction of the strongest possible association of that sign given the margins. A latent response correlation under an ordinal threshold model is a third target. Each pair has its own contingency table, and multiple factors require a battery of items. The respondent-level records permit checks on joint response patterns and resampling under the survey design.

The analyst can compute the minimum eigenvalue, conditioning, change in the pairwise entries, and the maximum feasible $t$ along $S(t)=(1-t)S_0+tA$. The feasible part is an interval containing zero when $S_0$ clears the floor. If $A$ also clears it, the whole path is feasible by convexity. Otherwise find the upper endpoint by bisection. Panel and complex survey resampling should respect the sampling design. Stability across resampled surveys measures sensitivity to sampling variation. To estimate false alarms and misses for this design, simulate from plausible one- and weak-two-factor models with the same sample size, margins and plausible loading patterns, and run the entire selection and fitting procedure in each. The resulting risk estimates are conditional on those generating assumptions. Check against the item content and, where available, replicate the loading pattern in another wave.

For the 12 BES 2019 agree–disagree items v25–v36, the 66 pairwise correlations use between 3,404 and 3,817 cases. With $A$ the sign-specific array, the smallest eigenvalues at $t=0,.5,1$ are .496, .464 and .430. The whole path clears the illustrative floor .02. The full adjustment has zero matrix-repair cost and departs from raw Pearson by .0235 RMS. The biggest change is for the death-penalty item (v35) paired with support for stiffer sentences (v36), from .4703 to .5355. These summaries establish feasibility and distortion in this battery. They do not identify its latent dimension count. [BES check](../R/checks/20261203_matrix_bes-repair-path.R) · [Output](../R/checks/20261203_matrix_bes-repair-path_output.txt)

For comparison, in the three-item binary construction above, the common off-diagonal on the raw-to-adjusted path is $-1/3-2t/3$. Its smallest eigenvalue is $1+2(-1/3-2t/3)$. Requiring this to be at least .02 yields $t\le .235$. That example permits precisely 23.5% of the intended adjustment on this path.

In the pilot's 400 weak-two-factor test samples, 378 raw Pearson fits and 79 sign-specific fits passed the fitted-model checks. Both passed in 76 of the same samples. On those 76, the median cosine of the largest principal angle between the true and fitted loading spaces was .0802 for Pearson and .9162 for the sign-specific adjustment. One indicates complete subspace agreement. Zero means at least one fitted direction is perpendicular to the true space. The result qualifies Pearson's 92% held-out detection rate under the fitted rule. Count recovery, direction recovery and fit availability ask different questions. [Pilot results](../R/checks/20261203_matrix_fixed-sensitivity_output.txt)
