# Changelog

All notable changes to AI-Fiscal are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/);
the project follows [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.2.0] — unreleased

Update to the fiscal year 2030 estimates; published as an update to the
original article. See [`docs/update_v1.2.md`](docs/update_v1.2.md) and
[`docs/ai_fiscal_methodology.md`](docs/ai_fiscal_methodology.md). The
v1.0.1 results remain reproducible with `--setting legacy_v1_0_1` (the
default).

### Fixed

- **Baseline growth path.** The survey's growth is measured against
  CBO's calendar-year real GDP path, not the rounded report-table rates
  (`cbo_baseline.growth_path: annual`).
- **Fiscal year 2030 is a full year.** Tax year 2029 is shocked as well
  as 2030; v1.0.1 scored tax year 2029 at baseline, so its FY2030
  carried about three quarters of a year's effect (`window: annual`).
- **Units with no income-bearing assets** receive none of the capital
  flow; their share is no longer paid out as retirement income
  (`capital_flow.residual: spread`).
- **Allocation base.** The primary residence, cash, and other
  non-financial assets are out of the base, and interest stays on its
  baseline path (`capital_flow.allocation_base`, `capital_flow.interest`).

### Changed

- **The shock happens within nonfarm business**, the sector the
  survey's labor share describes; the rest of the economy stays at
  baseline (`shock.sector: nonfarm_business`). 2030 growth bumps,
  Moderate: `g_K` 7.08% → 6.06%, `g_L` 0.78% → 1.24%.
- FY2030 revenue change (labor share falls, proportional): Moderate
  $113.3B → $133.8B; Rapid $200.8B → $249.6B; Slow $8.0B → $1.1B.
  Shares fixed: Moderate $179.4B → $204.9B.
- Parameter settings: `--setting <name>` selects an overlay in
  `config/settings/`; `v1_2_reference` is the Version 1.2 setting.
- Each run writes its own directory, `results/runs/<setting>-<stamp>/`,
  with a manifest, inputs, tables, and website chart data;
  counterfactual tax-unit files and the Tax-Simulator tree go to scratch
  and are deleted after a successful run.

### Added

- Corporate tax by income decile (`corporate_incidence_<year>.csv`), a
  secondary table beside the cash-basis distribution results.
- National-income reconciliation (`national_income_reconciliation_<year>.csv`).
- Bridge from v1.0.1 to Version 1.2 and a parameter register for
  FY2030 (`code/19_release_tables.R`).
- Parameters, at their v1.0.1 values in the reference: dividend payout
  share, realization rate of AI capital gains, a capital allocator
  concentrated at the top, and corporate income booked abroad or paid
  out as interest.
- Annual shock paths and a ten-year window (tax years 2025-2036). The
  code is in this release; its results are not published until
  Version 1.3 ([`docs/v1_3_plan.md`](docs/v1_3_plan.md)).
- Website figure data from the run (`code/16_chart_data.R`,
  `config/charts.yaml`, `tools/charts.mjs`).

## [1.0.1] — 2026-10-09

Erratum release. Corrects two input errors; see
[`docs/erratum_v1.0.1.md`](docs/erratum_v1.0.1.md) and the
with/without-correction result set in
[`results/erratum_v1.0.1/`](results/erratum_v1.0.1/).

### Fixed

- **Karger labor shares.** 2030 labor shares now come from the
  Economists column of Karger et al. (2026) Table 39 (55.0 / 54.0 /
  52.0%), matching the GDP growth rates already taken from that
  column of Table 19. v1.0.0 used the pooled Total column (55.0 / 53.8
  / 51.3%). `theta1_k`: Moderate 0.462 → 0.460, Rapid 0.487 → 0.480.
- **CBO baseline ratios.** `cit_to_gdp_baseline_year` 0.013 →
  0.0127663 and `rev_to_gdp_baseline_year` 0.177 → 0.176381, from
  CBO's Table 1-1 data supplement rather than the rounded report
  table. The rounded CIT ratio overstated the macro CIT delta by 1.8%.
- **Labels.** "CBO no-AI baseline" → "CBO baseline" (CBO's baseline
  embeds +0.1 pp/yr of AI-driven TFP growth).

### Changed

- FY2030 revenue change (reallocate, proportional): Moderate $105.2B →
  $113.3B; Rapid $170.7B → $200.8B. Rapid aggregate labor income now
  rises 0.4% instead of falling 0.9%.

## [1.0.0] — 2026-07-20

Initial public release, accompanying the Budget Lab report
["How potential AI futures would play out in the current tax system"](https://budgetlab.yale.edu/research/how-potential-ai-futures-would-play-out-current-tax-system).

Income-frame microsimulation of an AI-driven labor-to-capital income
shift, built on the Budget Lab Tax-Simulator.

### Added

- **Scenario grid.** Canonical 18-cell grid: 3 Karger shock variants
  (Slow / Moderate / Rapid, NBER w35046) × 2 factor-share modes
  (Reallocate / Fixed) × 3 labor-side scenarios (Proportional /
  Compressive / Expansive) × V1 mechanical LTCG realization × R1
  income-flow retirement cascade.
- **Tax-Simulator decomposition.** Each cell runs three Tax-Simulator
  scenarios (`both` / `labor_only` / `capital_only`) so labor / capital
  / interaction attribution is reported per instrument.
- **Macro CIT wedge.** Off-microsim corporate-tax delta calibrated
  against the CBO baseline-year CIT level, layered onto the publishable
  bottom line.
- **BLSMM tie-in (optional).** Pipes per-scenario revenue/GDP deltas
  through the Budget Lab Small Macro Model to recover scenario-specific
  2030 debt/GDP. Skipped automatically when `BLSMM_DIR` is unset.
- **Self-documenting `.xlsx` bundles** with `run_info`,
  `scenario_guide`, `parameter_index`, `cell_params`, `key_parameters`,
  `calibration_receipts_*`, `variable_list`, and `revenue_to_gdp`
  sheets — readable without the code. Per-unit income notation is
  unified as `Y_{j,i}^X` across code, tests, docs, and reader-facing
  workbook columns.
- **testthat suite** plus a synthetic PUF + SCF fixture
  (`tests/fixtures/synthetic_tax_data/`) for I/O / schema smoke testing
  without PUF access. GitHub Actions runs the suite on every push and
  PR against the fixture.
- **Documentation.** Main methodology in
  `docs/ai_fiscal_methodology.md`; full R1 and V1 derivations in
  `docs/ai_fiscal_methodology_appendix.md`; architecture reference in
  `CLAUDE.md`; cold-start setup in `docs/environment_setup.md`;
  v2 ideation sketch in `docs/v2_architecture.md`.
- **Reproducibility.** R package versions pinned via `renv.lock` (R
  4.4.2, matching the cluster module); `requirements.txt` companion
  mirrors the Tax-Simulator convention.

### Out of scope for v1.0 (planned for later releases)

- Wealth-frame definition of $X$ (current model sizes $X$ off the
  on-1040 realized base; see Future work §"Wealth-frame redefinition
  of X" in the methodology).
- Labor-side AI-exposure scenario (S1) using occupation-level exposure
  scores.
- Alternative realization treatments (V2, V3).
- Behavioral-response modeling (labor-supply ETI, realization-rate
  elasticity).
- General-equilibrium re-pricing of the asset stock.

[1.0.0]: https://github.com/Budget-Lab-Yale/AI-Fiscal/releases/tag/v1.0.0
[1.0.1]: https://github.com/Budget-Lab-Yale/AI-Fiscal/releases/tag/v1.0.1
