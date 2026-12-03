# Mechanical vs substantive change in correlations

*Consolidated 30 November 2026.* This is the single current account of "framing A". The question is how much of a difference in r, between groups or over time, comes from the marginals changing rather than the association changing. It brings together:

- the novelty memo's proposal;
- the 23 Oct meeting summary;
- the 31 Oct memo's `R/08`–`R/09` results and literature section;
- Cees's options memo;
- the Miller–Stouthard and ANES moral-issue checks of 16–18 November.

**Citations.**

- [Code] cites a source note; the codes are listed in §9.
- (memo checks §n) cites `R/checks/20261030_multi_memo-checks.R`.
- (moral check) cites `R/checks/20261118_trends_anes-moral.R`, and (M&S check) cites `R/checks/20261116_trends_miller-stouthard.R`.
- ANES numbers are our own estimates from the public ANES Cumulative Data File (Feb 2026 release). They are approximate re-estimates, **not** reproductions of the published analyses.
- **⚠ C*n*** marks a contested point; both sides are given, and it is left open.

---

## 1. The question and the identity behind it

- **The question.** "Are things working differently, or is it just that the material on which it works is different?" (Cees, as quoted in [OM]). Put another way: is β changing, or are the levels of X changing? [MS; OM]
- **The identity.** For a positive correlation, r = r\* × r_max, where r\* is the share of the ceiling used [BES §2]. Between two groups or waves this gives

$$\Delta r=\underbrace{\bar r^{*}\,\Delta r_{\max}}_{\text{bounds moving (mechanical)}}+\underbrace{\bar r_{\max}\,\Delta r^{*}}_{\text{position within the bounds}},$$

  with bars denoting the average of the two. It is an algebraic identity, of the same form as Kitagawa's split of a difference between rates into a rate part and a composition part [OM, citing @kita55-components, not yet read].

**The rule for choosing cases [OM].** The mechanical part is a *product*: how much of the ceiling is used, times how far the ceiling moves. In BES-type data the median |r\*| is .12 (memo checks §1). So a case is worth studying only if the item pairs are **strongly associated and** their marginals **differ a lot** between groups or waves. Cees called large marginal differences a necessary condition [MS; OM]. This screen is decision **D4**.

**What r\* can and can't capture.** r\* is one way to define the "substantive" part. Another is margin-free association: odds ratios after standardising both groups to common marginals. Giving a made-up 4×4 table lopsided, opposite-skewed margins by iterative proportional fitting leaves every local odds ratio unchanged but lowers r from .604 to .195 (memo checks §8). This gives a direct counterfactual: r in group B with group A's marginals but B's own odds ratios. Choosing between the two definitions is decision **D7** [OM].

## 2. Prior debate: the AJPS exchange of 1978–79, and Fowler (2026)

**The 1978–79 exchange** [NM; OM]. After the 1964 change in ANES question format:

- Nie & Rabjohn defended a rise in measured constraint. As their critics summarise it, they argued that the pre-1964 items' marginals had become skewed, attenuating the correlations [@sull79-more, p. 176; @nie79-revisiting, not yet read].
- Bishop et al. note that changes in wording and format affect both the marginals and the strength of association between items [@bish78-change, p. 253].
- In a footnote, Bishop et al. name two remedies: standardising cross-tables to common marginal totals, and, for dichotomous items, odds ratios [@bish79-questions, p. 188, n. 2].
- Sullivan, Piereson & Marcus [@sull78-ideological] traced the rise to the format change.
- All sides argued informally; nobody computed bounds [NM]. Cees's account is that the debate "petered out", with big names on both sides [MS; OM].

**Fowler** [@fowl26-reassessing] is the modern version, for two-category items [NM]:

- even "maximally constrained" preferences can produce almost any r;
- elite-vs-mass comparisons can come from different distributions;
- his Fig. 1 gives a hypothetical example in which each group's binary correlation equals its own r_max [Theory §5]. Fig. 3 instead dichotomises observed continuous responses at different cutpoints. The distinction is set out in `20261130_lit_literature-review.md` §5;
- he analyses no trends, and cites neither the bounds literature nor the 1970s debate.

**⚠ C9: Sullivan et al. (1978).** The 23 Oct summary records them as "over-time data … (Vietnam war)" [MS]. In fact it is a split-ballot experiment in the Twin Cities in 1976, with Vietnam only as background [@sull78-ideological, pp. 234, 239 and n. 4; OM; SI, correction 2]. The 23 Oct summary is superseded on this point.

## 3. ANES re-analysis (`R/08`, `R/09`)

### 3.1 Data and checks (`R/08_anes_pairs_bounds.R`)

**Data** [OM; memo checks §4]:

- ANES Cumulative Data File; face-to-face respondents and weights, as Kozlowski & Murphy do [@kozl21-issue, p. 4].
- Their 47 issue items plus party ID and ideology, with their recodes taken from their published code (submodule `replication/reproduce_partisans_ssr`).
- 8,395 pair-years across 20 surveys, 1972–2024. Items have 2, 3, 4, 5 or 7 categories.
- The analysis uses 1972–2016: there was no face-to-face survey in 2002 or 2020, and the 2024 sample is small.

**Checks** [OM]:

- **No correlation falls outside its bounds** (memo checks §4).
- **Kozlowski & Murphy's 2016 levels.** Our 2016 levels match the end points of their Fig. 3 [@kozl21-issue, p. 7] to within about .01, read by eye: economic .39, civil rights .37, moral .26, security .19, cross-domain .23 (memo checks §4).
- **Baldassarri & Gelman's issue × party-ID model.** They report an intercept of .17 and a slope of .05 per decade from 383 observations on 47 issues [@bald08-partisans, Table 1, p. 425].
  - Their time origin is inconsistent: the table note says "zeroed at 1980", while footnote 12 says "centered in 1988".
  - We have 373 pair-years. With the standard weighted r and time centred at 1988, we get .157 and .040; with Kozlowski & Murphy's weighting, .152 and .031. Centring at 1980 gives intercepts of .12–.13 (memo checks §4).
  - So the replication is close but not exact [OM; SI, correction 3].
- **Baldassarri & Gelman's own ceilings** are roughly flat over the years, so their data change too slowly to be a good test bed [MS; OM].

### 3.2 Splitting the trends (`R/09_anes_alignment_decomposition.R`)

Trends per decade come from mixed models with a random intercept and slope for each item pair (memo checks §5; [OM]). The two parts needn't add up to the total, because each comes from its own model.

| Group | 1972–2016: r | bounds | within | 2004–2016: r | bounds | within |
|---|---|---|---|---|---|---|
| Issue × party ID | .047 | .001 | .046 | .055 | −.003 | .056 |
| Issue × ideology | .037 | .001 | .037 | .052 | −.003 | .054 |
| Economic | .025 | .000 | .023 | .044 | −.004 | .047 |
| Civil rights | .014 | .002 | .012 | .006 | .002 | .002 |
| Cross-domain | .018 | −.001 | .019 | .038 | −.003 | .036 |
| Security | .045 | .000 | .033 | .051 | .000 | .029 |
| Moral | .004 | −.007 | .010 | −.019 | −.016 | −.005 |

- **Rising issue partisanship is not mechanical:** the bounds part is about 1% of the trend. Strong party identifiers did rise, from 25% in 1972 to 33% in 2004, but the issue × party-ID ceilings barely moved [OM].
- **Across all 6,895 wave-to-wave changes in individual pairs, the mechanical part is small** [OM]:
  - its median is .003, and 90% of changes are below .016;
  - it accounts for 3.4% of the variance of the changes, and exceeds .05 in 0.7% of cases;
  - item marginals move little between waves (median total-variation distance .06).
- **Caveats [OM]:**
  - r_max was used for every pair, but 7% of pair-years have a negative r, for which r_min is the relevant bound. That needs fixing.
  - The moral domain has no negative correlations. About half the security pairs are negative, so the security row is unreliable.
  - A wave-by-wave version of the split is fragile before 2004.

### 3.3 The moral-issue result (⚠ C8)

**The 31 Oct claim [OM].** In moral issues, the measured decline in alignment over 2004–2016 is −.019 per decade, of which −.016 ("about 85%") is the falling ceiling. The cause is opinion on gay rights becoming lopsided. Kozlowski & Murphy read the flat moral trend substantively [@kozl21-issue, p. 5], so this would be "a positive finding, not only a debunking one".

**The 18 Nov re-examination** (moral check; [SI, 18 Nov]):

- **Trends per decade, 2004–2016, with standard errors:** r −.019 (.009), r_max −.049 (.013), r\* −.006 (.012).
- **Over 1986–2016:** r +.003 (.005), r_max −.024 (.009), r\* +.012 (.007).
- **The 21 pairs observed in all four years 2004–2016:**
  - mean r goes .298 → .287, r_max .831 → .797, and r\* .363 → .366;
  - with the 2004 ceiling kept, 2016 r would have been .300, a change of +.002;
  - pairs with a gay-rights item: r −.028, r_max −.065, r\* −.001;
  - other moral pairs: r +.006, r_max .000, r\* +.007.
- **The marginals behind the falling ceiling** (share in favour):
  - gay adoption, .27 (1992) → .76 (2016);
  - gays in the military, .58 (1992) → .88 (2012);
  - protection against discrimination (5 categories, share in category 1), .32 → .67.

**The 29 Nov verdict:** the 31 Oct memo overstated the result. "It explains a dip; relative alignment was flat in 2004–2016", so it does not overturn Kozlowski & Murphy [SI]. **Status:** open, tabled. Whether to use it as the first example of framing A is decision **D3**, still on the table [OM].

## 4. A Dutch precedent: religion and the vote

- **Cees's precedent.** Cees recalled Stouthard (*Acta Politica*, 1970s) as separating changes in the marginals of religious variables from the effect of religion on party choice [MS; OM].
- **The article found doesn't fit.** The only *Acta Politica* article by him found so far is [@stou71-verkiezingen], on the March 1970 provincial elections. It is descriptive, with no such separation [OM]. Which article Cees meant is still open.
- **What Miller & Stouthard's printed tables give** [@mill75-confessional; Tables V and XI, pp. 231 and 242] (M&S check). Counts are rebuilt from rounded percentages, so the values are approximate:

| Catholics with a homogeneous background | Confessional vote share | r | r_min | r_max | r / r_max |
|---|---|---|---|---|---|
| 1970 (provincial) | .339 | .409 | −.892 | .620 | .659 |
| 1972 (parliamentary) | .425 | .423 | −.836 | .709 | .596 |

  - The attachment distribution barely moved (total-variation distance .032).
  - Yet the change in r (.014) splits into bounds moving +.056 and position within the bounds −.042. This is because the *vote* marginal shifted.
  - Counterfactuals (their second type of change, pp. 227–229): keeping 1970 confessional rates but using 1972 Catholic attachment gives r = .394; using 1970 Dutch Reformed attachment gives r = .442 (r_max .751).
- **Other Dutch papers.** Eisinga et al. (1996) was read; Van der Brug (2001), abstract only [SI].
- **Another precedent.** Cees also pointed to *Electoral Change* (Franklin, Mackie & Valen 1992 [@fran92-electoral], not yet read): the declining R² of social-structure models of the vote might partly be forced by changes in the predictors' marginals. The chapter and page are still to come from Cees [MS; OM].

## 5. Where to look next

**Cees prefers comparisons within one cross-section** to trend studies. A convincing trend needs at least four roughly evenly spaced waves, and a lot of data work; the corollary for trends can be noted afterwards [MS; OM].

**Groups:** men vs women; north vs south; young vs old; elites vs masses; levels of political sophistication or interest [OM].

**Candidate data with large marginal differences [MS; OM]:**

- **The Dutch Parliamentary Election Study 1986 panel around Chernobyl.** About 80% of wave 1 was interviewed before Chernobyl and about 20% after (Cees's figures).
- **BES** before and after the Brexit referendum.
- **Eurobarometer** items on Russia and Europe before and after 2022, if such items exist.
- **The 1964 ANES format change itself.** It produced more balanced marginals [@bish79-questions, p. 188], so it meets the necessary condition.

**Replication candidates from the novelty memo** (from memory; data availability checked only for BES) [NM]:

- the Evans, Heath & Lalljee scales in BES (f01 items);
- DellaPosta (2020; GSS belief networks);
- Boutyline & Vaisey (2017);
- Jennings (1992; delegates vs the public);
- the populist-attitude scales;
- the Rosenberg self-esteem scale.

**What's needed:**

- Within-survey comparisons need respondent-level data. The BES pairs file holds only pair summaries; the BES 2019 face-to-face microdata include interest and attention items (v1, v61) [OM; MS].
- Whether Cees still has those data and his Stata set-up, and whether the 1986 Dutch panel is accessible, are open questions [OM].

### 5.1 First BES screen, 30 Nov 2026

**Political interest.** In the 2019 BES post-election cross-section, the clearest candidate in absolute terms is the correlation between liking the Greens and propensity to vote Green. It falls from .725 to .599 between respondents with higher and lower political interest. The upper bound falls from .939 to .889. Its movement accounts for −.036 of the −.126 difference under the identity in §1. The Brexit Party is a second candidate. Its ceiling accounts for −.023 of a smaller difference of −.040. These are descriptive contrasts among respondents who answered both questions. [Screen output](../R/checks/20261130_trends_bes-subgroups_output.txt)

The screen covers all five parties asked about across Britain in both sets of questions. Higher interest combines “very” and “fairly” interested on A03. Lower interest combines “not very” and “not at all”. For each party, the liking item (S01) and vote propensity item (Q10_CSES) are scored 0–10. Both marginals, bounds and Pearson correlations use the same pairwise-valid respondents and CSES demographic weights (`wt_demog_cses`). TV is total-variation distance between the groups' score distributions, with 0 indicating identical distributions. Differences below run from higher to lower interest. [BES 2019 survey guide](https://doc.ukdataservice.ac.uk/doc/8875/mrdoc/pdf/8875_bes_rps_2019_doc_1-2-0.pdf) · [Reproducible check](../R/checks/20261130_trends_bes-subgroups.R)

| Party | TV, liking | TV, propensity | r, higher interest | r, lower interest | Difference in r | Bounds moving | Position within bounds |
|---|---:|---:|---:|---:|---:|---:|---:|
| Conservative | .158 | .118 | .836 | .728 | −.108 | −.010 | −.098 |
| Labour | .100 | .105 | .798 | .739 | −.059 | −.003 | −.056 |
| Liberal Democrat | .137 | .120 | .721 | .571 | −.151 | −.010 | −.141 |
| Brexit Party | .214 | .129 | .729 | .689 | −.040 | −.023 | −.017 |
| Green | .176 | .099 | .725 | .599 | −.126 | −.036 | −.090 |

**Who answered matters.** Among respondents with a usable CSES weight, 81% of the higher-interest group and 57% of the lower-interest group supplied both Green ratings. The Green bounds component is −.034 without weights and −.038 using only people who answered all ten party items. The Brexit Party bounds component is also stable across these checks, but its total gap shrinks to −.023 in the common sample. A percentage of the gap would make the apparent importance of the ceiling depend heavily on which respondents were included. None of these checks identifies the preferences of nonresponders. [Screen output](../R/checks/20261130_trends_bes-subgroups_output.txt)

**Sex and gender.** The available item Y09 asks how respondents describe themselves. For the male-to-female contrast, the Brexit Party shows the largest absolute bounds component among the five parties, −.024 of a −.031 difference. For the other four parties the component is below .010 in absolute value. This answers a question about self-described gender. Whether the project requires a separate measure of sex remains open. [BES 2019 survey guide, Y09](https://doc.ukdataservice.ac.uk/doc/8875/mrdoc/pdf/8875_bes_rps_2019_doc_1-2-0.pdf) · [Screen output](../R/checks/20261130_trends_bes-subgroups_output.txt)

**Before and after the EU referendum — awaiting the 2016 microdata.** Wave 8 ran from 6 May to 22 June, and wave 9 from 24 June to 4 July, either side of the 23 June vote. Start with same-party liking and propensity for the Conservatives, Labour and Liberal Democrats. The main party grids cover both waves. Verify routing, matching IDs, weights and valid paired answers in the data. Compare the same respondents with valid answers in both waves to keep the change in sample composition separate from the movement in the ceiling. Wave 7 offers a pre-campaign baseline. The file named `BES_panel.dta` used above contains the **2019 post-election survey**. It cannot supply pre-referendum responses. [BES panel documentation, UKDS 8202](https://doc.ukdataservice.ac.uk/doc/8202/mrdoc/pdf/8202_bes_waves_1-25_documentation.pdf) · [BES teaching release](https://doi.org/10.48420/25460980)

## 6. Related methods

- **Economics.** Decompositions split a difference between groups into a composition effect and a structure effect: Oaxaca [@oaxa73-malefemale] and Blinder [@blin73-wage], and the reweighting of DiNardo, Fortin & Lemieux [@dina96-labor], reviewed by Fortin, Lemieux & Firpo [@fort11-chapter, pp. 2, 5, 7, 12]. Only the review has been read [OM].
- **Demography.** Kitagawa [@kita55-components] (not yet read).
- **Social mobility.** Sociologists separate "structural" mobility, driven by changing marginals, from "exchange" mobility measured by odds ratios: Featherman, Jones & Hauser [@feat75-assumptions], Sobel, Hout & Duncan [@sobe85-exchange], Erikson & Goldthorpe [@erik92-constant] (none read yet) [OM]. Standardising margins is usually credited to Mosteller [@most68-association] (not yet read).
- **Against comparing correlations across populations.** Achen [@ache77-measuring] (not yet read) and King [@king86-how, pp. 669–672] argue against correlations, standardised coefficients and R² for this purpose [OM].
- **Partial identification.** Manski [@mans03-partial] and Tamer [@tame10-partial]. Here r itself is observed, so this literature offers vocabulary and the link to ecological inference [@dunc53-alternative; @cros02-regressions; @king97-solution; none read directly] rather than a method [OM].
- **A different argument from Cees.** If the marginal constraints are treated as "mechanical error", then "the variance of the difference between two correlations is larger than each of the variances of the mechanical errors involved", so comparisons may be more biased than single correlations [CO, Option 1]. This hasn't been worked out formally.

## 7. Using the bound "elasticity" for trends

The LP dual gives how much each category's shift moves r_max [Theory §3.5]. When marginals shift between waves or groups, it splits the change in r_max into category contributions. That is the mechanical part of an apparent change in constraint [Theory §3.5, citing the Shojima note]. It hasn't yet been applied to the ANES or BES data.

## 8. Open points

| Point | Status |
|---|---|
| D3: use the ANES moral-issue result as the first framing-A example | Open; the result is weaker than the 31 Oct memo said (⚠ C8) |
| D4: adopt the case-selection screen | Open [OM] |
| D7: define the substantive part as r\* or as margin-free odds ratios | Open [OM] |
| Use r_min for the 7% of negative ANES pair-years; robustness of the moral result | To do [OM] |
| Which Stouthard article Cees meant; chapter and page in *Electoral Change* | Asked of Cees [OM] |
| Respondent-level BES data; access to the 1986 Dutch panel | 2019 subgroup screen complete (§5.1). The 2016 before/after screen needs panel responses. Access to the Dutch panel is still open [OM]. |
| Read the decomposition and partial-identification sources marked "not yet read" | Open [OM] |
| ⚠ C8, C9 | Tabled; C9 is settled by the 31 Oct memo |

## 9. Sources

| Code | File | After this document |
|---|---|---|
| NM | `correspondence/20261020_lit_novelty-memo.md` | Stays (correspondence) |
| OM | `correspondence/20261031_plan_memo-to-cees.qmd` | Stays (correspondence) |
| CO | `CvdE to SM - Options from discussion 27-10-20205.docx` (Cees) | Unchanged |
| MS | `archive/absorbed/20261023_plan_meeting-summary.md` | Archived |
| SI | `archive/absorbed/20261129_session_index-directory-review.md` | Archived; the project log carries its content |

**Check scripts and analysis:**

- `R/checks/20261030_multi_memo-checks` (§1, §4, §5, §8);
- `R/checks/20261116_trends_miller-stouthard`;
- `R/checks/20261118_trends_anes-moral`;
- `R/08_anes_pairs_bounds.R`, `R/09_anes_alignment_decomposition.R`;
- `output/data/anes_*.rds`; Figures 16–17.
