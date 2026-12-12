# Version 1.3: plan

Written 2026-12-07 on branch `AI-Fiscal-V1.2`. Version 1.2 publishes the
fiscal year 2030 update ([`v1_2_plan.md`](v1_2_plan.md), "Release split",
Decision 7). Version 1.3 is the next update. Bracketed numbers point to the
references at the end; "plan" points to a section of `v1_2_plan.md`.

Research in sections 3 and 4 was done by web search on 2026-12-06. Each
number is marked **(P)** when it was read on the primary page or through
FRED, and **(S)** when it comes from a secondary report. cbo.gov blocked
automated reads, so CBO's February outlook was read from the govinfo copy
[1].

## 1. What Version 1.3 is

- **(a) The ten-year window.** Federal revenue for FY2027-2036, by year and
  in total, with the rules for the years after 2030.
- **(b) A starting point on current data.** The shock paths re-anchored to
  the latest labor-share and growth readings, and the baseline checked
  against what CBO itself assumes.
- **(c) Tax-Data's rebuilt file as the input** (candidate; section 5).
- Not in Version 1.3: sizing the shock in the national accounts, the
  corporate module, the asset ledger (Version 2.0); labor-side modeling
  (Version 2.1).

## 2. What is already built

- **Annual window.** `window: annual` over tax years 2025-2036; one
  counterfactual file per year per scenario; tables by fiscal year and
  `revenue_window_totals.csv` (plan, rung 4; `code/17_annual_tables.R`).
- **Shock paths.** Through 2030, the survey's growth rate against CBO's
  annual path and a straight-line labor share from 2025 to the 2030 value.
  After 2030, three rules: `to_2050` (reference), `hold_gap`,
  `continue_growth` (plan, Decision 6; `code/02_params.R`).
- **Runs on one commit** (`083c164`, clean tree): the reference
  `v1_2_reference-202610291912` and six sensitivities (plan, Decision 6).
- **Results, reference.** Moderate, labor share falls, proportional rule,
  with the corporate tax: FY2030 $133.8B; FY2027-2036 $2,313B (Slow $132B,
  Rapid $4,329B). Holding the 2030 gap: $1,260B.
- **Early-evidence check.** `code/18_early_evidence.R` and a dated snapshot
  of observed data (`config/calibration/early_evidence_observed.csv`,
  retrieved 2026-10-28; now stale, section 3).
- **Cost of one annual run.** 31 minutes on 12 cores, 281 GB peak memory
  (request 340 GB), 233 GB of scratch.

## 3. What the ten-year results assume, and what the research says

- **A1. The path after 2030 is ours.** Straight lines from the survey's
  2030 pair to its 2050 pair (growth 2.0 / 2.8 / 3.5 percent, labor share
  52 / 50 / 45 percent; Karger et al. online appendix Tables 20 and 40
  [2]).
  - 87 percent of Moderate's ten-year total comes from FY2031-2036.
  - No published source gives an annual path between 2030 and 2050.
- **A2. All of the survey's growth difference from CBO is AI.**
  - CBO's baseline already has AI in it: 0.1 point a year of total factor
    productivity growth, 1 percent of nonfarm-business output by 2036, and
    strong AI investment in 2026 **(P)** [1, pp. 36-39].
  - CBO says its AI framework leaves out capital productivity, new tasks,
    and faster innovation **(S)** [3].
  - Forecasters sit above CBO for 2027-2029 for reasons CBO calls timing
    and current-law assumptions: Fed median 2.4 / 2.2 / 2.1 percent **(P)**
    [4], Survey of Professional Forecasters 2.3 / 2.1 / 2.2 **(P)** [5],
    against CBO's 1.9 / 1.8 / 1.8 **(P)** [1, Table D-1].
  - In 2026 there is no gap: real GDP over three quarters is 2.4 percent
    above 2025, CBO's own number **(P)** [6].
- **A3. The baseline nonfarm-business labor share is flat at 55.5
  percent.**
  - CBO publishes no labor-share path. It projects wages and salaries flat
    at about 42 percent of GDP and domestic corporate profits falling from
    11.3 to 9.9 percent by 2030 **(P)** [1, Table D-1, pp. 42-44].
  - Observed 2026 Q3: wages and salaries 41.0 percent of GDP, domestic
    profits about 13.2 percent **(P, ratios computed from FRED)** [6].
  - BLS's published level is 53.0 percent in 2026 Q3, the lowest in the
    series; 2025 averages about 54.3 percent on the current vintage **(P)**
    [7]. The survey's 55.48 percent base is not on today's series, so its
    values are usable as changes, not levels.
- **A4. The 2025-2030 path is a straight line from 2025.**
  - The observed fall is faster. First half of 2026 against first half of
    2025: −1.6 percent on the 5 November 2026 vintage, about 0.9 points
    **(P)** [7, 8]. The paths imply −0.2 / −0.5 / −1.3 percent.
  - The same comparison was −3.2 percent on the 28 October vintage; BEA's
    annual update halved it. The 2025 quarters moved about 0.8 percent in
    one revision **(P)** [8].
  - Other measures agree on direction, 2026 Q3 against 2025 Q3:
    compensation over gross domestic income −2.2 percent, corporate sector
    −3.3 percent, corporate profits over gross domestic income +1.8 points
    **(P, ratios computed from FRED)** [6].
  - Attribution is open. Federal Reserve Governor Barr reports little
    displacement of workers by AI so far **(P)** [9]; the decline is within industries
    **(P)** [10] and goes with faster industry productivity growth **(P)**
    [11]; a 7 percent annualized rise in the nonfarm-business output
    deflator in 2026 Q2 is part of it **(P)** [7].
- **A5. Each year is an independent cross-section.** AI income does not
  accumulate into wealth; nothing carries between years except in the
  deferred-retirement sensitivity (plan, rung 4).
- **A6. Current law as of July 2026, no behavioral response, no feedback
  from revenue to debt or GDP.**
  - Final FY2026 receipts against CBO's February projection: individual
    income tax +$94.5B, payroll −$14.2B, corporate −$22.6B, customs −$245B
    **(P)** [12; 1]. The corporate shortfall is attributed to the 2025
    law's expensing **(S)** [13], with profits about 14 percent above CBO's
    path.

## 4. Where the survey sits among later projections

- **Growth added per year.** The survey's Moderate is +0.6 point and Rapid
  +1.3 over Slow.
  - Below Moderate: CBO +0.1 **(P)** [1]; Penn Wharton, peak +0.2 **(P)**
    [14]; Acemoglu, about +0.07 **(P, via [15])**.
  - Near Moderate: J.P. Morgan +0.5 **(P)** [16]; Dynan, Elmendorf, and
    Sheiner +0.5 in three of four scenarios **(P)** [17]; Aghion and Bunel
    +0.7 **(P, via [15])**; OECD December 2026, +0.2 to +0.6 **(S)** [18].
  - Near Rapid: Dynan, Elmendorf, and Sheiner's fourth scenario +1.0 **(P)**
    [17]; Goldman Sachs (2023) +1.5 **(P, via [19])**.
  - Far above: Korinek, Jones, and others, 5.4 and 15.4 percent growth in
    2030 **(P)** [19]; Tabarrok's techno-optimist case, 10 percent **(P)**
    [20].
- **Labor share, change in points.** The survey: −0.5 / −1.5 / −3.5 by
  2030.
  - Korinek, Jones, and others: −0.6 / −3.9 / −14.8 by 2030; their survey
    of US adults, median −2.8 **(P)** [19].
  - Tabarrok: −3.4 / −8.6 / −37.1 over ten years **(P)** [20].
  - J.P. Morgan assumes 52 percent of GDP against 55 in the past decade,
    not attributed to AI **(P)** [16].
  - No official institution publishes a labor-share path under AI.
- **Closest in method.** Two papers size AI as productivity growth above
  CBO's baseline and follow the federal budget: [17] and Harris, Mehrotra,
  and Overcash **(P)** [21]. Read both before fixing the design.

## 5. Tax-Data's rebuilt file

- **What it is.** Tax-Data's rebuilt pipeline (branch
  `rebuild-joint-model`), which Affordability-Index now matches to. Not in
  the shared store. Runs cover 2015-2075 and are installed on Tax-Data's
  scratch: 13 November 2026 (code `06b1c0e`) and 1 December 2026
  (`606ac39`). Affordability-Index pins a frozen copy of the first, 2017-2026
  only [22].
- **What fits.** The 179 columns of vintage `2026050315` plus nine
  `forbes_*` columns; `load_tax_units()` reads it; about 464,000 records a
  year against 221,000.
- **How 2030 differs** (weighted totals, `2026050315` against the 1
  December install; computed 2026-12-06):

  | Item | `2026050315` | Rebuild |
  |---|---|---|
  | Tax units (millions) | 201.2 | 194.9 |
  | Wages ($B) | 13,820 | 14,190 |
  | Dividends ($B) | 531 | 650 |
  | Short-term gains net ($B) | −298 | −1,001 |
  | Long-term gains net ($B) | 857 | 957 |
  | Partnership net income ($B) | 550 | 370 |
  | Taxable pension and IRA distributions ($B) | 2,214 | 2,206 |
  | Bonds ($B) | 8,808 | 6,621 |
  | Pass-through equity ($B) | 38,600 | 42,306 |
  | All assets ($B) | 242,029 | 236,648 |
  | Top 1% / top 0.1% share of assets | 35.5% / 14.1% | 36.7% / 16.2% |

- **What must change here first.**
  - *Capital losses.* `kg_st` and `kg_lt` now include loss carryovers from
    earlier years. `compute_yi_capital()` (`code/01_load_data.R`) adds them
    in full, so the capital base would carry about $700B more short-term
    loss. Affordability-Index reads the net after the $3,000 limit [22,
    D138]. This model needs a stated gains concept.
  - *Companion files.* The rebuild writes `tax_units_<year>.csv` and state
    weights only; check what Tax-Simulator reads beside them at the pin.
  - *Tax-Simulator pin.* Affordability-Index runs the rebuilt file at
    `41ab251`; this model is at `256f03ea9` with three local patches.
  - *Baseline.* The rebuild's projection years use Macro-Projections
    `v3/2026110912`; this model's anchors are CBO's February 2026 outlook.
  - *Run size.* Twice the records: plan for about twice the memory and
    scratch of section 2.
  - *A stable vintage.* Three installs in three weeks moved the gains,
    rent, and wealth lines; pin a published vintage.

## 6. Decisions for John

- **D1. Labor-share anchor.** Options:
  - keep the survey's path unchanged (Version 1.2's choice);
  - read the survey as changes from its base and put the observed change
    in place of the 2026 point, so less of each preset's shift remains
    (Moderate: about 0.6 of 1.5 points);
  - start the survey's full change from the latest reading, which puts
    levels below what respondents forecast.
- **D2. Growth anchor.** With no excess growth in 2026: keep the 2030 GDP
  gap (the remaining years catch up) or shrink it by the year that has
  passed.
- **D3. Share and growth move separately?** The data show the share moving
  without the growth. The presets tie them together; Decision 6 ruled out
  splitting them after 2030.
- **D4. AI already in CBO's baseline.** Subtract CBO's 0.1 point from the
  growth gap, or leave it and say so.
- **D5. Baseline share.** Flat (CBO's shape) from the survey's base, or
  from the current level.
- **D6. Which labor-share measure and vintage.** BLS nonfarm business (the
  survey's concept, heavily revised) or a BEA measure; the vintage date to
  freeze.
- **D7. Presentation of the window.** Decision 6 says FY2030 first and the
  window as a range across the post-2030 rules. Confirm after D1-D5.
- **D8. Tax-Data rebuild.** In Version 1.3 or later; the gains concept.
- **D9. A current-trend path.** Whether to add a fourth path that extends
  the observed 2025-2026 change, beside the three presets.
- **D10. BLSMM version and baseline for debt to GDP.** The debt-to-GDP
  step (`code/15_blsmm_debt_gdp.R`, Appendix Figure 4) runs the Budget Lab
  Small Macro Model (BLSMM). Version 1.2's reference run
  (`v1_2_reference-202612070835`) used a clone whose `model/` and `data/`
  equal BLSMM `v1.8.0` (`65df894`), the version behind v1.0.0 and v1.0.1.
  BLSMM `main` has since moved in two ways:
  - **Two corrections** (BLSMM PR #10, `f1b4a3f`, merged 2026-11-04) [25]:
    the first year's potential-growth deviation now feeds the outlay
    ratio, and the debt proxy uses the baseline's year-by-year effective
    rate instead of a flat 3.25 percent. Measured 2026-12-11 on Version
    1.2's FY2030 revenue changes, same CBO February 2026 baseline: every
    2030 debt-to-GDP decline is larger, by 0.08-0.09 points (Slow),
    0.78-0.79 (Moderate), and 1.58-1.59 (Rapid). Moderate, labor share
    falls, proportional rule: −3.93 → −4.72 points. `v1.8.0` reproduces
    the run's published figures exactly. Comparison:
    `output/blsmm_v1_8_0_vs_f1b4a3f/a_vs_b_2030.csv` (local, gitignored).
  - **A new default baseline** (BLSMM `v1.8.1`, PR #14, 2026-11-30) [26]:
    calibrated to the Philadelphia Fed's 2026 Q4 Survey of Professional
    Forecasters, forecast years FY2027-2036. It overwrites the
    `data/blsmm_v1_8_*.csv` files the step reads by name; the CBO
    February 2026 baseline moved to `data/baselines/cbo_2026_02/`. The
    step as written would run on the new baseline without error, and its
    2025 start year and phase-in assume the old forecast window.

  To decide: the BLSMM pin for Version 1.3 (the corrected code is the
  default; open PR #3 adds the pin check and should read the pin from the
  run's `inputs/params.yaml`); which BLSMM baseline goes with D1-D5's
  re-anchoring (CBO February 2026, consistent with our tax baseline, or
  the survey baseline); and whether to target AI-Fiscal's own GDP gap.
  BLSMM now hits Karger's growth rate from its own baseline (1.93 percent
  a year over 2025-2030, against 1.91 for CBO's path), so its 2030 GDP
  gain is slightly below ours (Moderate +3.28 against +3.41 percent;
  Rapid +6.79 against +6.99). The window outputs (section 7, item 5) need
  debt to GDP by year, which the step does not yet produce: it runs one
  year, phases revenue in linearly, and records no BLSMM commit in the
  run manifest.

## 7. Work, in order

1. **Checks that cost little.**
   - ~~Whether the survey report was revised after the appendix our
     inputs come from.~~ **Checked 2026-12-07 (P)** [24]: the report was
     revised on 2026-05-20 (v1.1), and every input is unchanged.
     Economists' medians, Tables 19, 20, 39, and 40: growth 2.0 / 2.6 /
     3.3 percent to 2030 and 2.0 / 2.8 / 3.5 percent to 2050; labor share
     55.0 / 54.0 / 52.0 percent in 2030 and 52.0 / 50.0 / 45.0 percent in
     2050; 2025 base 55.48 percent. Table numbers are the same.
   - Refresh the early-evidence snapshot after BLS's revised 2026 Q3
     release (8 December) and BEA's third estimate (23 December):
     `Rscript code/18_early_evidence.R <run dir> --refresh`.
   - Read [17] and [21].
2. **Decisions D1-D6**, on a short memo with the refreshed data.
3. **Re-anchoring as settings.** New keys in
   `config/scenario_params.yaml` at their Version 1.2 values, an overlay
   `v1_3_reference`, and the observed series as a dated calibration receipt
   in `config/calibration/`. The Version 1.2 setting must still reproduce
   its run.
4. **Bridge.** Version 1.2 → each re-anchoring step → Version 1.3, at
   FY2030 and for the window, one run per step.
5. **Window outputs.** Long-format tables and one workbook (plan, E1b and
   E2); debt to GDP by year, on the BLSMM version and baseline D10 sets;
   the ten-year figure set (figure plan F5) in
   the `ai-fiscal` collection; the early-evidence exhibit.
6. **Tax-Data rebuild**, if D8 puts it here: the gains concept, a
   single-year run on the rebuilt file at the current pin, then its own
   bridge step and a regenerated synthetic fixture.
7. **Release.** Methodology document, CHANGELOG, article update.

## References

1. Congressional Budget Office, *The Budget and Economic Outlook: 2026 to
   2036*, February 2026. Read from
   <https://www.govinfo.gov/content/pkg/CMR-Y10-00199317/pdf/CMR-Y10-00199317.pdf>.
2. Karger et al., NBER Working Paper 35046 (2026), online appendix dated
   2026-04-01, <https://www.nber.org/data-appendix/w35046>.
3. Congressional Budget Office (Aaron Betz), "Understanding Productivity
   Growth in CBO's Economic Forecast", slides, 28 July 2026,
   <https://www.cbo.gov/system/files/2026-07/62564-NABE-Productivity-Growth.pdf>
   (read on a mirror).
4. Federal Reserve, Summary of Economic Projections, 16 September 2026,
   <https://www.federalreserve.gov>.
5. Federal Reserve Bank of Philadelphia, Survey of Professional
   Forecasters, 16 November 2026.
6. Bureau of Economic Analysis, GDP second estimate for 2026 Q3, 25
   November 2026, through FRED (series GDPC1, GDP, GDI, COE, WASCUR,
   CPROFIT, A442RC1Q027SBEA, A451RC1Q027SBEA, A445RC1Q027SBEA).
7. Bureau of Labor Statistics, *Productivity and Costs*, 2026 Q3
   preliminary, 5 November 2026, <https://www.bls.gov>.
8. FRED and ALFRED, series PRS85006173 (nonfarm business labor share,
   index), vintages 2026-03-10 to 2026-11-05,
   <https://fred.stlouisfed.org/series/PRS85006173>.
9. Michael Barr, Federal Reserve Board, speech, 12 November 2026,
   <https://www.federalreserve.gov>.
10. Federal Reserve Bank of New York, Liberty Street Economics, 24 June
    2026.
11. Federal Reserve Bank of Boston, Current Policy Perspectives 26-11, 24
    November 2026.
12. US Treasury, Monthly Treasury Statement, September 2026, Table 4,
    through the Fiscal Data API, <https://fiscaldata.treasury.gov>.
13. Congressional Budget Office, Monthly Budget Review: Summary for Fiscal
    Year 2026, 9 November 2026.
14. Penn Wharton Budget Model, "Projected Impact of Generative AI on Future
    Productivity Growth", 8 September 2025,
    <https://budgetmodel.wharton.upenn.edu/issues/2025/9/8/projected-impact-of-generative-ai-on-future-productivity-growth>.
15. Carollo, Crane, Garcia Molina, and Nichols, "AI and the U.S. Economy:
    Current Evidence", Finance and Economics Discussion Series 2026-074,
    <https://www.federalreserve.gov/econres/feds/files/2026074pap.pdf>.
16. J.P. Morgan Asset Management, "A brighter productivity outlook for the
    AI era", 19 October 2026,
    <https://am.jpmorgan.com/sg/en/asset-management/liq/insights/portfolio-insights/ltcma/a-brighter-productivity-outlook-for-the-ai-era/>.
17. Dynan, Elmendorf, and Sheiner, "How Might Fiscal Policy Respond to the
    Rise of AI?", NBER Working Paper 35437, July 2026,
    <https://www.nber.org/papers/w35437>.
18. OECD, *Economic Outlook*, December 2026, special chapter on AI
    (launch remarks),
    <https://www.oecd.org/en/about/news/speech-statements/2026/12/launch-of-the-oecd-economic-outlook-remarks-by-oecd-secretary-general-mathias-cormann.html>.
19. Korinek, Jones, Sacher, Cotter, and McCrory, "Economic Scenarios for
    Transformative AI", CEPR Discussion Paper 21939, 15 September 2026,
    <https://cepr.org/publications/dp21939>.
20. Tabarrok, "How Much Redistribution Will AI Require?", September 2026,
    <https://alextabarrok.com/papers/how-much-redistribution-will-ai-require.pdf>.
21. Harris, Mehrotra, and Overcash, "Can AI restore fiscal sustainability
    in the US?", Brookings, 1 July 2026,
    <https://www.brookings.edu/articles/can-ai-restore-fiscal-sustainability-in-the-us/>.
22. Affordability-Index repository: `config/inputs.csv` (row `tax_data`),
    `docs/decisions_log.md` (D116, D138, D139),
    `docs/framework/30_tax_data_issues.md`; the frozen copy's
    `PROVENANCE.txt`.
23. Third Way, "How Will AI Impact the Federal Budget", 17 June 2026,
    <https://www.thirdway.org/memo/how-will-ai-impact-the-federal-budget>
    (footnote citing the revision).
24. Karger et al., "Forecasting the Economic Effects of AI", Forecasting
    Research Institute, first published 2026-03-31, last revised
    2026-05-20 (v1.1),
    <https://forecastingresearch.org/pdf/economic-effects-of-ai.pdf>.
25. Budget-Lab-Small-Macro-Model pull request #10, "Match Excel psi
    first-year feedback and RG_base debt-proxy anchor", merged 2026-11-04,
    <https://github.com/Budget-Lab-Yale/Budget-Lab-Small-Macro-Model/pull/10>.
26. Budget-Lab-Small-Macro-Model pull request #14, "Default baseline
    calibrated to the 2026 Q4 SPF (v1.8.1)", merged 2026-11-30,
    <https://github.com/Budget-Lab-Yale/Budget-Lab-Small-Macro-Model/pull/14>.
