# Econvitals Fiscal Explorer: takeaways for Version 2.0

Review of 2026-12-07/08. Source: `econvitals/replication` at commit `a8e10ea`
(`measures/fiscal-explorer`, plus the two Furman posts built on the same engine:
`posts/2026-12-06-can-ai-fix-government-budgets` and
`posts/2026-12-07-growth-helps-the-budget-twice`). Our side: Version 1.2 as
published in `results/v1.2.0` (identical to run `v1_2_reference-202610291912`)
and the Version 2.0 design docs. Three read-only Codex reviews; the headline
numbers below were checked against the source files.

## What the Explorer is

A debt-accounting tool on CBO's February 2026 baseline, extended to 2056. Its
budget responses to productivity, unemployment and the labor share are imported
tables (CBO's rules of thumb, and Econvitals' mapping onto CBO's Budgetary
Feedback Model), not rebuilt in the replication. What the code does itself: a
one-year delay, discretionary-spending rules, lagged benefit responses to
compensation, an interest rate 2 bp higher per point of debt/GDP repricing
one-sixth a year, a fiscal gap and a "growth needed" solve. The bad case
(labor share 60.8 to 50 by 2056, unemployment to 15 percent by 2036) holds GDP
fixed: a stress test, not an equilibrium.

## Takeaways

1. **Revenue per dollar shifted is close to ours.** Same CBO vintage; FY2030
   GDP ($37,390.7B) and revenue ($6,595.0B) match. Moving 1 percent of GDP from
   wages to profits costs the Explorer $60.2B in FY2030, about 16 cents per
   dollar. Our Moderate scenario loses $71.0B from a 1.5-point fall in the
   nonfarm-business labor share: 15 cents per dollar on the national-income
   base, 21 cents on the tax-return base. Definitions differ (their share is
   compensation over national income and they move wages only), so this is a
   rough benchmark, not a validation.
2. **The outlay side is the real challenge to our framing.** With Social
   Security, Medicare and Medicaid following compensation with lags, lower
   outlays offset about 90 percent of the 2056 revenue loss from a falling
   labor share (12-07 post, online appendix). That does not touch a
   receipts-only result. It does undercut any net-budget or debt/GDP claim,
   including the BLSMM debt result, unless we state how benefits respond. Ties
   to the open item in `v1_2_plan.md` on where revenue/GDP and debt/GDP come
   from.
3. **What only we can say.** Their labor-share response is one aggregate
   coefficient: no ownership, legal form, retirement accounts, realization
   timing or household brackets, and no AI-driven realization channel. Version
   2.0's claim is how much receipts differ for the same GDP and factor-income
   path. Debt accounting is not where our contribution lies.
4. **Changes to consider for Version 2.0.**
   - Keep the ten-year microsimulation as the core; label any 2056 run as a
     separate illustration.
   - Add an explicit outlay and benefit-indexing ledger before publishing any
     debt/GDP result; report receipts and net-budget effects separately.
   - Keep growth, factor shares and household labor distribution as separate
     assumptions under D14 rather than good/base/bad bundles.
   - Optional fiscal-gap and growth-needed metrics under D13, with target year,
     starting debt ratio and instrument stated.
   - Document the bridges between TFP, GDP, wages and compensation.
   - Benchmark test: a fixed-GDP wage-to-profit shift should land near -$60B in
     FY2030; investigate gaps above 20 percent rather than forcing agreement.
5. **Housekeeping.** D13's body, the architecture doc and the flow-network doc
   still describe the 2030-only scope; bring them in line with the ten-year
   decision.

## Unreconciled inside Econvitals

- Growth needed: 0.68 / 1.26 / 1.51 points (Explorer README) against
  0.8 / 1.6 / 1.8 (both posts). Both in GDP-growth points; likely a different
  TFP-to-GDP conversion, not confirmed.
- Bad-case debt in 2056: 199 percent (Explorer README) against 203 percent
  (12-07 appendix).

Do not cite either as settled.
