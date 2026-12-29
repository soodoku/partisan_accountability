## In-N-Out: Asymmetry in Ideological Accountability

### Data and Analysis

**Note:** Most of the analysis was conducted in 2012--2013.

* **Approval (Table 1; Appendix Tables A1 to A4; Figure 1)**
    - [Approval Data](data/polldwcf.csv)
        + see [Harvard Dataverse](https://dataverse.harvard.edu/dataset.xhtml?persistentId=doi:10.7910/DVN/I4ZGIN) for a major portion of the surveyUSA data.
    - [Tausanovitch & Warshaw State Ideology Data](data/states_estimates.csv)
    - [Tausanovitch & Warshaw State Party Ideology Data](data/states_parties_estimates.csv)
    - [Analysis Script](scripts/approve.R)

* **CCES (Tables 2 and 3; Appendix Tables C1 and D1; Figures 2 and 3)**
    - [CCES Data](data/cces_2006_common.RData) (.Rdata)
    - [DW-Nominate Data for Senate](data/dwnominate.senate.DTA) (.dta)
    - [Recode Script](scripts/cces_recode.R)
    - [Analysis Script](scripts/cces_analysis.R)

* **YouGov Experiment (Table 4):**  
    - [Data](data/yg_exp.csv)
    - [Script](scripts/yg_exp.R)
    - [Screenshot of the experiment](figs/yg_screenshot.tif)

### Running the analyses

Run the linked scripts from the repository root with Rscript. Install car,
foreign, lme4, ltm, plyr, texreg and [goji](https://github.com/gojiplus/goji).
`Rscript --vanilla scripts/check.R` runs all three analyses and checks the
coding and samples. The scripts write figures to `figs/` and may replace
`Rplots.pdf` and `texreg.doc` in the repository root.

### Reading the results

* The experiment includes Democratic position 5 in the party-match models.
  This raises the number of observations with a rating and a self-placement
  from 684 to 914 for spending and from 704 to 935 for abortion. Table 4
  compares assigned positions directly, so its cell means are unchanged.
* [Party codes](https://voteview.com/articles/data_help_parties) 100 and 200
  denote Democrats and Republicans, respectively. For governors we use the
  recorded governor affiliation when available and omit the ambiguous Virginia
  Warner CF score. Reassigning four Democratic senator records changes the
  Democratic approval slope on the rescaled CF score from .1170 to .1156
  with state indicators. All four lack a DW-NOMINATE score.
  The governor and president models exclude senators. Clustering by name
  treats different spellings of a name as separate groups.
* For the 2006 CCES we match senators by state and surname in the 109th
  Congress. Previously 61,428 respondent–senator slots drew a score from
  the 108th Congress, and 173 Nebraska slots used Florida’s Nelson.
  In all, 52,514 scores change. The 36 slots for DC remain missing.
  Perception plots use the recorded party and count each of the 44
  Democrats and 55 Republicans separately, even when scores coincide.
* The CCES joint scale uses six items. Higher scores are more liberal.
  For Democrats a higher senator score is farther in the party direction,
  and for Republicans a lower score is farther in the party direction.
  Equal scores fall in neither group. Wholly unanswered batteries yield
  missing scores. The in-party perceived-distance analysis now uses 27,386
  ratings instead of 30,239. The appendix compares each partisan group
  with independents. The historical models use a random intercept for
  senator slot (two levels), which leaves repeated ratings by a respondent
  unaccounted for. Some fits have zero estimated variance components.
  The historical perception comparisons assume separately fitted scores
  share a unit and origin. Their magnitudes depend on that assumption.

### Suggested Citation

Sood, Gaurav, and Shanto Iyengar. 2018. All in the Eye of the Beholder: Asymmetry in Ideological Accountability. In The Feeling, Thinking Citizen: Essays in Honor of Milton Lodge. Edited by Howard Lavine and Charles S. Taber. Routledge.

<!-- adjacent:start -->

## 🔗 Adjacent Repositories

- [soodoku/partisan_broadband](https://github.com/soodoku/partisan_broadband) — Replication materials for The Hostile Audience: broadband access and partisan affect \(AJPS 2017\)
- [soodoku/partisan_heads](https://github.com/soodoku/partisan_heads) — Replication Materials for "The Parties in our Heads: Misperceptions About Party Composition and Their Consequences"
- [soodoku/kirkuk](https://github.com/soodoku/kirkuk) — Data and scripts behind the paper "What Future For Kirkuk?"
- [soodoku/partisan_scandal](https://github.com/soodoku/partisan_scandal) — Partisan Scandals
- [soodoku/speech-learn](https://github.com/soodoku/speech-learn) — Modeling Relationship Between Congressional Speech and Ideology

_Powered by [Adjacent](https://github.com/gojiplus/adjacent)_

<!-- adjacent:end -->
