---
output:
  word_document: default
  html_document: default
---
# Methodology: How potential AI futures interact with the current tax system

## Introduction

This document describes the methodology behind The Budget Lab's report
*How potential AI futures interact with the current tax system*. We
combine projections of the economic effects of AI over the medium term
from Karger et al. (2026) with the same microdata that powers our tax
microsimulation model to produce a counterfactual estimate of each tax
unit's capital and labor income under different AI scenarios. The
analysis isolates the mechanical revenue impact of the three
interacting features of any potential AI growth scenario: increased
GDP growth, a shift in the labor- and capital-share of factor income,
and a change in the distribution of labor income.

The simulation runs end-to-end at the tax-unit level, and almost every
distributional output is computed from per-unit microdata. The one
exception is the corporate income tax (CIT): we capture the revenue
effect of the shock on the CIT base through a single macro wedge,
rather than re-deriving corporate liability from per-firm data, and
discuss the implications of that choice below.

The model is calibrated as a *constant-realization* simulation: $X$ —
the aggregate AI-induced capital income flow — is sized off the
on-1040 realized taxable base, so the baseline realization rate (and other 
factors like the taxation of retirement income) is already
embedded in the construction. Under this assumption, AI capital
income is realized in-year at the same rate as the baseline stock.

*This document describes model Version 1.2.* Version 1.2 keeps the
design of the original release and changes how the survey's shock is
mapped to the economy, which fiscal year it covers, and which assets
receive the capital flow. Each change is described where it applies and
marked "Version 1.2"; the section "What changed in Version 1.2" lists
them with their effect on the headline estimate.

## Data and baseline construction

### The tax microsimulation file

All tax-side computations use The Budget Lab's tax microsimulation.
The base file is the 2015 IRS Public Use File (PUF, ~150,000 records),
supplemented with non-filer imputations and aged to the baseline year
through SSA population weights and CBO economic scaling. The
Tax-Simulator calculator handles individual income tax (AGI, standard
and itemized deductions, ordinary and preferential rates, AMT, NIIT,
EITC, CTC, CDCTC, education credits, Saver's, QBI) and the payroll-tax
module. It does not handle the corporate income tax or the estate tax;
we address the CIT through the wedge described below.

The tax microsimulation alone does not carry asset-level wealth, which
we need to allocate AI-driven capital income across households. To
address this, each year pairs the PUF income columns with imputed
asset holdings drawn from the Federal Reserve's Survey of Consumer
Finances (SCF): cash, equities, bonds, retirement balances, life
insurance, annuities, trusts, real-estate funds, primary and other
home values (gross — mortgage liabilities are imputed alongside but
excluded from the allocation base), and pass-through equity, as well
as active/passive splits for S-Corp and partnership profit. The PUF-SCF match is
validated against aggregates from NIPA, SOI, and the Distributional
Financial Accounts (DFA) upstream in the data pipeline. This project
uses the PUF-SCF matched file as the ground truth.

We specify a tax unit's income as $Y_{j,i}^{X}$, where $X$ specifies the
type of income (labor, capital, etc.), $j \in \{0,1\}$ specifies before
or after the shock, and $i$ is a tax-unit index. The aggregate income
values lack the $i$ subscript (e.g. $Y_0^L = \sum_i w_i\,Y_{0,i}^L$).
Each tax unit has a PUF weight $w_i$ that has been adjusted to match the
SSA and CBO targets discussed above. In the code these per-unit measures
are the columns `y_l` and `y_k`.

### Per-unit labor and capital aggregates

Once the merged file is loaded, we group a tax filer's pre-shock income
into two buckets:

- **Labor income** ($Y_{0,i}^L$): wages, sole-proprietor
  and farm income, and the labor portion of each unit's S-Corp and
  partnership net profit.
- **Capital income** ($Y_{0,i}^K$): interest (taxable
  and exempt), dividends (ordinary and preferential), realized capital
  gains, other gains, net rent and estate income, taxable IRA and
  pension distributions, plus the capital portion of S-Corp and
  partnership net profit.

These values are used only for designing the shock; the
counterfactual file ultimately uses the underlying PUF columns, not
$Y_{0,i}^L$ or $Y_{0,i}^K$.

### Splitting pass-through profit between labor and capital

S-Corp and partnership profit blends true entrepreneurial labor ("a
partner is paid for working") with returns on invested capital ("a
partner is paid for owning"). The split matters: a shift from wages
to capital income carries different tax consequences than a shift
from wages to pass-through active income, even when the dollar
amount is the same. To address this we adopt the Saez and Zucman
(2020) decomposition, which applies the wage threshold $W^\star$
directly at the tax-unit level.

For each tax unit, let $W^\star$ be the 99.99th percentile of positive
wages. Within each active pass-through bucket (S-Corp active,
partnership active), profit up to $W^\star$ is classified as 25%
capital / 75% labor; profit above $W^\star$ is 75% capital / 25%
labor. Passive profit is flat 75% capital. The intuition is that an
active partner earning at or below typical top-end wages looks like
they are being paid mostly for their labor, while an active partner
whose draw vastly exceeds top wages is more plausibly receiving rents
on firm capital. SZ (2020) apply $W^\star$ as a firm-level threshold; we
apply it directly at the tax-unit level (no owner-manager $\bar n$
bridging), which collapses the multi-owner dimension. The simplification
matters most at the very top of the wage distribution, where a small
share of pass-through profit sits above $W^\star$ either way.

## Macro shock parameterization

Table 1 reports the values that are implied by our implementation of
Karger et al. (2026) economic forecasts. The key parameters are:

- a post-shock labor / capital share of factor income ($\theta_1^L$,
  $\theta_1^K$) at the policy horizon, reported as a 5-year-ahead
  median across analyst forecasts;
- an annualized real GDP growth rate $r_{ai}$ over the same
  horizon, again as a median across forecasts; and
- a labor-income inequality parameter ($\lambda$) that alters the
  distribution of positive labor income.

For each variant, we estimate a version with and without the shift in
the capital-labor share (denoted $\chi \in \{R, F\}$). We therefore have
a policy shock defined by $\{r_{ai}, \theta_1^L, \theta_1^K\}$. We use
$g$ to denote five-year cumulative growth rates and $r$ to denote annual
growth rates.

Three intensity variants are published: Slow, Moderate, and Rapid
(labeled S, M, R). We take 2030 as the baseline year to match
Karger's 5-year horizon and pin every variant from Tables 19 (growth
rates) and 39 (labor shares).

Karger et al. (2026) surveys several respondent groups (economists, AI
experts, superforecasters, and the general public); we use the
medians for the economist group (the "Economists" column of Tables 19
and 39) for both inputs. Our microsimulation already ages the IRS PUF
to the baseline year along the Congressional Budget Office's (CBO)
baseline growth path. CBO's baseline
already embeds a small AI effect (+0.1 percentage point a year of
total factor productivity growth), so our AI bumps are measured
relative to that path rather than to a no-AI counterfactual.

*Version 1.2.* The baseline path is CBO's projected real GDP by
calendar year (February 2026 economic projections; 2026 = 2.36%),
replacing the rounded fourth-quarter growth rates of the report table
(2026 = 2.2%, 2027+ = 1.8%) that Version 1 compounded. The survey's
growth rates are annual averages, so the calendar-year path is the
matching basis.

*Correction (v1.0.1).* Version 1.0.0 took the 2030 labor shares from
the pooled all-respondents ("Total") column of Table 39 (Moderate
53.8%, Rapid 51.3%) while taking GDP growth from the Economists column.
Version 1.0.1 uses the Economists column for both (Moderate 54.0%,
Rapid 52.0%).

### Table 1. Key parameters

|                                                            | **Slow (S)** | **Moderate (M)** | **Rapid (R)** |
|------------------------------------------------------------|-------------:|-----------------:|--------------:|
| *AI-adoption inputs (5-year horizon, 2025–2030)*           |              |                  |               |
| Annual GDP growth under AI ($r_{ai}$)                      |       2.0%   |        2.6%      |       3.3%    |
| 2030 capital share ($\theta_1^K$)                          |      45.0%   |       46.0%      |      48.0%    |
| 2030 labor share ($\theta_1^L = 1 - \theta_1^K$)           |      55.0%   |       54.0%      |      52.0%    |
| *Derived growth bumps, cumulative over 5 years, above CBO* |              |                  |               |
| GDP ($g_Y$)                                                |      0.42%   |        3.41%     |       6.99%   |
| Capital ($g_K$)                                            |      1.28%   |        6.06%     |      13.45%   |
| Labor ($g_L$)                                              |     −0.28%   |        1.24%     |       1.69%   |
| *Economy-wide labor share implied (baseline 54.9%)*        |      54.5%   |       53.8%      |      52.2%    |
| *Labor-income inequality parameter $\lambda$ (k = 1)*      |              |                  |               |
| Compressive ($\lambda_{S2} = 1 - k \cdot g_Y$)             |      0.996   |        0.966     |       0.930   |
| Proportional ($\lambda_{S0}$)                              |      1.000   |        1.000     |       1.000   |
| Expansive ($\lambda_{S3} = 1 + k \cdot g_Y$)               |      1.004   |        1.034     |       1.070   |

*Sources.* Karger et al. (2026); CBO (2026); Budget Lab calculations.

*Notes.* The Slow / Moderate / Rapid columns correspond to Karger's
AI-adoption variants, which differ in two paired targets: the
annualized GDP growth rate under AI and the post-shock capital share.
All derived growth rates are cumulative over the Karger 5-year horizon
(2025–2030) and net of the CBO baseline path — i.e., they
isolate the AI contribution. Values are Version 1.2's; Version 1.0.1's
were $g_Y$ 0.59 / 3.58 / 7.17%, $g_K$ 1.72 / 7.08 / 15.60%, and $g_L$
−0.32 / 0.78 / 0.41%.

### From shares and growth to growth rates by factor

Let $\theta_0^L$ and $\theta_1^L$ be the baseline and post-shock labor
shares of factor income, with capital shares
$\theta_t^K = 1 - \theta_t^L$. Let $H = 5$ be the Karger horizon and
$\mathrm{G_{CBO}}$ be cumulative CBO real GDP growth from 2025 to 2030
(the ratio of CBO's projected 2030 real GDP to 2025's). Then

$$
g_Y \;=\; \frac{(1 + r_{ai})^H}{\mathrm{G_{CBO}}} - 1
$$

is the additional 5-year growth in nominal factor income caused by
AI. For the three variants this deviation works out to roughly +0.4%
(S), +3.4% (M), and +7.0% (R) above the CBO baseline at year 2030.

The growth rates of capital ($g_K$) and labor ($g_L$) follow from
$g_Y$ and the pre- and post-shock factor income shares. Version 1
applied the survey's shares to the whole economy:

$$
g_K = \frac{\theta_1^K \cdot (1 + g_Y) - \theta_0^K}{\theta_0^K}, \qquad
g_L = \frac{\theta_1^L \cdot (1 + g_Y) - \theta_0^L}{\theta_0^L}.
$$

*Version 1.2: the shock happens within nonfarm business.* The survey's
labor share is the Bureau of Labor Statistics' nonfarm-business
measure, and CBO frames its own AI assumption as a change in
nonfarm-business output. We therefore apply the share change, and all
of the excess growth, inside nonfarm business, and leave the rest of
the economy (government, households and nonprofits, farms, housing) at
its baseline income and labor share. Let $n$ be nonfarm business's
share of baseline GDP (77.3% in 2030: the 2025 national-accounts share
moved along CBO's path of real nonfarm-business output relative to real
GDP) and $\theta_o$ the labor share of the rest of the economy. With
baseline GDP normalized to one,

$$
L_0 = \theta_0^L\, n + \theta_o (1 - n), \qquad
L_1 = \theta_1^L\, (n + g_Y) + \theta_o (1 - n),
$$

$$
g_L = \frac{L_1}{L_0} - 1, \qquad
g_K = \frac{1 + g_Y - L_1}{1 - L_0} - 1.
$$

The economy-wide labor share moves from $L_0$ = 54.9% to $L_1/(1+g_Y)$
(Table 1), a smaller shift than the survey's nonfarm-business figures
because a quarter of the economy does not take part. Relative to
Version 1 the capital increment is about an eighth smaller and labor
income grows more: all of the excess growth lands in a sector where
labor still receives more than half of it.

We apply $g_K$ as the growth rate on per-unit capital income and $g_L$
as the growth rate on per-unit labor income. Under a reallocation shock
$g_L < g_K$ (labor grows more slowly than capital); under no
reallocation ($\chi = F$, with $\theta_1^K := \theta_0^K$),
$g_L = g_K = g_Y$ in Version 1; under the nonfarm-business bridge the
two differ slightly from $g_Y$ (Moderate: 3.45% and 3.37% against
3.41%) because the growing sector's labor share is not the economy's.

We apply $(g_K, g_L)$ as growth rates, not as level targets. The
microsimulation's measured labor share differs from the NIPA share
Karger reports — the microsim aggregates exclude employer FICA,
undistributed C-corp profits, and imputed housing rent — but the
growth rate of each factor is comparable across data sources, so the
shock translates cleanly. We document the level gap and the implied
reasonableness checks in the validation section.

### Two share modes: reallocation vs. fixed share

We run every variant under two different factor-share settings to let
readers separate the productivity and reallocation channels:

- **Reallocate (R)** — use $\theta_1^K$ from Karger: capital grows
  faster than labor.
- **Fixed share (F)** — pin $\theta_1^K := \theta_0^K$ so the
  post-shock factor split within nonfarm business equals the baseline.
  Same $g_Y$, and labor and capital both grow at close to the
  productivity rate.

### The fiscal year and the path to 2030 (Version 1.2)

Results are reported for fiscal year 2030. Tax-Simulator's fiscal-year
receipts blend two tax years: about a quarter of FY2030 individual
income tax comes from tax year 2029 and three quarters from tax year
2030. Version 1 shocked tax year 2030 only, so its FY2030 estimate
carried about three quarters of a year's effect. Version 1.2 shocks
both years. Tax year 2029 takes its values from a path between the
survey's 2025 starting point and its 2030 forecast: the AI growth rate
applies in every year against CBO's annual path, and the
nonfarm-business labor share moves in a straight line from 55.5% in
2025 to its 2030 value (Moderate in 2029: $g_Y$ = 2.59%, labor share
54.3%). The corporate tax is computed by fiscal year and is unaffected.

The fixed-share option isolates the productivity increase from the
factor reallocation. Together, the two share modes let us decompose
"AI's effects on revenue and distribution" into "more taxable output"
and "the mix of who earns that output has shifted."

## Labor-side redistribution

The labor-side step computes a counterfactual labor income aggregate

$$
Y_1^L \;=\; Y_0^L \cdot \bigl(1 + g_L\bigr)
$$

and redistributes it across tax units. We offer three redistribution
rules — proportional (S0), compressive (S2), and expansive (S3).
None of the rules imply any extensive-margin adjustment; employment
is held constant. The omitted S1 is a planned future expansion involving 
occupation-level AI exposure. 

### Proportional (S0)

We hold constant the labor income for tax units with negative
baseline labor income and scale the labor income of all tax units
with positive baseline labor income by a single multiplier $\rho$ so
the aggregate hits $Y_1^L$:

$$
Y_{1,i}^L \;=\;
\begin{cases}
\rho \cdot Y_{0,i}^L & \text{if } Y_{0,i}^L > 0, \\
Y_{0,i}^L           & \text{otherwise.}
\end{cases}
$$

By construction, $\sum_i w_i \cdot Y_{1,i}^L = Y_1^L$. The
proportional scenario preserves the baseline distribution of
positive labor income.

### Compressive (S2) and Expansive (S3)

It is empirically uncertain whether the labor-side adjustment induced
by AI will compress (S2) or stretch (S3) the distribution of labor
income. We consider both and implement them via opposing
dispersion-shift specifications using a log-affine transformation
applied to tax units with positive labor income:

$$
\ln Y_{1,i}^L \;=\; \mu_1 + \lambda \cdot \bigl(\ln Y_{0,i}^L - \mu_0\bigr),
$$

where $\mu_0$ is the weighted log-mean of positive baseline labor
income, $\mu_1$ is solved so the positive-subset aggregate matches
$Y_1^L$ after scaling, and $\lambda$ is the ratio of post- to pre-shock
standard deviation of $\ln Y_{0,i}^L$ on the positive subset. We
tie $\lambda$ to the productivity shock $g_Y$ through

$$
\lambda_{S2} \;=\; 1 - k \cdot g_Y \quad\text{(compressive)}, \qquad
\lambda_{S3} \;=\; 1 + k \cdot g_Y \quad\text{(expansive)}.
$$

For now we assume $k = 1$ — a proportional mapping between growth and
dispersion. The code supports a scalar multiplier if a different
calibration becomes appropriate; sensitivity values of 0.5 (mute the
dispersion bite) and 2 (amplify it) are the documented ranges.

The compressive scenario captures the world in which AI's labor-side
cost falls hardest on the top end of the wage distribution
(substitution at the high end, e.g. cognitive professional work).
The expansive scenario captures the opposite — AI raises the
productivity (and pay) of high-skill labor while displacing or
stagnating mid- and bottom-wages. We do not take a view on which is
more likely.

## Capital-side allocation

This section details the allocation of the excess capital income
generated by the shock to individual tax units and — within tax
units — across streams of capital income. Given how we define the
baseline capital-income flow ($Y_0^K$ as a function of taxable income
reported on tax returns), we are growing an already-realized stream
of taxable income. For this initial version of the model, we assume
that realization rates are held constant, meaning that capital income
is not realized (and therefore taxed) at a different rate due to the
productivity shock or the capital-labor shift.

### From the macro shock to dollars flowing to households

The aggregate capital income flow added by the shock is

$$
X \;=\; g_K \cdot Y_0^K.
$$

Corporate income tax operates **upstream** of household realizations,
so the AI capital flow $X$ reaches tax units in full. We capture the 
corporate-tax effect of the shock as a macro bolt-on, anchored to CBO's 
baseline-year CIT level, rather than as a household-side wedge that 
mechanically subtracts from $X$.

A fraction $\kappa$ of $Y_0^K$ flows through C-corporations in the
household-realized frame. To scale that household-realized slice up
to the pre-realization corporate tax base — and absorb the
statutory-vs-effective gap (avoidance, NOLs, credits, profit
shifting) — we calibrate a single factor $\eta$ against CBO's 
baseline-year CIT level $R^{\mathrm{CIT}}_{\mathrm{CBO}}$, calculated by 
multiplying the baseline (2030 in this case) CIT revenue to GDP ratio (from 
CBO's 2026 Budget and Economic Outlook) by baseline GDP:

$$
\eta \;=\; \frac{\tau_C^{\mathrm{stat}} \cdot Y_0^K \cdot \kappa}{ R^{\mathrm{CIT}}_{\mathrm{CBO}}}
$$

The AI CIT delta then scales linearly with $X$:

$$
\Delta R^{\mathrm{CIT}} \;=\; \frac{\tau_C^{\mathrm{stat}} \cdot \kappa \cdot X}{\eta}
\;\equiv\; \frac{X}{Y_0^K} \cdot R^{\mathrm{CIT}}_{\mathrm{CBO}}.
$$

The compact form on the right is exact and intuitive: the AI CIT
delta equals the AI capital flow's share of baseline capital income
times the CBO baseline CIT level. With $\tau_C^{\mathrm{stat}} =
21\%$ (TCJA), $\kappa \approx 0.50$ (the narrow C-corp share of
capital income from NIPA 2024, with S-Corp profit stripped from the
numerator), and CBO's FY2030 CIT anchor of \$477.3B
(CIT-to-GDP of 1.277%; CBO Table 1-1 data supplement; v1.0.0 used the
rounded 1.3%, or \$486.1B),
$\eta$ falls out to roughly one in practice; its exact value is
reported on the `parameters` sheet of every run.

The corporate-tax delta enters aggregate revenue as a single number
layered onto the microsim revenue total; it is **not** attributed
back to individual households in the main distributional results. As a
result, every distributional
figure in our output reflects the full capital flow $X$ that reaches
households. Version 1.2 adds a secondary table that does assign the
corporate change to households; see "Corporate tax by income decile"
below.

### Across-unit allocation

We distribute $X$ across tax units in
proportion to each unit's share of total household wealth:

$$
X_i \;=\; X \cdot \frac{A_{0,i}}{\sum_m w_m A_{0,m}},
$$

where $A_{0,i}$ is the sum of the unit's SCF-imputed wealth columns
(cash, equities, bonds, retirement balances, life insurance,
annuities, trusts, real-estate funds, primary and other home values
gross of mortgage debt, pass-through equity, and miscellaneous
non-financial assets).
Allocating to total wealth assumes the AI shock raises returns
proportionally across asset classes.

*Version 1.2.* The base leaves out the primary residence, cash, and
miscellaneous non-financial assets (vehicles and similar), which do
not earn a business return. It falls from \$242 trillion to \$164
trillion in 2030, and a unit's share of $X$ follows its financial,
business, and investment-property wealth. Revenue barely moves (less
than \$1 billion in every scenario); what changes is who receives the
flow. A rule that further concentrates the flow at the top of the
wealth distribution is available as a sensitivity (see the parameter
register).

### Within-unit allocation across income types

The asset base contains both income-bearing and non-income-bearing
classes. Of the income-bearing classes, four matter for tax
purposes: equities (taxable), bonds, pass-through equity, and
retirement balances. Let $A_{0,i}^{\mathrm{Inc}}$ be their sum for a
given tax unit. We allocate each unit's $X_i$ across the four
classes proportional to its baseline holdings within
$A_{0,i}^{\mathrm{Inc}}$.

In Version 1, units with zero income-bearing holdings routed their
entire $X_i$ to retirement (roughly 33% of tax units in 2030 and 6.7%
of $X$, mostly units whose only wealth was housing). In Version 1.2
those units receive none of $X$: their share is spread over the units
that do have income-bearing holdings, in proportion to those units'
allocations, which preserves $\sum_i w_i X_i = X_{\mathrm{to\_units}}$.
With the narrower asset base this concerns about 16 million units and
1.4% of $X$.

Each class then flows through to specific taxable-income types:

- **Taxable public-equity flow** splits between qualified dividends
  and gross long-term capital gains using a fixed share table (30%
  dividend / 70% gross LTCG).
- **Fixed-income flow** split between taxable and tax-exempt
  interest at each unit's baseline ratio in Version 1. In Version 1.2
  interest stays on its baseline path, since most interest comes from
  fixed-rate claims that do not share in business profits: the bond
  slice of each unit's $X_i$ goes to its equities, pass-through
  equity, and retirement balances instead, and $X$ keeps its size.
- **Pass-through equity flow** becomes pass-through ordinary income,
  further allocated across S-Corp and partnership active/passive
  sub-buckets using baseline positive capital holdings as weights.
- **Retirement flow** runs through the R1 income-flow cascade
  described in the next section.

## Retirement flow treatment

The AI retirement increment follows the R1 income-flow cascade: the
aggregate retirement slice from the within-unit allocation is pooled
across tax units, redistributed to units with positive baseline
taxable retirement income (weighted by SCF retirement wealth), then
split between taxable pension and taxable IRA distributions using
fixed shares from 2022 IRS statistics (67.6% / 32.4%). Conditioning
the receiving set on taxable distributions and weighting by retirement
wealth forces the AI retirement flow to concentrate in older tax
units actually drawing from their accounts. Full derivation in
[`ai_fiscal_methodology_appendix.md`](ai_fiscal_methodology_appendix.md)
§B; calibration constants live in
`config/retirement_calibration.yaml`; implementation in
`code/04_allocate_capital.R::apply_retirement_cascade_R1`.

## Realization timing

The release pipeline realizes new long-term capital-gains flows
in-year under V1 (mechanical): the gross AI LTCG flow enters `kg_lt`
at accrual rather than being discounted by a hold-then-realize rate.
The argument parallels the constant-realization choice for retirement
— $Y_0^K$ is sized off the on-1040 *realized* base, so re-applying a
realization discount would double-count. Full derivation in
[`ai_fiscal_methodology_appendix.md`](ai_fiscal_methodology_appendix.md)
§C; implementation in `code/05_realization.R::apply_realization`.
Alternative realization treatments are flagged in the
"Parameterizing the realization rate" subsection of Future work.

## Building the counterfactual and running the tax calculator

For every cell in the scenario grid — a tuple of (variant, share
mode, labor scenario, realization) — we construct a tax-unit file
with the same schema as the baseline and write it to a sibling
scenario folder under the pinned Tax-Data vintage. The construction
steps:

1. **Labor scaling.** Each unit's labor scaling factor
   $\rho_i = Y_{1,i}^L / Y_{0,i}^L$ is applied to
   every uniformly-labor PUF column: wages, overtime, tips,
   sole-prop, farm, partnership self-employment, plus the
   per-spouse splits.

2. **Pass-through reconstruction.** Each of the four pass-through
   sub-buckets (S-Corp active and passive, partnership active and
   passive) gets its labor side scaled by $\rho_i$ and its capital
   side augmented by the relevant share of the AI pass-through
   flow. The new net is decomposed back into positive and loss
   columns so the calculator sees a normal pass-through structure.

3. **Pure-capital flow add-ons.** Per-unit AI flows are added to
   the relevant PUF columns: qualified dividends, taxable and
   exempt interest, long-term capital gains, and the retirement
   procedure outputs from the previous section (gross pension
   distributions, taxable pension distributions, and taxable IRA
   distributions). For new long-term gains we populate cost basis
   and holding period using gain-weighted blends of the unit's
   baseline values, which the calculator needs to compute the
   inflation-adjusted basis.

4. **Schema restoration.** Every analytic column we constructed
   along the way ($Y_{0,i}^L, Y_{0,i}^K, \rho_i$, the $X_*$
   flows, capital-share blends) is dropped, so the output reads
   as a vanilla baseline file with shifted income totals.

Tax-Simulator then reads the counterfactual file as a sibling
Tax-Data ID and runs the full IIT + payroll calculation on it. The
shock parameters never enter the tax calculator — they reach it
only through the income totals on the counterfactual file.

### Decomposing the revenue change into labor and capital contributions

Two separate channels move revenue in a typical scenario: shifting
labor income and adding capital income. The interaction between
them is non-linear (because the tax schedule itself is non-linear:
brackets, phase-outs, AMT), so a clean "labor versus capital"
attribution requires care.

Each cell produces three Tax-Simulator runs:

- **Both** — labor and capital shocks both applied (the standard
  scenario).
- **Labor-only** — labor side shocked; capital flows held at
  baseline.
- **Capital-only** — capital side shocked; labor flows held at
  baseline.

We then decompose the total revenue change as

$$
\Delta T_{\mathrm{both}} \;=\; \Delta T_{\mathrm{labor}} + \Delta T_{\mathrm{capital}} + \mathrm{interaction},
$$

where

$$
\mathrm{interaction} \;=\; T_{\mathrm{both}} - T_{\mathrm{LO}} - T_{\mathrm{CO}} + T_{\mathrm{baseline}}.
$$

The interaction term captures non-linear bracket effects (the
combined shock can push a unit across an AMT or NIIT threshold that
neither side would have triggered alone). Payroll tax counts
mechanically as labor: the capital-only run leaves wages at
baseline, so its payroll delta is zero.

## Aggregation and the revenue-to-GDP anchor

The final step reads Tax-Simulator output and produces the
publishable aggregates: revenue deltas per instrument, pre-tax and
after-tax income deltas, Gini deltas on pre-tax and after-tax
income, decile shares, and top-1, top-0.1, top-0.01 shares. We also
layer the macro CIT delta onto the microsim revenue total to
produce the bottom-line revenue change.

Because the microsim does not include a baseline corporate income
tax level — Tax-Simulator handles only the individual-and-payroll
base — the model's internal revenue / GDP ratio understates the
published level by roughly 1.3 percentage points at 2030. For the
publishable revenue-to-GDP comparison we therefore anchor the
baseline to CBO's FY2030 ratio (17.638%; CBO publication 62105,
Table 1-1 data supplement; v1.0.0 used the rounded 17.7%) and add the model's $\Delta R$ on top, where $\Delta R$ is
the model's total bottom-line revenue change — the Tax-Simulator
change in income and payroll tax (net of refundable credits) plus
the corporate-tax response (the macro CIT wedge on the AI capital
flow, `delta_R_CIT` in code) computed outside the microsim. The
microsim's baseline corporate tax is zero by construction, so this
second piece carries the entire corporate response:

$$
R^{\mathrm{cbo}}_{\mathrm{scen}} \;=\; \bigl(\frac{R}{Y}\bigr)^{\mathrm{CBO}}_{\mathrm{base}} \cdot Y_{\mathrm{base}} + \Delta R.
$$

The publishable change in the revenue-to-GDP ratio is then

$$
\Delta\!\left(\frac{R}{Y}\right)^{\mathrm{cbo}} \;=\; \frac{R^{\mathrm{cbo}}_{\mathrm{scen}}}{Y_{\mathrm{base}} (1 + g_Y)} - \bigl(\frac{R}{Y}\bigr)^{\mathrm{CBO}}_{\mathrm{base}} \;=\; \frac{\Delta R}{Y_{\mathrm{base}} (1 + g_Y)} - \bigl(\frac{R}{Y}\bigr)^{\mathrm{CBO}}_{\mathrm{base}} \cdot \frac{g_Y}{1 + g_Y}.
$$

The second term is the **dilution drag**: even with no revenue
change, GDP growth alone would push revenue / GDP down by
$(R/Y)^{\mathrm{CBO}}_{\mathrm{base}} \cdot g_Y / (1 + g_Y)$.
Anchoring to CBO applies that drag to a realistic revenue base, so
the published response number is meaningful relative to the
forecast level. The AI growth bump $g_Y$ — the excess GDP over
CBO's baseline, specific to each Karger variant — enters only
through the scenario denominator $Y_{\mathrm{base}}(1 + g_Y)$, so the
change in GDP from the AI shock passes directly into the published
ratio; with $g_Y = 0$ the dilution drag vanishes. The maintained
assumption is that revenue streams
the model omits (notably the baseline CIT level and any pieces of
"other" revenue not captured by Tax-Simulator) are unchanged in
the scenario except through channels already in $\Delta R$.

### Corporate tax by income decile (Version 1.2)

The main distributional results are on a cash basis: they count the
individual income and payroll taxes each tax unit pays and leave the
corporate tax change out. A secondary table
(`corporate_incidence_<year>.csv`) assigns the corporate change to
households with the convention Tax-Simulator uses for corporate tax
changes. Labor's part of the burden phases in linearly from zero in
the first year of the change to 20% after ten years and is spread in
proportion to labor income (wages plus 80% of sole-proprietor,
partnership, S-corporation, and farm income); the rest falls on
capital income (the other 20% of that business income plus interest,
dividends, and capital gains). Both measures are taken from the
baseline file and floored at zero for each unit, and units are grouped
by decile of baseline pre-tax income. The change begins in 2026 on the
path described above, so labor's part in 2030 is 8%.

### National-income reconciliation (Version 1.2)

Each run also writes a table (`national_income_reconciliation_<year>.csv`)
that places the shock in the national accounts: GDP in the policy year
split into labor income, capital income, and the rest of GDP
(depreciation, production taxes less subsidies, business transfers,
and the statistical discrepancy), at baseline and under the shock,
next to tax units' labor and capital income. Under Moderate with
reallocated shares in 2030, GDP rises by \$1,288 billion: labor \$265
billion, corporate profits \$653 billion, proprietors' capital income
\$62 billion, and the rest of GDP \$299 billion. Tax units carry \$194
billion of the labor increment and \$273 billion of capital income
($X$), about 38% of the profit-type increment. The gap is the income
that does not appear on individual returns in the year it is earned,
chiefly retained corporate profits; the corporate tax on it enters
through the macro wedge above.

### Connecting to the macro model

The revenue-to-GDP delta is the natural handoff into the **Budget
Lab Small Macro Model (BLSMM)**, which carries baseline projections
for federal debt. For each scenario in
`revenue_to_gdp_<year>.csv` the optional step
`code/15_blsmm_debt_gdp.R`:

1. Applies the CBO-anchored revenue/GDP delta as a linear ramp on
   BLSMM's federal-revenue path ($\mathtt{rgfr\_star}$) from
   2025 through the baseline year (zero in 2025, 0.2 of the target
   in 2026, reaching full level in the baseline year), held at full
   level thereafter.
2. Solves for a constant per-year productivity bump (added to
   BLSMM's potential-output path $\mathtt{glqstar}$) such that the
   annualized 2025–baseline-year real GDP growth in BLSMM matches
   the Karger variant's $r_{ai}$ target.
3. Reads off BLSMM's 2030 federal debt and debt/GDP and writes the
   results to `blsmm_debt_to_gdp_<year>.csv` plus a sheet on both
   xlsx bundles and per-share-mode bar plots.

BLSMM's CBO-style fiscal feedback (the model's $\psi_1$, $\psi_2$
elasticities) mechanically lowers outlays as potential output
rises. Under an AI shock policymakers may instead raise outlays
for displaced-worker support; the BLSMM number therefore reads
as a baseline-feedback estimate of debt/GDP rather than an
all-things-considered projection. The step requires a local clone
of the BLSMM repo, located via the `BLSMM_DIR` env var or a sibling
`../Budget-Lab-Small-Macro-Model` directory; if neither is found,
the rest of the pipeline finishes normally without the BLSMM outputs.

## The scenario grid

The canonical run covers

$$
\{S,\, M,\, R\} \times \{R,\, F\} \times \{S0,\, S2,\, S3\} \;=\; 18 \text{ cells}.
$$

The 18-cell grid yields a layered comparison: across columns
(variants), across the factor-share axis (R versus F), and across
labor-side specifications. We use the comparison to bound any
single headline estimate.

## Validation

The model is built on several layers of upstream calibration; we
check each before relying on a result. The internal identities hold
by construction and are asserted in the test suite:

- The post-shock labor aggregate $Y_1^L$ equals $Y_0^L (1 + g_L)$
  exactly for every implemented labor scenario.
- The per-unit capital flow $\sum_i w_i X_i$ equals
  $X_{\mathrm{to\_units}}$ exactly.
- The within-unit class allocations sum to each unit's $X_i$; units
  with no income-bearing assets receive none of $X$ (Version 1.2).
- The decomposition identity
  $\Delta T_{\mathrm{both}} = \Delta T_{\mathrm{labor}} + \Delta T_{\mathrm{capital}} + \mathrm{interaction}$
  holds at the dollar.
- The publishable revenue total equals the microsim revenue total
  plus the macro CIT delta.

The upstream-data benchmarks compare the baseline (no-AI)
aggregates to external published series:

- Microsim revenue totals are reconciled to CBO / Treasury IIT and
  CIT projections for the baseline year.
- $\sum_i w_i Y_{0,i}^L$ and $\sum_i w_i Y_{0,i}^K$
  reconcile to NIPA and SOI line items within the microsim's
  calibration tolerance.
- Per-asset aggregates match Distributional Financial Accounts
  totals post-match.
- Top-1% and top-10% shares of asset and capital-income holdings
  match published SCF and SOI tabulations.

A planned gap to flag: the microsim-implied capital share of factor
income is well below the NIPA share, because the microsim
aggregates exclude employer FICA, undistributed C-corp profits, and
imputed housing rent. This is why we apply the shock as a growth
rate on the microsim baseline rather than as a level target — a
level target on a non-NIPA base would over-correct.

**Per-scenario sanity checks.** Aggregate $Y_1 = Y_1^L + Y_1^K$ equals
$Y_0 (1 + g_Y)$ on the microsim baseline (a per-cell identity),
and the revenue change is bounded above in absolute terms by the
mechanical swap $|Y_0^L - Y_1^L| \cdot |\bar\tau^L - \bar\tau^K|$,
where $\bar\tau$ are average effective rates by factor.

## What changed in Version 1.2

Table 2 moves from the published Version 1.0.1 estimate to Version 1.2
one change at a time, for the Moderate scenario under the proportional
labor rule. Each row is a full model run that differs from the row
above by the change named. The first four changes correct Version 1;
the last is a change in design.

### Table 2. FY2030 change in federal revenue, Moderate (\$ billions)

| Step | Labor share falls | Change | Shares fixed | Change |
|---|---:|---:|---:|---:|
| Version 1.0.1 | 113.3 | | 179.4 | |
| CBO's calendar-year growth path | 104.8 | −8.5 | 170.8 | −8.6 |
| Tax year 2029 shocked, so FY2030 is a full year | 116.5 | +11.7 | 204.6 | +33.8 |
| No flow to units without income-bearing assets | 115.5 | −0.9 | 204.1 | −0.4 |
| Home, cash, and vehicles out of the allocation base; interest on its baseline path | 114.7 | −0.8 | 203.7 | −0.4 |
| Shock within nonfarm business (Version 1.2) | 133.8 | +19.2 | 204.9 | +1.2 |

*Notes.* Change in federal revenue including the corporate tax. The
full table, every scenario and every tax, is `bridge_fy2030.csv` in
the release run. With the labor share falling, the nonfarm-business
bridge raises revenue although the capital increment is smaller: it
moves income from capital to labor, which carries payroll tax (Moderate:
individual income tax \$85.2 billion, payroll tax \$18.2 billion,
corporate tax \$28.9 billion).

The release also reports, in `parameter_register_fy2030.csv`, how far
FY2030 revenue moves under each alternative the model carries: the two
share modes and three labor rules, a capital allocation concentrated at
the top of the wealth distribution, a lower realization rate for AI
capital gains, retirement-account income taxed as it is withdrawn, and
corporate income booked abroad or paid out as deductible interest.

## Limitations

We flag five limitations explicitly so the headline numbers can be
read in context.

- **Behavioral response.** The primary specification is mechanical.
  Labor-supply and realization responses to the change in net-of-tax
  returns are not modeled.

- **Corporate microsim.** We capture corporate income tax through a
  single macro bolt-on rather than re-deriving corporate liability
  from per-firm data. The corporate change grows at the rate of
  tax-unit capital income, which the national-income reconciliation
  shows is well below the growth of corporate profits in the national
  accounts under the same shock. Corporate tax operates upstream of
  household realizations, so the full $X$ reaches households, and the
  macro CIT delta is layered onto aggregate revenue separately; it
  enters the distributional results only in the secondary
  corporate-incidence table.

- **The path to 2030.** FY2030 uses tax year 2029 values from a
  straight-line path between 2025 and 2030 that the survey does not
  give. About a quarter of FY2030 individual income tax depends on it.

- **General equilibrium.** Prices and wages outside the shock, and
  the asset stock $A_{0,i}$ itself, are held at baseline. We
  distribute the *flow* $X$; we do not revalue the stock. A full
  GE pass would allow asset prices to re-equilibrate as AI capital
  returns rise, which would push the distributional results further
  toward the top — current results should be read as a lower bound
  on that effect.

- **2015 PUF base.** The aging procedure assumes the current
  structure of the economy. A multi-percentage-point labor-share
  shift is a material deviation, and the validation checks above
  bound (but do not eliminate) the resulting uncertainty.

## Future work

The release described above is the first publishable cut. We flag
five directions where the model can be extended.

### Labor-side AI exposure

A natural fourth labor-incidence rule scales each unit's labor
income by an occupation's exposure to AI: $Y_{1,i}^L = (1 +
\beta \cdot e_i) \cdot Y_{0,i}^L$, where $e_i$ is an
occupation-level AI-exposure index, and $\beta$ is solved so the aggregate 
matches $Y_1^L$. The mechanic is straightforward; the missing piece is an
occupation-level exposure imputation onto the tax-unit file. Once
that imputation exists, the AI-exposure scenario slots into the
labor-scenario axis alongside the existing proportional /
compressive / expansive rules.

### Parameterizing the realization rate

The current release treats AI capital gains as recognized
immediately at accrual, because $Y_0^K$ is built from the on-1040
realized base and re-applying a realization discount would
double-count. A natural extension is to begin with a definition of
$X$ that includes unrealized capital gains and apply an explicit
realization rate $r$ — the share of the annual gain stock realized
each year — as a separate parameter:

$$
X^{\mathrm{LTCG}}_{\mathrm{realized}} \;=\; r \cdot X^{\mathrm{LTCG}}_{\mathrm{gross}}.
$$

This requires (a) that $X$ capture unrealized as well as realized
gains (see the wealth-frame extension below) and (b) an estimate of
$r$ from the literature. Counter-anchors include CRS R41364 (which
reports a 20-year realization rate near 0.6). Further work would 
condition $r$ on individual or economy-level characteristics: the 
marginal tax rates a unit faces, the composition of its wealth and income, 
and the relative size of its capital versus labor base.


### Lifetime present value

The single-year flow treatment misses a longer-term dimension of
capital-gains taxation: gains can compound unrealized, get realized
at some hazard rate, or escape tax entirely via step-up at death. A
present-value formulation — unrealized pool compounding at $\rho$,
realized at hazard rate $r$, discounted at $\delta$, with a
step-up haircut $\varphi$ on the residual at horizon $T$ — captures
this. Tax-Simulator is an annual-flow object and cannot natively
consume a lifetime-PV input, so this extension requires either an
out-of-model aggregation step or a redesign of the Tax-Simulator
handoff.

### Wealth-frame redefinition of X

The two realization extensions above only have a clean economic
interpretation if $X$ is sized at the wealth level, before
realization decisions, rather than off the on-1040 realized base.
Migrating to a wealth-frame definition would require:

- Replacing the $Y_0^K$ baseline with a wealth aggregate (e.g. SCF
  net worth or DFA household wealth), and re-deriving $X = g_K
  \cdot W_0$.
- Calibrating the realization rate $r$ as discussed above.
- For retirement income specifically, modeling not just $r$ but the
  share of realizations that are taxable. Most retirement wealth
  sits in tax-deferred vehicles (401(k), IRA, traditional
  pensions); the marginal AI dollar flowing into those accounts
  would not be taxed in-year. We propose disciplining the relevant
  rates with five national constants from published tabulations:
  the realization rate $r_R$; pension and IRA shares of gross
  retirement distributions ($s_P$, $s_I$); and taxable shares of
  each ($\tau_P$, $\tau_I$). IRS SOI Publication 1304, the SOI IRA
  Bulletin, and the Federal Reserve's Distributional Financial
  Accounts supply the constants. With these, the gross and taxable
  distributions can be derived as $s_P \cdot r_R \cdot W_0$ and
  $\tau_P \cdot s_P \cdot r_R \cdot W_0$, respectively (IRA
  components defined symmetrically).

### Behavioral response

The current specification is mechanical. Two behavioral channels
are worth modeling: labor-supply responses to the change in
net-of-tax returns (Elasticity of Taxable Income $\sim 0.25$ per
Saez-Slemrod-Giertz), and realization-rate responses to capital
gains tax exposure.

### General equilibrium

The current model holds prices, wages, and the asset stock $A_{0,i}$
at baseline and distributes the flow $X$ without revaluing the
stock. A full GE pass would let asset prices re-equilibrate as AI
capital returns rise, pushing the distributional results further
toward the top.

## References

- Chodorow-Reich, G., Zidar, O., and Zwick, E. (2024). "Tax Policy and
  Investment in a Global Economy." Working paper, Harvard University.
  <https://chodorowreich.scholars.harvard.edu/publication/tax-policy-and-investment-global-economy>.
- Congressional Budget Office (2026). *The Budget and Economic Outlook:
  2026 to 2036.* Publication 62105. Washington, DC.
  <https://www.cbo.gov/publication/62105>.
- Eloundou, T., Manning, S., Mishkin, P., and Rock, D. (2023). "GPTs
  are GPTs: An Early Look at the Labor Market Impact Potential of Large
  Language Models." arXiv:2303.10130. <https://arxiv.org/abs/2303.10130>.
- Federal Reserve Board. *Distributional Financial Accounts.* Board of
  Governors of the Federal Reserve System.
  <https://www.federalreserve.gov/releases/efa/efa-distributional-financial-accounts.htm>.
- Felten, E., Raj, M., and Seamans, R. (2023). "How Will Language
  Modelers like ChatGPT Affect Occupations and Industries?" SSRN
  working paper 4375268.
  <https://papers.ssrn.com/sol3/papers.cfm?abstract_id=4375268>.
- Karger, E., Kuusela, O., Abaluck, J., Bryan, K. A., Halperin, B.,
  Jones, T. R., Murphy, C., Trammell, P., Reynolds, M., Mayland, D.,
  Viswanathan, R., Mittal, A., Ceppas de Castro, R., Rosenberg, J., and
  Tetlock, P. (2026). *Forecasting the Economic Effects of AI.* NBER
  Working Paper 35046. <https://doi.org/10.3386/w35046>.
- Piketty, T., Saez, E., and Zucman, G. (2018). "Distributional
  National Accounts: Methods and Estimates for the United States."
  *Quarterly Journal of Economics* 133(2): 553–609.
  <https://doi.org/10.1093/qje/qjx043>.
- Saez, E., Slemrod, J., and Giertz, S. H. (2012). "The Elasticity of
  Taxable Income with Respect to Marginal Tax Rates: A Critical
  Review." *Journal of Economic Literature* 50(1): 3–50.
  <https://doi.org/10.1257/jel.50.1.3>.
- Saez, E., and Zucman, G. (2020). "The Rise of Income and Wealth
  Inequality in America: Evidence from Distributional Macroeconomic
  Accounts." *Journal of Economic Perspectives* 34(4): 3–26.
  <https://doi.org/10.1257/jep.34.4.3>.
- Smith, M., Yagan, D., Zidar, O., and Zwick, E. (2019). "Capitalists
  in the Twenty-First Century." *Quarterly Journal of Economics*
  134(4): 1675–1745. <https://doi.org/10.1093/qje/qjz020>.
- The Budget Lab at Yale. *Estimating the Distributional Impact of
  Policy Reforms.*
  <https://budgetlab.yale.edu/research/estimating-distributional-impact-policy-reforms>.
- The Budget Lab at Yale. *Tax Microsimulation at The Budget Lab.*
  <https://budgetlab.yale.edu/research/tax-microsimulation-budget-lab>.
