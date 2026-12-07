# Build the report for a release (docs/v1_2_plan.md, rung 5).
#
#   Rscript report/build_report.R <release run dir> <version>
#   e.g. Rscript report/build_report.R results/runs/v1_2_reference-202612070835 v1.2.0
#
# Needs the run's website figures as PNGs (npm run charts:png -- <run
# dir>/charts/ai-fiscal) and its release tables (code/19_release_tables.R),
# plus pandoc and Node on PATH. Writes results/<version>/:
#
#   report/report.md, report.html, report.pdf   the report in three forms
#   report/figures/                             every figure as a PNG
#   report/chart_data/                          spec and data of the figures
#                                               this script adds
#   report/numbers.csv                          each number typed into the
#                                               prose, computed from the run
#   run/                                        the run's manifest, inputs,
#                                               fiscal year 2030 tables, and
#                                               website chart data
#
# report/report.md is the source. Its {{table:<name>}} lines are replaced by
# tables built here; everything else is carried through unchanged.

suppressPackageStartupMessages({
  library(data.table)
})

.REPORT_YEAR      <- 2030L
.HEADLINE_VARIANT <- "M"                      # Moderate
.HEADLINE_LABOR   <- "S0"                     # proportional labor rule
.VARIANT_LABEL    <- c(S = "Slow", M = "Moderate", R = "Rapid")
.CHART_COLLECTION <- "ai-fiscal"

# Short step names for the bridge chart's axis, in bridge order.
.BRIDGE_STEP_SHORT <- c("Version 1.0.1", "1. CBO growth path", "2. Full fiscal year",
                        "3. No assets, no flow", "4. Allocation base", "5. Nonfarm business")
.BRIDGE_STEP_LONG <- c(
  "Version 1.0.1 (October 9, 2026)",
  "1. Growth measured against CBO's calendar-year path",
  "2. Fiscal year 2030 carries a full year's effect",
  "3. No AI capital income to households without financial assets",
  "4. Homes, cash, and vehicles out of the allocation; interest unchanged",
  "5. Shift from labor to capital within nonfarm business (Version 1.2)")

.REGISTER_LABELS <- c(
  "share mode|shares fixed"                 = "Factor shares held fixed",
  "labor rule|expansive"                    = "Labor income inequality rises (expansive)",
  "labor rule|compressive"                  = "Labor income inequality falls (compressive)",
  "capital_flow.retirement_flow|deferred"   = "Retirement-account income taxed as withdrawn",
  "capital_flow.ai_gains_realized|0.25"     = "25% of AI capital gains realized (concentrated allocation)",
  "capital_flow.ai_gains_realized|0.5"      = "50% of AI capital gains realized (concentrated allocation)",
  "capital_flow.ai_gains_realized|0.75"     = "75% of AI capital gains realized (concentrated allocation)",
  "corporate.share_interest|0.25"           = "25% of added corporate income paid as interest",
  "corporate.share_abroad|0.25"             = "25% of added corporate income booked abroad",
  "capital_flow.allocator|concentrating"    = "AI capital income concentrated at the top"
)

.RECONCILIATION_LABELS <- c(
  gdp = "GDP", compensation = "Compensation of employees",
  proprietors_labor = "Proprietors' income, labor part",
  corporate_profits = "Corporate profits",
  proprietors_capital = "Proprietors' income, capital part",
  rental = "Rental income", net_interest = "Net interest",
  gov_enterprise_surplus = "Surplus of government enterprises",
  depreciation = "Depreciation",
  taxes_on_production_less_subsidies = "Taxes on production less subsidies",
  business_transfers = "Business transfers",
  statistical_discrepancy = "Statistical discrepancy",
  labor_income = "On tax returns: labor income",
  capital_income = "On tax returns: capital income"
)

.need <- function(path) {
  if (!file.exists(path)) cli::cli_abort("Missing {.path {path}}.")
  path
}

.run_cmd <- function(command, args) {
  status <- system2(command, args)
  if (status != 0L) cli::cli_abort("{.code {command}} failed (exit {status}).")
}

.money <- function(x, digits = 1) {
  paste0(ifelse(x < 0, "−", ""), formatC(abs(x), format = "f", digits = digits, big.mark = ","))
}
.signed <- function(x, digits = 1) {
  rounded <- round(x, digits)
  ifelse(is.na(x), "", paste0(ifelse(rounded > 0, "+", ""), .money(rounded, digits)))
}

.md_table <- function(tbl, align) {
  header <- paste0("| ", paste(names(tbl), collapse = " | "), " |")
  # pandoc sets relative column widths from the dash counts when rows wrap.
  width  <- pmax(vapply(tbl, function(col) max(nchar(col)), integer(1)), nchar(names(tbl)), 3L)
  rule   <- paste0("|", paste0(strrep("-", width), ifelse(align == "r", ":", ""), collapse = "|"), "|")
  rows   <- apply(as.matrix(tbl), 1, function(r) paste0("| ", paste(r, collapse = " | "), " |"))
  paste(c(header, rule, rows), collapse = "\n")
}

# --- tables ------------------------------------------------------------ #

bridge_table <- function(bridge) {
  cell <- bridge[labor_label == "Proportional" & variant_label == .VARIANT_LABEL[[.HEADLINE_VARIANT]]]
  cell[, share := fifelse(share_mode_label == "Fixed share", "fixed", "falls")]
  if (cell[, .N, by = .(step_order, share)][, any(N != 1L)]) {
    cli::cli_abort("The bridge does not have one row per step and share mode.")
  }
  wide <- dcast(cell, step_order ~ share, value.var = c("total_B", "change_from_previous_B"))
  .md_table(data.table(
    Step = .BRIDGE_STEP_LONG[wide$step_order],
    `Labor share falls` = .money(wide$total_B_falls),
    Change = .signed(wide$change_from_previous_B_falls),
    `Shares fixed` = .money(wide$total_B_fixed),
    `Change ` = .signed(wide$change_from_previous_B_fixed)),
    align = c("l", "r", "r", "r", "r"))
}

register_table <- function(register) {
  key <- paste(register$parameter, register$alternative_value, sep = "|")
  if (!all(key %in% names(.REGISTER_LABELS))) {
    cli::cli_abort("No label for register row{?s} {.val {setdiff(key, names(.REGISTER_LABELS))}}.")
  }
  register[, alternative := .REGISTER_LABELS[key]]
  wide <- dcast(register, rank + alternative ~ variant, value.var = "change_B")
  setorder(wide, rank)
  .md_table(wide[, .(`Alternative assumption` = alternative,
                     Slow = .signed(S), Moderate = .signed(M), Rapid = .signed(R))],
            align = c("l", "r", "r", "r"))
}

reconciliation_table <- function(recon) {
  cell <- recon[variant == .HEADLINE_VARIANT & share_mode == "R"]
  .md_table(cell[, .(Component = .RECONCILIATION_LABELS[component],
                     Baseline = .money(baseline_B, 0),
                     `Change under the shock` = .signed(change_B, 0))],
            align = c("l", "r", "r"))
}

# --- data for the figures this script adds ------------------------------ #

bridge_chart_data <- function(bridge) {
  bridge[labor_label == "Proportional" & variant_label == .VARIANT_LABEL[[.HEADLINE_VARIANT]],
         .(step = .BRIDGE_STEP_SHORT[step_order],
           share_mode = fifelse(share_mode_label == "Fixed share", "Fixed", "Reallocated"),
           revenue_change_B = total_B)]
}

corporate_incidence_chart_data <- function(incidence) {
  cell <- incidence[variant == .HEADLINE_VARIANT & share_mode == "R" & labor == .HEADLINE_LABOR]
  melt(cell[, .(decile,
                `Individual income tax` = tax_change_cash_B,
                `Corporate tax on capital income` = corp_tax_capital_B,
                `Corporate tax on labor income` = corp_tax_labor_B)],
       id.vars = "decile", variable.name = "tax", value.name = "tax_change_B")
}

# --- the numbers typed into the prose ----------------------------------- #

prose_numbers <- function(run_dir) {
  wide   <- fread(.need(file.path(run_dir, "tables", sprintf("revenue_grid_wide_%d.csv", .REPORT_YEAR))))
  cells  <- fread(.need(file.path(run_dir, "inputs", "runscript_cell_params.csv")))[year == .REPORT_YEAR]
  budget <- fread(.need(file.path(run_dir, "inputs", "cbo_2026_02_budget_path.csv")))[fy == .REPORT_YEAR]
  path   <- fread(.need(file.path(run_dir, "inputs", "cbo_2026_02_baseline_path.csv")))
  macro  <- fread(.need(file.path(run_dir, "inputs", "runscript_macro.csv")))[year == .REPORT_YEAR]
  rev <- function(variant_code, share, labor_code) {
    wide[variant == variant_code & share_mode == share & labor == labor_code, total_with_macro_cit]
  }
  cell <- function(variant_code, column) {
    cells[variant == variant_code & share_mode == "R" & labor_scenario == .HEADLINE_LABOR][[column]]
  }
  factor_income_gain <- function(variant_code) {
    cell(variant_code, "y1_l_B") - cell(variant_code, "y0_l_B") + cell(variant_code, "X_B")
  }
  capital_and_corporate <- function(variant_code) {
    w <- wide[variant == variant_code & share_mode == "R" & labor == .HEADLINE_LABOR]
    w$total_capital + w$macro_cit_delta
  }
  numbers <- list(
    "Rapid, expansive: revenue gain ($B)"                = rev("R", "R", "S3"),
    "Rapid, expansive: share of CBO FY2030 revenue (%)"  = 100 * rev("R", "R", "S3") / budget$revenues_B,
    "CBO FY2030 revenue ($B)"                            = budget$revenues_B,
    "Rapid, proportional: fixed over falling share (ratio)" = rev("R", "F", "S0") / rev("R", "R", "S0"),
    "Moderate, compressive: revenue gain ($B)"           = rev("M", "R", "S2"),
    "Moderate, expansive: revenue gain ($B)"             = rev("M", "R", "S3"),
    "Moderate, proportional: revenue gain ($B)"          = rev("M", "R", "S0"),
    "Rapid: capital plus corporate tax ($B)"             = capital_and_corporate("R"),
    "Slow: labor income growth (%)"                      = 100 * cell("S", "g_l"),
    "Moderate: labor income growth (%)"                  = 100 * cell("M", "g_l"),
    "Rapid: labor income growth (%)"                     = 100 * cell("R", "g_l"),
    "Rapid, compressive: revenue over factor income gain (%)" = 100 * rev("R", "R", "S2") / factor_income_gain("R"),
    "Rapid, expansive: revenue over factor income gain (%)"   = 100 * rev("R", "R", "S3") / factor_income_gain("R"),
    "Slow, proportional: shortfall against fixed shares (%)"     = 100 * (1 - rev("S", "R", "S0") / rev("S", "F", "S0")),
    "Slow, compressive: revenue gain ($B)"                       = rev("S", "R", "S2"),
    "Moderate, proportional: shortfall against fixed shares (%)" = 100 * (1 - rev("M", "R", "S0") / rev("M", "F", "S0")),
    "Rapid, proportional: shortfall against fixed shares (%)"    = 100 * (1 - rev("R", "R", "S0") / rev("R", "F", "S0")),
    "CBO cumulative real GDP growth 2025-2030 (%)" =
      100 * (path[year == .REPORT_YEAR, real_gdp_B2017] / path[year == 2025L, real_gdp_B2017] - 1),
    "CBO real GDP growth 2026 (%)" =
      100 * (path[year == 2026L, real_gdp_B2017] / path[year == 2025L, real_gdp_B2017] - 1),
    "Moderate: GDP above baseline in 2030 (%)"           = 100 * cell("M", "g_y"),
    "Nonfarm business share of GDP, 2030 (%)"            = 100 * cell("M", "nfb_gva_share"),
    "Economy-wide labor share, baseline (%)"             = 100 * cell("M", "theta_0_L_economy"),
    "Economy-wide labor share, Slow (%)"                 = 100 * cell("S", "theta_1_L_economy"),
    "Economy-wide labor share, Moderate (%)"             = 100 * cell("M", "theta_1_L_economy"),
    "Economy-wide labor share, Rapid (%)"                = 100 * cell("R", "theta_1_L_economy"),
    "Moderate: capital income added, X ($B)"             = cell("M", "X_B"),
    "Moderate: corporate tax change ($B)"                = macro[variant == "M" & share_mode == "R", delta_R_CIT] / 1e9
  )
  data.table(number = names(numbers), value = round(unlist(numbers), 2))
}

# --- build -------------------------------------------------------------- #

build_report <- function(run_dir, version) {
  release_dir <- file.path("results", version)
  report_dir  <- file.path(release_dir, "report")
  figures_dir <- file.path(report_dir, "figures")
  charts_dir  <- file.path(report_dir, "chart_data")
  dir.create(figures_dir, recursive = TRUE, showWarnings = FALSE)

  tables <- file.path(run_dir, "tables")
  bridge    <- fread(.need(file.path(tables, sprintf("bridge_fy%d.csv", .REPORT_YEAR))))
  register  <- fread(.need(file.path(tables, sprintf("parameter_register_fy%d.csv", .REPORT_YEAR))))
  recon     <- fread(.need(file.path(tables, sprintf("national_income_reconciliation_%d.csv", .REPORT_YEAR))))
  incidence <- fread(.need(file.path(tables, sprintf("corporate_incidence_%d.csv", .REPORT_YEAR))))
  if (uniqueN(bridge$step_order) != length(.BRIDGE_STEP_LONG)) {
    cli::cli_abort("The bridge has {uniqueN(bridge$step_order)} steps; the report names {length(.BRIDGE_STEP_LONG)}.")
  }

  # Figures already in the run (the website set).
  site_pngs <- list.files(.need(file.path(run_dir, "charts", paste0(.CHART_COLLECTION, "_png"))),
                          pattern = "\\.png$", full.names = TRUE)
  if (!all(file.copy(site_pngs, figures_dir, overwrite = TRUE))) cli::cli_abort("Copying figures failed.")

  # Figures added here: spec from report/charts/, data from the run.
  added <- list(bridge = bridge_chart_data(bridge),
                `corporate-tax-by-decile` = corporate_incidence_chart_data(incidence))
  for (name in names(added)) {
    dir.create(file.path(charts_dir, name), recursive = TRUE, showWarnings = FALSE)
    file.copy(.need(file.path("report", "charts", name, "chart.yaml")),
              file.path(charts_dir, name, "chart.yaml"), overwrite = TRUE)
    fwrite(added[[name]], file.path(charts_dir, name, "data.csv"))
  }
  .run_cmd("node", c("tools/charts.mjs", "validate", shQuote(charts_dir)))
  .run_cmd("node", c("tools/charts.mjs", "png", shQuote(charts_dir), shQuote(figures_dir)))

  # Text: substitute the generated tables.
  text <- readLines(.need(file.path("report", "report.md")), encoding = "UTF-8")
  generated <- list(bridge = bridge_table(bridge), register = register_table(register),
                    reconciliation = reconciliation_table(recon))
  markers <- regmatches(text, regexpr("^\\{\\{table:[a-z_]+\\}\\}$", text))
  unknown <- setdiff(markers, sprintf("{{table:%s}}", names(generated)))
  if (length(unknown)) cli::cli_abort("Unknown table marker{?s} {.val {unknown}}.")
  for (name in names(generated)) {
    hit <- which(text == sprintf("{{table:%s}}", name))
    if (length(hit) != 1L) cli::cli_abort("Expected one {.val {name}} table marker, found {length(hit)}.")
    text[hit] <- generated[[name]]
  }
  linked <- unlist(regmatches(text, gregexpr("(?<=\\]\\()figures/[^)]+", text, perl = TRUE)))
  missing_figures <- linked[!file.exists(file.path(report_dir, linked))]
  if (length(missing_figures)) cli::cli_abort("Figures not built: {.val {missing_figures}}.")
  md_fp <- file.path(report_dir, "report.md")
  writeLines(text, md_fp, useBytes = TRUE)

  fwrite(prose_numbers(run_dir), file.path(report_dir, "numbers.csv"))

  # HTML (one file, images and styles inside) and PDF.
  html_fp <- file.path(report_dir, "report.html")
  .run_cmd("pandoc", c(shQuote(md_fp), "--from", "markdown", "--to", "html5", "--standalone",
                       "--embed-resources", "--mathml",
                       "--css", shQuote(file.path("report", "report.css")),
                       "--resource-path", shQuote(report_dir),
                       "--output", shQuote(html_fp)))
  .run_cmd("node", c("tools/html_to_pdf.mjs", shQuote(html_fp), shQuote(file.path(report_dir, "report.pdf"))))

  # The run behind the report: fiscal year 2030 only.
  release_run <- file.path(release_dir, "run")
  unlink(release_run, recursive = TRUE)
  dir.create(file.path(release_run, "tables"), recursive = TRUE)
  dir.create(file.path(release_run, "charts"))
  year_tables <- list.files(tables, pattern = sprintf("(_|fy)%d(_latest)?\\.(csv|xlsx)$", .REPORT_YEAR),
                            full.names = TRUE)
  copied <- c(file.copy(year_tables, file.path(release_run, "tables")),
              file.copy(.need(file.path(run_dir, "manifest.yaml")), release_run),
              file.copy(file.path(run_dir, "inputs"), release_run, recursive = TRUE),
              file.copy(file.path(run_dir, "charts", .CHART_COLLECTION),
                        file.path(release_run, "charts"), recursive = TRUE))
  if (!all(copied)) cli::cli_abort("Copying the run into {.path {release_run}} failed.")

  cli::cli_inform(c("Built {.path {report_dir}}: report.md, report.html, report.pdf",
                    "Copied the fiscal year {(.REPORT_YEAR)} run to {.path {release_run}}"))
  invisible(report_dir)
}

if (!interactive() && sys.nframe() == 0L) {
  args <- commandArgs(trailingOnly = TRUE)
  if (length(args) != 2L) {
    cli::cli_abort("Usage: Rscript report/build_report.R <release run dir> <version>")
  }
  build_report(sub("/+$", "", args[1]), args[2])
}
