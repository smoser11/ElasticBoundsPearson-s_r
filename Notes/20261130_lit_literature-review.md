# Literature

*Consolidated 30 November 2026.* This is the single current account of the literature, organised by topic, with an index of every cited work (Appendix A). It replaces:

- the Shojima and factor-analysis reading notes;
- the literature sections of the novelty memo and the 31 Oct memo, which stay as correspondence;
- the literature table (CSV);
- the separate literature index.

It summarises the two AI-generated reviews, which are kept in `archive/ai_reviews/`: the Consensus report, and the "compass" overview.

**How to read it.**

- **Keys:** works are cited by their Better BibTeX key in the master bib `paper/scottAll5-BBL-URLdoi2026.bib`, or flagged "not in master bib".
- **Reading status** is shown as:
  - **read** — pages are cited;
  - **abstract** — abstract only;
  - **not yet read** — a note says so explicitly;
  - **memory** — cited from memory or a secondary source;
  - **AI only** — appears only in an AI-generated review and has not been checked against the source.
- **Quotations** from published works are kept to a minimum; points are paraphrased, with pages where a note records them.
- **[Code]** cites a source note (§9).

---

## 1. The closest prior work: bounds of r with fixed marginals

### Shojima (2025)

Shojima [@shoj25-maximal] is the closest paper, published online in August 2024. **Read in full.**

**What it does [SN; OM]:**

- It poses max and min r between two Likert items as Hitchcock's transportation problem (§2.1, pp. 510–511).
- It solves it with the north-west and south-west corner rules, which are exactly our same-order and opposite-order sorts (§3.1, pp. 512–513).
- It proves optimality from LP duality and complementary slackness.
- The solution has at most R + C − 1 non-empty cells. Empty categories are a "degenerate" case (§4.3, p. 517).
- The bounds are generally not symmetric; r_max = 1 only for identical marginals with equal numbers of categories; r_min = −1 only for mirrored marginals.
- Simulations use only binomial marginals (§5, pp. 518–519).
- It recommends polychorics, or rescaling by ρ/ρ_max (ρ ≥ 0) or ρ/ρ_min (ρ < 0) after Cureton, leaving the properties of ρ\* "for future study" (p. 522).
- We reproduce his Table 3 (.858 / −.845) and Table 1 (.795 / −.767) from his printed marginals (`R/checks/20261030_multi_memo-checks`, §3).

**What our paper should say about it [SN; OM, footnotes 1–9]:**

1. **Cite it prominently** as the closest prior work. Cite Carroll (1945, 1961) and Guilford (1965) through it.
2. **Note the gap in its optimality proof** (Appendix 5, p. 526). It shows complementary slackness but not dual feasibility, and never uses the order of the scores. Scoring item A as 1, 3, 2 makes the corner rule give r = −.017 against a true maximum of .878 [Theory §2.3]. He does fix the scores at 1, …, R (p. 506), so his own conclusions hold.
3. **Position our contribution against it:**
   - why the bounds shrink (shape, via the Wasserstein formula);
   - which bound is tighter (the skew-direction rule, and the symmetric-marginal condition);
   - the audit of all 7,503 BES pairs;
   - Dirichlet rather than binomial simulations;
   - inference and consequences.
4. **Reinterpret his "difference in means is a good indicator".** In a binomial family the mean fixes the skew, so the mean stands in for shape.
5. **Answer his deferred question about ρ\*** (our `split_warrens`) with our PSD results [`20261130_matrix_factor-analysis.md` §3, §5].
6. **Link his maximal table to Fowler's "maximal constraint" correlation** (§5 below).
7. **Possible extension:** the dual as the "elasticity" of the bounds [Theory §3.5].

Cees found the simulations limited and the treatment of empty categories unsatisfying. He also noted Shojima's remark that a similar situation arises for Cramér's V and χ², and asked whether working with proportions rather than counts matters for missing data. The 31 Oct memo's reading is that it doesn't [OM, footnotes 2, 5, 6; "Missing data and proportions"].

**Re-read, 30 Nov — what happens to a “don't know”?** Shojima starts with one joint table of responses. Its row and column totals give the two marginal distributions (§1.1, pp. 506–507, eqs. 1–2). On p. 511 he explicitly divides cell counts and marginal totals by the same grand total. For a given pair of items, dividing every count by the number who answered both leaves the observed Pearson correlation and both attainable bounds unchanged. This calculation describes those respondents. Extending it to everyone surveyed requires an assumption about how those who skipped an item would have answered. Shojima supplies no nonresponse model. [Shojima (2025)](https://doi.org/10.1007/s41237-024-00235-4)

His empty category is an available score that **no one selected**. Section 4.3 (pp. 517–518) treats both a zero marginal frequency and a tie between interior cumulative proportions. Either can leave fewer positive cells in the optimal table. In the BES analysis we can skip a zero-frequency category while keeping the original scores of the others. We need at least two occupied scores on each item. For a “don't know” coded as missing, form both marginals and the correlation on the same pairwise-complete cases with the same weights. Using all respondents available for each item separately can give different margins. Whether “don't know” has a defensible position on a particular scale is a separate measurement decision. [Shojima (2025), §§1.1, 4.3](https://doi.org/10.1007/s41237-024-00235-4)

### Other work on the bounds

- **Classic sources** for the sorting construction and the Fréchet–Hoeffding bounds: Hoeffding [@hoef40-masstabinvariante], Fréchet [@frec51-tableaux], Whitt [@whit76-bivariate], Cambanis, Simons & Stout [@camb76-inequalities] and Tchen [@tche80-inequalities]. All are **not yet read**. The Consensus review dates Tchen 1976; the bib entry is 1980 (⚠ C11). Hardy, Littlewood & Pólya [@hard52-inequalities], Theorem 368, for the rearrangement inequality; **not yet read**. The 2025 chats cite the sorting result as "Witt 1967", "Witt 1968" (a ChatGPT-supplied reference, unverified) or "Whitt 1978"; read Whitt (1976) before citing (overlap map C10).
- **Shih & Huang** [@shih92-evaluating] already divided correlations by their attainable maximum (p. 1211), and noted that the bounds need not be symmetric about 0 (p. 1210). **Read** (pages) [OM].
- **φ_max and φ_min** for two-category items: Guilford (1965; not in master bib) and Cureton [@cure59-note]. Both **not yet read**; Cureton's PDF is in `literature/` [FN].
  - Davenport & El-Sanhurry [@dave91-phi]: **abstract**. It calls φ/φ_max an asymmetrical step function that is nonrobust where it should be most useful, and also considers φ_min. The full text is in `literature/`, not yet read [FN].
- **Carroll** [@carr61-nature] (**read**, pp. 356–357, 369): marginal constraints change the rank of a correlation matrix, and difficulty factors are artifacts of the correlations used. Carroll (1945; not in master bib) is cited through Shojima [FN; SN].
- **Embrechts et al. (2002; not in master bib):** the bounds generally differ in size. **Memory** [NM].
- **Leonov & Qaqish** [@leon20-correlated] (extreme correlations for correlated endpoints): **abstract** [NM].
- **Bounds computed in software:**
  - Demirtas & Hedeker [@demi11-practical] (sorting heuristic for approximate bounds) and Nelsen [@nels87-discrete] (discrete distributions with given marginals and correlation): **AI only** [CR]. Nelsen's PDF is in `literature/` under an interlibrary-loan file name.
  - Olvera Astivia et al. [@asti20-role] derive Fréchet–Hoeffding bounds for discrete variables and apply them to Cronbach's α, with a Shiny app. **AI only** [CR].
  - CRAN's `GenOrd` already computes bound matrices; no R package of ours exists yet [SI].
- **The Wasserstein decomposition** (location, size, shape; the quantile correlation equals r_max): credited to Irpino & Romano and Verde & Irpino, secondhand [NM]. See `irpi14-dynamic` (PDF in `literature/`, not yet read) and the waddR package [@sche21-fast] (PDF in `literature/`).
- **Warrens** [@warr08-association] (2×2 coefficients that don't depend on the marginals): listed in the literature table only.

### The skew-direction rule

The rule is a textbook point for two-category items [NM]:

- McNemar [@mcne69-psychological, pp. 186–187] states it, via a secondary source (**memory**).
- Wylie [@wyli76-effects] found r severely limited with highly, oppositely skewed marginals (**abstract**).

## 2. Pearson's r on ordinal data: the robustness debate ("Problem 1")

The paper's introduction was to give this debate half to two-thirds of a page, then pivot to the bounds ("Problem 2") [HW, Cees's item 2]. Key sources:

- **The debate:** Labovitz [@labo67-observations; @labo70-assignment] argued that the practice is robust; O'Brien [@obr79-use] disputed how broad Labovitz's simulations were; Grether [@gret76-use]. All cited by Cees [MM]; none read in our notes.
- **The robustness position:** Norman [@norm10-likert] (the standard citation for it) and Bollen & Barb [@boll81-pearsons] (attenuation from coarse categories). **AI only** [CR; literature table].
- **Others listed:** Kampen & Swyngedouw [@kamp00-ordinal], Maimon et al. [@maim86-additional] (an early note on marginal effects on r for ordinal scores) and de Winter et al. [@dew16-comparing]. **AI only** [CR].
- **Assigning values to categories** is a separate debate that the paper doesn't take part in [FO; OL]. Calibration against psychophysical measures (Lodge [@lodg79-comparisons, probably]; Tillie, not identified) or against analysis of the verbal labels (Sönning 2024; not in master bib) [MM; FO].
- **A footnote restricting the scope to ordered categories:** partial-identification intervals for latent correlations narrow as the number of categories grows [@moss23-partial, Theorem 1, p. 244; Fig. 1, p. 245] [HW; OM, footnote 7].

## 3. Inference

- **Permutation tests for correlations:** DiCiccio & Romano [@dici17-robust], Bishara & Jaccard [@bish12-testing] and Hutson & Yu [@huts23-exact]. **AI only** [CR; literature table]. The Consensus review presents the bounded permutation null as a gap; that is not checked [`20261130_infer_inference-simulation.md` §1].
- **Exact and permutation tests:** Fisher [@fish35-design] and Ghosh et al. [@ghos20-exact], cited in the June 2025 outline [OL].
- **The uniform reference over tables with fixed margins:** Diaconis & Efron (1985; not in master bib). **Memory** [NM].

## 4. Effect-size benchmarks

These all assume r ranges over [−1, 1] [CR]: Cohen [@cohe88-statistical], Gignac & Szodorai [@gign16-effecta], Bosco et al. [@bosc15-correlational] and Funder & Ozer [@fund19-evaluating]. Babchishin et al. [@babc16-influence] show that base rates affect correlations for dichotomous data, a partial precedent. Cees's new introduction also says that Cohen's criteria are undermined [MM]. All **AI only**, except the point in Cees's introduction.

## 5. Constraint, polarisation and issue alignment

- **The AJPS debate of 1978–79:** Bishop et al. [@bish78-change, p. 253; @bish79-questions, pp. 187–188 and n. 2], Nie & Rabjohn [@nie79-revisiting] (**not yet read**), and Sullivan et al. [@sull78-ideological, pp. 234, 239; @sull79-more, pp. 176–177]. The remedies Bishop et al. named, and the correction about Sullivan et al. (1978), are in `20261130_trends_mechanical-substantive.md` §2.
- **Fowler** [@fowl26-reassessing], **re-read 30 Nov.** In Fig. 1 two binary answers are determined by thresholds on the same ideological dimension. With both items coded in the same direction the positive responses are nested, so each group's observed correlation reaches its own upper bound. The resulting hypothetical correlations are .85 for elites and .27 for the public. Both groups use their entire attainable range on the positive side. [Fowler (2026), Fig. 1](https://doi.org/10.1007/s11109-025-10111-w)
- **The empirical comparison asks a different question.** Fowler uses numeric policy preferences on eight issues from six US surveys. In Fig. 3 he compares Spearman correlations of the original responses with correlations from every possible pair of binary cutpoints on the same responses. Changing the cutpoints changes the marginals. Our BES screen holds each pair's observed marginals fixed within each group and asks how far its ceiling moves between groups. Fowler motivates this comparison, but his empirical results do not validate dividing an observed correlation by its bound as a measure of latent ideological constraint. [Fowler (2026), Table 1 and Fig. 3](https://doi.org/10.1007/s11109-025-10111-w)
- **Trend studies:**
  - Baldassarri & Gelman [@bald08-partisans]: methods section **read**; Table 1, p. 425.
  - Kozlowski & Murphy [@kozl21-issue]: pp. 2, 4, 5, 7 cited.
  - DellaPosta [@dell20-pluralistic]: **abstract**.
  - Hare [@hare22-constrained], dated 2021 in the notes: **abstract**. It uses ordinal IRT, so referees may ask what bounds add [NM].
  - Boutyline & Vaisey (2017), Jennings (1992), Evans, Heath & Lalljee (1996), Akkerman, Mudde & Zaslove (2014), Castanho Silva et al. (2020) and Marsh (1996): replication candidates named from memory; none in master bib [NM].
- **The concept and measurement of constraint:** a dissertation by Stefano Camettari's wife; the reference is still to come from Cees [MS; OM].

## 6. Factor analysis and SEM with ordinal items

- **Difficulty factors** (Ferguson 1941; Carroll 1945; Gorsuch 1983): none in master bib; cited through Bernstein & Teng [FN].
- **Bernstein & Teng (1989; not in master bib), read in full** (online, no page numbers). Categorisation of unidimensional items spuriously suggested more than one dimension, especially when items were categorised differently. They discuss remedies including Muthén's approach [@muth84-general, probably]. Collins et al. (1986; not in master bib, not yet read) found frequent Heywood cases with tetrachorics [FN].
- **Grønneberg & Foldnes** [@gron24-factor], **read** (pp. 65, 67, 74, 76) [FN]:
  - ordinal factor analysis needs knowledge of the latent marginals, which can't be learned from the data;
  - Pearson-based ML can find one factor where there are two;
  - with non-normal latent variables the polychoric estimates a different object, Gebelein–Rényi maximal correlation, not our r_max;
  - our simulations used normal latents, so they should be rerun with non-normal ones.
- **Van der Eijk & Rose** [@eijk15-risky], **read** (pp. 4, 14): factor analysis of survey data over-dimensionalises; difficulty factors arise when skew varies between items; polychorics assume normality and can fail [OM].
- **Pearson vs polychoric in SEM/FA,** all **AI only** [CR; literature table]:
  - Flora & Curran [@flor04-empirical] (listed as known [NM]), Garrido et al. [@garr13-new] (**abstract**) and Li [@li16-performance];
  - Foldnes & Grønneberg [@fold21-sensitivity], Holgado-Tello et al. [@holg10-polychoric] (2010, though the review says 2008), Yang-Wallentin et al. (2010; not in master bib), Robitzsch [@robi22-bias] and Olsson [@olss79-maximum];
  - Verhulst et al. (2021; not in master bib).
- **Counting factors:** parallel analysis on Pearson correlations follows Horn [@horn65-rationale], as used in `R/10` [OM].
- **Not yet discussed in any note:** PDFs of Kiwanuka et al. [@kiwa22-polychoric] and Morata-Ramírez & Holgado-Tello [@mora13-construct] are in `literature/`.
- **Repairing non-PSD matrices:** Higham (2002; not in master bib), from the 2025 chats. On why polychoric matrices may fail, Uebersax [@uebe00-framework] is cited by Cees [RD; LC].

## 7. Decomposition and partial identification

See `20261130_trends_mechanical-substantive.md` §6 for how these bear on framing A.

- **Decomposition methods,** with which works have been read:
  - Kitagawa [@kita55-components]: not yet read.
  - Oaxaca [@oaxa73-malefemale], Blinder [@blin73-wage] and DiNardo, Fortin & Lemieux [@dina96-labor]: not yet read.
  - Fortin, Lemieux & Firpo [@fort11-chapter]: the review is read.
  - Featherman, Jones & Hauser [@feat75-assumptions], Sobel, Hout & Duncan [@sobe85-exchange], Erikson & Goldthorpe [@erik92-constant]: none read yet.
  - Mosteller [@most68-association] (margin standardisation): not yet read.
  - Achen [@ache77-measuring]: not yet read.
  - King [@king86-how]: read, pp. 669–672.
- **Partial identification:** Manski [@mans03-partial] (pp. 5, 86) and Tamer [@tame10-partial] (p. 174). Ecological inference: Duncan & Davis [@dunc53-alternative], Cross & Manski [@cros02-regressions] and King [@king97-solution], none read directly [OM].

## 8. Dutch religion and voting

These came from Cees, as precedents for separating marginal change from changes in effects:

- Miller & Stouthard [@mill75-confessional]: **read**; Tables V and XI, pp. 231, 242; pp. 227–229.
- Stouthard [@stou71-verkiezingen]: **read**; descriptive, not the article Cees meant.
- Eisinga et al. [@eisi96-deconfessionalisation]: **read**.
- Van der Brug [@van01-perceptions, probably]: **abstract**.
- Franklin, Mackie & Valen [@fran92-electoral]: **not yet read**.

Sources: [SI; OM].

## 9. Other cited works, and the two AI reviews

**Cited in Cees's draft section** [CB2]:

- Box & Cox (1964) and Ferrari & Cribari-Neto (2004), neither in master bib;
- Smithson & Verkuilen [@smit06-better];
- Linden (2025; not identified in master bib);
- Fieldhouse et al. (the BES, year left as "202?"; `fiel15-british` is one BES entry).

**Elsewhere:**

- Cees's rough draft cites Shadish, Cook & Campbell [@cook01-experimental, probably] [RD].
- The 2025 chats cite Agresti [@agre02-categorical], Boole [@bool54-investigation] and Tetlock [@tetl05-expert] in a LaTeX outline [LC].
- The Feb 2025 meeting recalled "a 1937 paper by Baker and an 1897 paper by Pearson" [FS]; the master bib has `bake37-correlation` and `pear97-form`.

**The Consensus report** [CR] (29 Apr 2026; 20 searches, free tier; **AI-generated, not checked**):

- It maps five sub-areas: bounds machinery, the robustness debate, permutation testing, effect-size benchmarks, and multivariate methods.
- It claims six gaps, including that no paper gives analytic corollaries, necessary-and-sufficient symmetry conditions, a proof that one skewed marginal causes asymmetry, or constraint metrics, and that "This paper provides all four".
- The October novelty search found that most of this is already published (⚠ C6; [NM]).
- Under cross-national comparability of survey scales it lists King et al. (2003; not in master bib) and Heath et al. (2009; not in master bib).
- Its dates differ from the bib for Tchen (1976 vs 1980), Grønneberg et al. (2022, the online version of `gron24-factor`) and Holgado-Tello et al. (2008 vs 2010).

**The "compass" overview** [CP] (Aug 2025; **AI-generated, not checked**):

- It highlights a robust polychoric estimator (Welz et al.; not in master bib) and Moss & Grønneberg's partial identification.
- It also mentions sign-based resampling (Luger 2024; not in master bib), whose description, about "centered returns", suggests finance, so it is probably irrelevant.
- Its claims about R packages and BES applications have not been checked.

**The literature table** (local `archive/ai_reviews/20261124_lit_ordinal-association-table.csv`; 12 rows) lists:

- Hutson & Yu;
- Grønneberg & Foldnes;
- Shojima;
- Moss & Grønneberg;
- Holgado-Tello et al.;
- Robitzsch;
- Grether;
- Bollen & Barb;
- Kampen & Swyngedouw;
- O'Brien;
- Warrens;
- Davenport & El-Sanhurry.

All are covered above.

## 10. Reading list and bibliography to-dos

**Read before citing (priority):**

1. Whitt (1976) (C10);
2. Cureton (1959);
3. Guilford (1965);
4. Davenport & El-Sanhurry (1991), full text;
5. Collins et al. (1986);
6. Nie & Rabjohn (1979);
7. Kitagawa (1955) and Mosteller (1968);
8. the page numbers for Bernstein & Teng (1989), which need the PDF;
9. the classic Fréchet–Hoeffding sources.

**Remaining checks:**

- the remaining Consensus references, about 20% unchecked in June [HW];
- every work marked **AI only**.

**For Zotero:**

- **Not in master bib, cited in several notes:** Guilford 1965, Carroll 1945, Ferguson 1941, Bernstein & Teng 1989, Collins et al. 1986, Higham 2002, Sönning 2024.
- **Not in master bib, cited in one note:** Akkerman et al. 2014; Aronow, Samii & Assenova 2015; Boutyline & Vaisey 2017; Box & Cox 1964; Castanho Silva et al. 2020; Diaconis & Efron 1985; Embrechts et al. 2002; Evans, Heath & Lalljee 1996; Ferrari & Cribari-Neto 2004; Goodman & Kruskal 1954; Gorsuch 1983; Heath et al. 2009; Hoffman 1963; Irpino & Romano / Verde & Irpino; Jennings 1992; King et al. 2003; Linden 2025; Luger 2024; Marsh 1996; Schober et al. 2018; Verhulst et al. 2021; Welz et al. 2024; Yang-Wallentin et al. 2010.
- **PDF on hand but no entry:** Calkins (1974).
- **Duplicate entries:** Kampen & Swyngedouw (`00-kampen`, `kamp00-ordinal`); Lodge 1979 (`08-milton`, `lodg79-comparisons`).
- **Year differences** with the notes: Hare (2021 vs 2022), Irpino et al. (2011 vs 2014), Tchen (1976 vs 1980; ⚠ C11), Holgado-Tello (2008 vs 2010), Shojima (2024 vs 2025; ⚠ C14).

## 11. Sources

| Code | File | After this document |
|---|---|---|
| SN | `archive/absorbed/20261020_lit_shojima-2025.md` | Archived |
| FN | `archive/absorbed/20261119_lit_fa-categorization.md` | Archived |
| NM | `correspondence/20261020_lit_novelty-memo.md` | Stays (correspondence) |
| OM | `correspondence/20261031_plan_memo-to-cees.qmd` | Stays (correspondence) |
| CR | `archive/ai_reviews/20260429_lit_ai-review-consensus.docx` (+ `.pdf`) | Archived (AI-generated, not checked) |
| CP | `archive/ai_reviews/20250811_lit_ai-review-compass.md` | Archived (AI-generated, not checked) |
| — | `archive/ai_reviews/20261124_lit_ordinal-association-table.csv` (local) | Archived (gitignored) |
| HW | `archive/absorbed/20260618_plan_meeting-homework.md` | Archived |
| MS | `archive/absorbed/20261023_plan_meeting-summary.md` | Archived |
| SI | `archive/absorbed/20261129_session_index-directory-review.md` | Archived |
| OL | `archive/absorbed/20250620_plan_outline-contingency-to-correlation.md` | Archived |
| FS | `archive/absorbed/20250228_plan_meeting-summary.md` | Archived |
| LC | `archive/2025_chatgpt/LLMconvos.md` | Archived |
| FO | `Meetings/Final Improved Response- Structured Paper Outline.md` (local) | Unchanged |
| MM | `paper/Min-Max of r - New Introduction v2.docx` (Cees) | Unchanged |
| RD | `paper/Rough draft text CvdE v3.docx` (Cees) | Unchanged |
| CB2 | `determinants of shrinkage - beta regressions.docx` (Cees) | Unchanged |

---

## Appendix A. Index of every cited work

**Columns.**

- *Master-bib key:* the work's key in `paper/scottAll5-BBL-URLdoi2026.bib`.
- *PDF:* whether a copy is in the local `literature/` folder.
- *Reading status:* what the notes record about how the work was read.
- *Discussed in:* the consolidated documents, and the two memos to Cees, that mention the work.

Built 30 Nov 2026 from the reference count in `archive/absorbed/20261129_repo_overlap-map.md` §11, plus Babchishin et al. (2016), which that count missed.

| Work | Master-bib key | PDF | Reading status | Discussed in |
|---|---|---|---|---|
| Achen (1977), Measuring representation: perils of the correlation coefficient | `ache77-measuring` |  | not yet read | Trends, 31 Oct memo |
| Agresti (2002), Categorical Data Analysis | `agre02-categorical` |  | cited in a 2025 ChatGPT conversation | — |
| Akkerman, Mudde & Zaslove (2014) | **not in master bib** |  | cited from memory or a secondary source | novelty memo |
| Aronow, Samii & Assenova (2015) | **not in master bib** |  | cited from memory or a secondary source | BES audit, novelty memo |
| Babchishin et al. (2016) | `babc16-influence` |  | cited only in an AI-generated review or table | — |
| Baker (1937) | `bake37-correlation` |  | recalled in a meeting — as "a 1937 paper by Baker" | — |
| Baldassarri & Gelman (2008) | `bald08-partisans` | yes | read in full | Trends, Project log, novelty memo, 31 Oct memo |
| Bernstein & Teng (1989) | **not in master bib** |  | read in full — read as Ovid HTML (no page numbers); not in master bib | Matrices |
| Bishara & Jaccard (2012) | `bish12-testing` |  | cited only in an AI-generated review or table | Inference |
| Bishop et al. (1979), rejoinder | `bish79-questions` | yes | read (pages cited) | Trends, novelty memo, 31 Oct memo |
| Bishop, Tuchfarber & Oldendick (1978) | `bish78-change` | yes | read (pages cited) | Trends, novelty memo, 31 Oct memo |
| Blinder (1973) | `blin73-wage` |  | not yet read | Trends, 31 Oct memo |
| Bollen & Barb (1981) | `boll81-pearsons` |  | cited only in an AI-generated review or table | — |
| Boole (1854), Laws of Thought | `bool54-investigation` |  | cited in a 2025 ChatGPT conversation | — |
| Bosco et al. (2015) | `bosc15-correlational` | yes | cited only in an AI-generated review or table | — |
| Boutyline & Vaisey (2017) | **not in master bib** |  | cited from memory or a secondary source | Trends, novelty memo |
| Box & Cox (1964) | **not in master bib** |  | cited by Cees | — |
| Cambanis, Simons & Stout (1976) | `camb76-inequalities` |  | cited only in an AI-generated review or table | — |
| Camettari's wife's dissertation on constraint (unnamed) | **not in master bib** |  | not identified — reference requested from Cees | Project log, 31 Oct memo |
| Carroll (1945) | **not in master bib** |  | cited from memory or a secondary source | Matrices, novelty memo |
| Carroll (1961) | `carr61-nature` | yes | read (pages cited) | Matrices, novelty memo |
| Castanho Silva et al. (2020) | **not in master bib** |  | cited from memory or a secondary source | novelty memo |
| Cohen (1988) | `cohe88-statistical` |  | cited only in an AI-generated review or table | — |
| Collins, Cliff, McCormick & Zatkin (1986) | **not in master bib** |  | not yet read | Matrices |
| Cross & Manski (2002) | `cros02-regressions` |  | not yet read | Trends, 31 Oct memo |
| Cureton (1959) | `cure59-note` | yes | not yet read — PDF added 23 Nov, not yet read | Theory, Matrices, novelty memo, 31 Oct memo |
| Davenport & El-Sanhurry (1991) | `dave91-phi` | yes | abstract only — abstract only; full text now in literature/, not yet read | Matrices |
| de Winter et al. (2016) | `dew16-comparing` |  | cited only in an AI-generated review or table | — |
| DellaPosta (2020) | `dell20-pluralistic` | yes | abstract only | Trends, novelty memo |
| Demirtas & Hedeker (2011) | `demi11-practical` |  | cited only in an AI-generated review or table | — |
| Diaconis & Efron (1985) | **not in master bib** |  | cited from memory or a secondary source | Inference, novelty memo |
| DiCiccio & Romano (2017) | `dici17-robust` |  | cited only in an AI-generated review or table | Inference |
| DiNardo, Fortin & Lemieux (1996) | `dina96-labor` |  | not yet read | Trends, 31 Oct memo |
| Duncan & Davis (1953) | `dunc53-alternative` |  | not yet read | Trends, 31 Oct memo |
| Eisinga et al. (1996) | `eisi96-deconfessionalisation` | yes: `Deconfessionalisation in the Netherlands  1964 1992.pdf` | read in full | Trends, Project log |
| Embrechts et al. (2002) | **not in master bib** |  | cited from memory or a secondary source | Theory, novelty memo |
| Erikson & Goldthorpe (1992) | `erik92-constant` |  | not yet read | Trends, 31 Oct memo |
| Evans, Heath & Lalljee (1996) | **not in master bib** |  | cited from memory or a secondary source | Trends, novelty memo |
| Featherman, Jones & Hauser (1975) | `feat75-assumptions` |  | not yet read | Trends, 31 Oct memo |
| Ferguson (1941) | **not in master bib** |  | cited from memory or a secondary source | Matrices, novelty memo |
| Ferrari & Cribari-Neto (2004) | **not in master bib** |  | cited by Cees | — |
| Fieldhouse et al. (BES, year missing) | `fiel15-british` (release unclear) |  | cited by Cees — Cees left the year as "202?" | — |
| Fisher (1935), Design of Experiments | `fish35-design` |  | cited in a 2025 outline | Inference |
| Flora & Curran (2004) | `flor04-empirical` |  | cited from memory or a secondary source | Matrices, novelty memo |
| Foldnes & Grønneberg (2021) | `fold21-sensitivity` | yes | cited only in an AI-generated review or table | — |
| Fortin, Lemieux & Firpo (2011) | `fort11-chapter` | yes | read (pages cited) — only the review itself was read | Trends, 31 Oct memo |
| Fowler (2026) | `fowl26-reassessing` | yes | read in full | Theory, Trends, Project log, novelty memo, 31 Oct memo |
| Franklin, Mackie & Valen (1992), Electoral Change | `fran92-electoral` |  | not yet read | Trends, 31 Oct memo |
| Fréchet (1951) | `frec51-tableaux` |  | cited from memory or a secondary source | Theory, novelty memo |
| Funder & Ozer (2019) | `fund19-evaluating` |  | cited only in an AI-generated review or table | — |
| Garrido et al. (2013) | `garr13-new` | yes | abstract only | Matrices, novelty memo |
| Ghosh et al. (2020), exact tests | `ghos20-exact` |  | cited in a 2025 outline | Inference |
| Gignac & Szodorai (2016) | `gign16-effecta` | yes | cited only in an AI-generated review or table | — |
| Goodman & Kruskal (1954) | **not in master bib** |  | cited from memory or a secondary source | novelty memo |
| Gorsuch (1983) | **not in master bib** |  | cited from memory or a secondary source | Matrices |
| Grether (1976) | `gret76-use` | yes | no reading recorded | — |
| Grønneberg & Foldnes (2024; online 2022) | `gron24-factor` | yes | read (pages cited) | Matrices |
| Guilford (1965) | **not in master bib** |  | not yet read | Theory, Matrices, novelty memo |
| Hardy, Littlewood & Pólya (1952), Inequalities | `hard52-inequalities` |  | cited in a 2025 ChatGPT conversation | Theory |
| Hare (2021/2022), Constrained Citizens | `hare22-constrained` (2022) | yes | abstract only — notes say 2021; bib and PDF say 2022 | novelty memo |
| Heath et al. (2009) | **not in master bib** |  | cited only in an AI-generated review or table | — |
| Higham (2002), nearest correlation matrix | **not in master bib** |  | cited in a 2025 ChatGPT conversation | Matrices |
| Hoeffding (1940) | `hoef40-masstabinvariante` |  | cited from memory or a secondary source | Theory, novelty memo |
| Hoffman (1963), Monge arrays | **not in master bib** |  | cited from memory or a secondary source | Theory |
| Holgado-Tello et al. (2008/2010) | `holg10-polychoric` (2010) |  | cited only in an AI-generated review or table — the review says 2008; bib and table say 2010 | — |
| Horn (1965) | `horn65-rationale` |  | no reading recorded | Matrices, 31 Oct memo |
| Hutson & Yu (2023) | `huts23-exact` |  | cited only in an AI-generated review or table | Inference |
| Irpino & Romano; Verde & Irpino (Wasserstein decomposition) | **not in master bib** |  | cited from memory or a secondary source — credited secondhand in the novelty memo | Theory, novelty memo |
| Irpino, Verde & de Carvalho (2011) | `irpi14-dynamic` (2014 version) | yes (2014 arXiv version) | cited from memory or a secondary source — notes cite the 2011 arXiv version | Theory, novelty memo |
| Jennings (1992) | **not in master bib** |  | cited from memory or a secondary source | Trends, novelty memo |
| Kampen & Swyngedouw (2000) | `kamp00-ordinal` (also 00-kampen) |  | cited only in an AI-generated review or table | — |
| King (1986), How not to lie with statistics | `king86-how` | yes | read (pages cited) | Trends, 31 Oct memo |
| King (1997), Ecological inference | `king97-solution` |  | not yet read | Trends, 31 Oct memo |
| King et al. (2003), anchoring vignettes | **not in master bib** |  | cited only in an AI-generated review or table | — |
| Kitagawa (1955) | `kita55-components` |  | not yet read | Trends, 31 Oct memo |
| Kozlowski & Murphy (2021) | `kozl21-issue` | yes | read (pages cited) | Trends, novelty memo, 31 Oct memo |
| Labovitz (1967, 1970) | `labo67-observations;` labo70-assignment |  | cited by Cees | — |
| Leonov & Qaqish (2020) | `leon20-correlated` | yes | abstract only | novelty memo |
| Li (2016) | `li16-performance` | yes | cited only in an AI-generated review or table | — |
| Linden (2025) | **not in master bib** |  | cited by Cees | — |
| Lodge (psychophysical scaling; no year) | `lodg79-comparisons` (also 08-milton) |  | cited by Cees | — |
| Luger (2024) | **not in master bib** |  | cited only in an AI-generated review or table | — |
| Maimon et al. (1986) | `maim86-additional` |  | cited only in an AI-generated review or table | — |
| Manski (2003) | `mans03-partial` | yes | read (pages cited) | Theory, Trends, 31 Oct memo |
| Marsh (1996) | **not in master bib** |  | cited from memory or a secondary source | novelty memo |
| McNemar (1969), Psychological Statistics | `mcne69-psychological` |  | cited from memory or a secondary source | Theory, novelty memo |
| Miller & Stouthard (1975) | `mill75-confessional` | yes | read in full | Trends, Project log, 31 Oct memo |
| Moss & Grønneberg (2023) | `moss23-partial` | yes | read (pages cited) | Project log, 31 Oct memo |
| Mosteller (1968) | `most68-association` |  | not yet read | Trends, 31 Oct memo |
| Muthén (polychoric approach; no year) | `muth84-general` (probably) |  | cited from memory or a secondary source | — |
| Nelsen (1987) | `nels87-discrete` | yes: `27740896_24988488260005561.pdf` | cited only in an AI-generated review or table | — |
| Nie & Rabjohn (1979) | `nie79-revisiting` |  | not yet read | Trends, novelty memo, 31 Oct memo |
| Norman (2010) | `norm10-likert` |  | no reading recorded | — |
| O'Brien (1979) | `obr79-use` |  | no reading recorded | — |
| Oaxaca (1973) | `oaxa73-malefemale` |  | not yet read | Trends, 31 Oct memo |
| Olsson (1979) | `olss79-maximum` |  | cited only in an AI-generated review or table | — |
| Olvera Astivia et al. (2020) | `asti20-role` |  | cited only in an AI-generated review or table | — |
| Pearson (1897) | `pear97-form` |  | recalled in a meeting — as "an 1897 paper by Pearson" | — |
| Robitzsch (2022) | `robi22-bias` |  | listed in the literature table only | — |
| Schober et al. (2018) | **not in master bib** |  | cited only in an AI-generated review or table | — |
| Shadish, Cook & Campbell (2001) | `cook01-experimental` (probably) |  | cited by Cees | — |
| Shih & Huang (1992) | `shih92-evaluating` | yes | read (pages cited) | Theory, novelty memo, 31 Oct memo |
| Shojima (2025; online 2024) | `shoj25-maximal` | yes | read in full | Theory, BES audit, Inference, Matrices, Trends, Project log, novelty memo, 31 Oct memo |
| Smithson & Verkuilen (2006) | `smit06-better` |  | cited by Cees | — |
| Sobel, Hout & Duncan (1985) | `sobe85-exchange` |  | not yet read | Trends, 31 Oct memo |
| Stouthard (1971), De verkiezingen van maart 1970 | `stou71-verkiezingen` | yes | read in full — tables described, not reproduced | Trends, 31 Oct memo |
| Stouthard(t), Acta Politica 1970s article (not identified) | **not in master bib** |  | not identified — which article Cees meant is still open | 31 Oct memo |
| Sullivan et al. (1979) | `sull79-more` | yes | read (pages cited) | Trends, novelty memo, 31 Oct memo |
| Sullivan, Piereson & Marcus (1978) | `sull78-ideological` | yes | read (pages cited) | Trends, Project log, novelty memo, 31 Oct memo |
| Sönning (2024) | **not in master bib** |  | cited by Cees — also transcribed as "Suning 2024" | — |
| Tamer (2010) | `tame10-partial` | yes | read (pages cited) | Theory, Trends, 31 Oct memo |
| Tchen (1976) | `tche80-inequalities` (1980) |  | cited only in an AI-generated review or table — the review says 1976; the bib entry is 1980, same title | — |
| Tetlock (2005), Expert Political Judgment | `tetl05-expert` |  | cited in a 2025 ChatGPT conversation | — |
| Tillie (no year) | **not in master bib** |  | cited by Cees | — |
| Uebersax (2000), comparing correlation coefficients | `uebe00-framework` |  | cited by Cees | — |
| Van der Brug (2001) | `van01-perceptions` (probably) |  | abstract only | Trends |
| van der Eijk & Rose (2015), Risky Business | `eijk15-risky` | yes | read (pages cited) | Matrices, Project log, novelty memo, 31 Oct memo |
| Verhulst et al. (2021) | **not in master bib** |  | cited only in an AI-generated review or table | — |
| Warrens (2008) | `warr08-association` | yes | listed in the literature table only | — |
| Welz et al. (2024), robust polychoric | **not in master bib** |  | cited only in an AI-generated review or table | — |
| Whitt (1976), Bivariate distributions with given marginals | `whit76-bivariate` |  | cited from memory or a secondary source | Theory, novelty memo |
| Whitt (1978) (variant year) | see Whitt (1976) |  | cited in a 2025 ChatGPT conversation — variant year for Whitt (1976) in the chats | Theory |
| Witt (1967) (prompt only) | **not in master bib** |  | cited in a 2025 ChatGPT conversation — prompt only; ChatGPT answered about Ernst Witt | Theory |
| Witt (1968) (ChatGPT-supplied; unverified) | **not in master bib** |  | cited in a 2025 ChatGPT conversation — ChatGPT-supplied full reference, unverified; probably a garbled Whitt (1976) | Theory |
| Wylie (1976) | `wyli76-effects` |  | abstract only | Theory, novelty memo |
| Yang-Wallentin et al. (2010) | **not in master bib** |  | cited only in an AI-generated review or table | — |

**PDFs in `literature/` not discussed in any note yet:**

| Work | Master-bib key | PDF | Status |
|---|---|---|---|
| Calkins (1974), effects of non-normal distribution shape on r | **not in master bib** | yes | no note yet |
| Kiwanuka et al. (2022), polychoric correlation in nursing research | `kiwa22-polychoric` | yes | no note yet |
| Morata-Ramírez & Holgado-Tello (2013), construct validity of Likert scales | `mora13-construct` | yes | no note yet |
| Schefzik et al. (2021), waddR | `sche21-fast` | yes | used for the Wasserstein decomposition (§1) |
