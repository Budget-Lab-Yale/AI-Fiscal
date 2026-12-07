# Version 1.2 release tables that compare runs (docs/v1_2_plan.md, rung 5).
# Standalone, not in the orchestrator:
#
#   Rscript code/19_release_tables.R <reference run dir>
#
# Reads fiscal year 2030 from the reference run and from the runs named
# below (all under results/runs/), and writes into the reference run's
# tables/:
#
#   bridge_fy2030.csv              v1.0.1 -> the four corrections -> Version
#                                  1.2, one step per change, every cell of
#                                  the grid, revenue by tax.
#   parameter_register_fy2030.csv  each Version 1.2 parameter that has an
#                                  alternative: its reference and alternative
#                                  values, FY2030 revenue under each for the
#                                  three presets (labor share falls,
#                                  proportional rule), and the difference,
#                                  ranked by the Moderate difference.
#
# All revenue is the change in federal revenue including the corporate tax,
# $ billions.

suppressPackageStartupMessages({
  library(data.table)
})

.RELEASE_YEAR <- 2030L

# Bridge steps in order. Each run differs from the one before by the change
# named; the last step is the reference run given on the command line.
.BRIDGE_RUNS <- c(
  "v1.0.1"                                   = "legacy_v1_0_1-202610281529",
  "CBO calendar-year growth path"            = "v1_0_1_fix1_growth-202610301147",
  "Tax year 2029 shocked (full fiscal year)" = "v1_0_1_fix2_fyblend-202610301150",
  "No flow to units without financial assets" = "v1_0_1_fix3_residual-202610301232",
  "Allocation base and interest (corrected Version 1)" = "v1_0_1_corrected-202610301241"
)
.BRIDGE_LAST_STEP <- "Shock within nonfarm business (Version 1.2)"

# Sensitivity runs: parameter (dotted path in params.yaml), then the run.
.SENSITIVITY_RUNS <- list(
  list(parameter = "capital_flow.allocator",
       run = "v1_2_sens_concentrated-202610291921"),
  list(parameter = "capital_flow.ai_gains_realized",
       run = "v1_2_sens_concentrated_m075-202610291926",
       net_of = "v1_2_sens_concentrated-202610291921"),
  list(parameter = "capital_flow.ai_gains_realized",
       run = "v1_2_sens_concentrated_m050-202610291931",
       net_of = "v1_2_sens_concentrated-202610291921"),
  list(parameter = "capital_flow.ai_gains_realized",
       run = "v1_2_sens_concentrated_m025-202610291935",
       net_of = "v1_2_sens_concentrated-202610291921"),
  list(parameter = "capital_flow.retirement_flow",
       run = "v1_2_sens_retirement_deferred-202610291939")
)

# Illustrative share of the corporate increment for the two corporate
# sensitivities (docs/v1_2_plan.md C3); their effect is exact without a run.
.CORPORATE_SENSITIVITY_SHARE <- 0.25

.REGISTER_CELL <- c(share_mode = "R", labor = "S0")

.run_dir <- function(run) {
  dir <- file.path("results", "runs", run)
  if (!dir.exists(dir)) cli::cli_abort("Run directory {.path {dir}} not found.")
  dir
}

.revenue_wide <- function(run_dir) {
  fread(file.path(run_dir, "tables",
                  sprintf("revenue_grid_wide_%d.csv", .RELEASE_YEAR)))
}

.param <- function(params, dotted) {
  value <- params
  for (key in strsplit(dotted, ".", fixed = TRUE)[[1]]) value <- value[[key]]
  if (is.null(value)) cli::cli_abort("Parameter {.val {dotted}} not found.")
  value
}

build_bridge <- function(reference_dir) {
  step_dirs <- c(vapply(.BRIDGE_RUNS, .run_dir, character(1)),
                 setNames(reference_dir, .BRIDGE_LAST_STEP))
  bridge <- rbindlist(lapply(seq_along(step_dirs), function(i) {
    .revenue_wide(step_dirs[[i]])[, .(
      step_order = i, step = names(step_dirs)[i],
      run = basename(step_dirs[[i]]),
      scenario_id, variant_label, share_mode_label, labor_label,
      income_tax_B    = revenues_income_tax,
      payroll_tax_B   = revenues_payroll_tax,
      tax_credits_B   = outlays_tax_credits,
      corporate_tax_B = macro_cit_delta,
      total_B         = total_with_macro_cit)]
  }))
  setorder(bridge, scenario_id, step_order)
  bridge[, change_from_previous_B := total_B - shift(total_B), by = scenario_id]
  bridge[]
}

# FY2030 revenue for the three presets in the register's cell.
.register_revenue <- function(run_dir) {
  wide <- .revenue_wide(run_dir)[share_mode == .REGISTER_CELL[["share_mode"]] &
                                   labor == .REGISTER_CELL[["labor"]]]
  if (nrow(wide) != 3L) cli::cli_abort("Expected three presets in {.path {run_dir}}.")
  wide[, .(variant, variant_label, revenue_B = total_with_macro_cit,
           corporate_tax_B = macro_cit_delta)]
}

build_parameter_register <- function(reference_dir) {
  reference_params  <- yaml::read_yaml(file.path(reference_dir, "inputs", "params.yaml"))
  reference_revenue <- .register_revenue(reference_dir)

  register_rows <- function(parameter, alternative_value, alternative_revenue,
                            base_revenue = reference_revenue, basis) {
    merged <- merge(base_revenue[, .(variant, variant_label, revenue_reference_B = revenue_B)],
                    alternative_revenue[, .(variant, revenue_alternative_B = revenue_B)],
                    by = "variant")
    merged[, .(parameter,
               reference_value   = as.character(.param(reference_params, parameter)),
               alternative_value = as.character(alternative_value),
               source            = .param(reference_params, paste0(parameter, "_source")),
               basis, variant, variant_label,
               revenue_reference_B, revenue_alternative_B,
               change_B = revenue_alternative_B - revenue_reference_B)]
  }

  from_runs <- rbindlist(lapply(.SENSITIVITY_RUNS, function(sens) {
    sens_dir    <- .run_dir(sens$run)
    sens_params <- yaml::read_yaml(file.path(sens_dir, "inputs", "params.yaml"))
    # A run that changes two parameters is compared with the run that
    # changes only the first, so the row carries one parameter's effect.
    base_dir <- if (is.null(sens$net_of)) reference_dir else .run_dir(sens$net_of)
    register_rows(sens$parameter, .param(sens_params, sens$parameter),
                  .register_revenue(sens_dir), .register_revenue(base_dir),
                  basis = if (is.null(sens$net_of)) "run against the reference"
                          else "run against the concentrating allocator")
  }))

  # Axes of the scenario grid, read off the reference run itself.
  wide <- .revenue_wide(reference_dir)
  grid_revenue <- function(share_mode_code, labor_code) {
    wide[share_mode == share_mode_code & labor == labor_code,
         .(variant, variant_label, revenue_B = total_with_macro_cit)]
  }
  grid_row <- function(parameter, reference_value, alternative_value, alternative_revenue) {
    merged <- merge(reference_revenue[, .(variant, variant_label, revenue_reference_B = revenue_B)],
                    alternative_revenue[, .(variant, revenue_alternative_B = revenue_B)],
                    by = "variant")
    merged[, .(parameter, reference_value, alternative_value,
               source = "Scenario grid (code/00_utils.R axis registry)",
               basis = "cell of the reference run", variant, variant_label,
               revenue_reference_B, revenue_alternative_B,
               change_B = revenue_alternative_B - revenue_reference_B)]
  }
  from_grid <- rbind(
    grid_row("share mode", "labor share falls", "shares fixed", grid_revenue("F", "S0")),
    grid_row("labor rule", "proportional", "compressive", grid_revenue("R", "S2")),
    grid_row("labor rule", "proportional", "expansive", grid_revenue("R", "S3")))

  # Corporate sensitivities scale the corporate change, which is computed
  # outside Tax-Simulator: income booked abroad is taxed at abroad_rate
  # instead of the statutory rate; income paid out as interest is not taxed.
  abroad_cut <- 1 - .param(reference_params, "corporate.abroad_rate") /
    .param(reference_params, "corporate.cit_statutory")
  corporate_row <- function(parameter, cut_per_unit_share) {
    alternative <- copy(reference_revenue)[
      , revenue_B := revenue_B - .CORPORATE_SENSITIVITY_SHARE * cut_per_unit_share * corporate_tax_B]
    register_rows(parameter, .CORPORATE_SENSITIVITY_SHARE, alternative,
                  basis = "exact, from the corporate change")
  }
  from_corporate <- rbind(corporate_row("corporate.share_abroad", abroad_cut),
                          corporate_row("corporate.share_interest", 1))

  register <- rbind(from_grid, from_runs, from_corporate)
  moderate_rank <- register[variant == "M"][order(-abs(change_B)),
                                            .(parameter, alternative_value)]
  moderate_rank[, rank := .I]
  register <- merge(register, moderate_rank, by = c("parameter", "alternative_value"))
  setorder(register, rank, variant)
  setcolorder(register, "rank")
  register[]
}

if (!interactive() && sys.nframe() == 0L) {
  args <- commandArgs(trailingOnly = TRUE)
  if (length(args) != 1L) {
    cli::cli_abort("Usage: Rscript code/19_release_tables.R <reference run dir>")
  }
  reference_dir <- sub("/+$", "", args[1])
  if (!dir.exists(reference_dir)) cli::cli_abort("{.path {reference_dir}} not found.")
  bridge   <- build_bridge(reference_dir)
  register <- build_parameter_register(reference_dir)
  bridge_fp   <- file.path(reference_dir, "tables", sprintf("bridge_fy%d.csv", .RELEASE_YEAR))
  register_fp <- file.path(reference_dir, "tables",
                           sprintf("parameter_register_fy%d.csv", .RELEASE_YEAR))
  fwrite(bridge, bridge_fp)
  fwrite(register, register_fp)
  cli::cli_inform(c("Wrote {.path {bridge_fp}} ({nrow(bridge)} rows)",
                    "Wrote {.path {register_fp}} ({nrow(register)} rows)"))
}
