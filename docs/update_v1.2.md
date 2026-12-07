# Update: "How potential AI futures would play out in the current tax system" (model Version 1.2)

*Draft, 2026-12-07. Not yet published; the release date and tag are to be
filled in.* Numbers are from the run `v1_2_reference-202612070835` (fiscal
year 2030) and the runs listed in `code/19_release_tables.R`.

## Summary

Version 1.2 updates the fiscal year 2030 estimates in our July 2026
report, ["How potential AI futures would play out in the current tax system"](https://budgetlab.yale.edu/research/how-potential-ai-futures-would-play-out-current-tax-system).
It makes four corrections to the earlier model and one change in design.
The report's conclusions hold: faster AI adoption raises federal revenue,
and how labor income is distributed drives the distributional results.
The estimated revenue gain is larger under the Moderate and Rapid
scenarios and close to zero under Slow.

| FY2030 change in federal revenue ($ billions) | Slow | Moderate | Rapid |
|---|---:|---:|---:|
| Labor share falls, Version 1.0.1 | 8.0 | 113.3 | 200.8 |
| Labor share falls, Version 1.2 | 1.1 | 133.8 | 249.6 |
| Shares fixed, Version 1.0.1 | 29.5 | 179.4 | 360.1 |
| Shares fixed, Version 1.2 | 24.0 | 204.9 | 422.6 |

*Proportional labor rule; including the corporate tax.*

## Corrections

1. **Growth is measured against CBO's calendar-year path.** The survey
   in Karger et al. (2026) forecasts average annual GDP growth. We
   compared it with the rounded growth rates in CBO's report table; we
   now use CBO's projected real GDP by calendar year. CBO's 2026 growth
   is higher on that basis (2.36 percent), so the growth attributed to
   AI by 2030 is smaller: 3.4 percent under Moderate, not 3.6 percent.
2. **Fiscal year 2030 now carries a full year's effect.** Federal
   receipts in a fiscal year come from two tax years. We had changed
   incomes in tax year 2030 only, which left about a quarter of FY2030
   individual income tax at its baseline. Tax year 2029 now changes too,
   on a path between 2025 and the survey's 2030 forecast.
3. **Households with no financial assets receive no AI capital
   income.** They had been assigned a share of it as retirement income.
4. **Homes, cash, and vehicles earn none of the AI capital income, and
   interest income does not rise with it.** The capital income is
   shared out by financial, business, and investment-property wealth.

## Change in design

5. **The shift from labor to capital happens within nonfarm business.**
   The survey's labor share is the nonfarm-business measure. We had
   applied its change to the whole economy; we now apply it, and the
   added growth, to nonfarm business, which is about three quarters of
   GDP, and leave government, nonprofits, housing, and farms unchanged.
   The economy-wide labor share falls by less, so less income moves to
   capital and more of the added growth is paid to workers.

## Effect of each step

FY2030 change in federal revenue, Moderate scenario, proportional labor
rule, $ billions. Each row is a model run that differs from the row
above by one change.

| Step | Labor share falls | Change | Shares fixed | Change |
|---|---:|---:|---:|---:|
| Version 1.0.1 | 113.3 | | 179.4 | |
| 1. CBO's calendar-year growth path | 104.8 | −8.5 | 170.8 | −8.6 |
| 2. Full fiscal year | 116.5 | +11.7 | 204.6 | +33.8 |
| 3. No flow to households without financial assets | 115.5 | −0.9 | 204.1 | −0.4 |
| 4. Allocation base and interest | 114.7 | −0.8 | 203.7 | −0.4 |
| 5. Shock within nonfarm business | 133.8 | +19.2 | 204.9 | +1.2 |

Step 5 raises revenue when the labor share falls even though less income
goes to capital, because labor income carries payroll tax as well as
income tax. Under Moderate in Version 1.2 the $133.8 billion is $85.2
billion of individual income tax, $18.2 billion of payroll tax, $28.9
billion of corporate tax, and $1.6 billion less paid out in refundable
credits.

## What else is new

- A table that assigns the corporate tax change to households by income
  decile, beside the cash-basis distribution results.
- A reconciliation of the shock with the national accounts.
- A register of how far FY2030 revenue moves under each alternative
  assumption the model carries.

## What is not in this update

Estimates for the ten-year budget window and a re-anchoring of the
scenarios to 2026 data are planned for Version 1.3
(`docs/v1_3_plan.md`).

## Reproducing

`Rscript code/00_ai_fiscal_sim.R --multicore scenario --setting v1_2_reference`
with Tax-Data vintage `2026050315` and Tax-Simulator at `256f03ea9` plus
the three local patches (`docs/tax_simulator_patches.md`), then
`Rscript code/19_release_tables.R <run dir>`. The published Version 1.0.1
numbers are reproduced by `--setting legacy_v1_0_1`.
