# v1.2.0 results

Version 1.2 updates the fiscal year 2030 estimates of *How potential AI
futures would play out in the current tax system*. This folder holds the
report with the updated results and the model run behind it.

| Folder | Contents |
|---|---|
| `report/report.pdf`, `report.html`, `report.md` | the full report in three forms; the HTML file is self-contained |
| `report/figures/` | every figure in the report as a PNG |
| `report/chart_data/` | chart spec and data of the two appendix figures added in this version |
| `report/numbers.csv` | each number quoted in the text, computed from the run |
| `run/manifest.yaml` | the run's identity: code revisions, data vintage, setting |
| `run/inputs/` | the resolved parameters (`params.yaml`), runscript, and baseline paths the run used |
| `run/tables/` | the fiscal year 2030 tables and the two workbooks |
| `run/charts/ai-fiscal/` | chart spec and data of the figures carried over from the published article |

The run is `v1_2_reference-202612070835` (setting `v1_2_reference`). It
covers tax years 2025 through 2036; Version 1.2 publishes fiscal year 2030
only, so only those tables are here.

Two tables in `run/tables/` are new in this version:

- `bridge_fy2030.csv` — the change in the estimate from Version 1.0.1 to
  Version 1.2, one model change at a time (Appendix Table 2 of the report).
- `parameter_register_fy2030.csv` — how far the estimate moves under each
  alternative assumption the model carries (Appendix Table 3).

`corporate_incidence_2030.csv` is also new: the corporate tax change
assigned to income deciles (Appendix Figure 6).

To rebuild the report from a run:

```bash
Rscript code/19_release_tables.R results/runs/<run id>
npm run charts:png -- results/runs/<run id>/charts/ai-fiscal
Rscript report/build_report.R results/runs/<run id> v1.2.0
```

The text is `report/report.md` at the repository root; the tables in the
appendix and `numbers.csv` are written by the build.

See [`CHANGELOG.md`](../../CHANGELOG.md) and
[`docs/update_v1.2.md`](../../docs/update_v1.2.md) for what changed, and
[`docs/ai_fiscal_methodology.md`](../../docs/ai_fiscal_methodology.md) for
the model. Earlier results are in [`results/v1.0.1/`](../v1.0.1/) and
[`results/v1.0.0/`](../v1.0.0/).
