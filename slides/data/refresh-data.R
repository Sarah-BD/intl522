# refresh-data.R — regenerate the CSVs behind the Day 01 figures
#
# Run this locally (the course-build sandbox has no network access to these APIs,
# so the shipped CSVs were hand-entered from the sources cited in each file's
# source_note column and in slides/data/SOURCES.md).
#
# Run from the slides/ directory:  Rscript data/refresh-data.R
#
# install.packages(c("wbstats", "dplyr", "readr", "tidyr"))

library(wbstats)
library(dplyr)
library(readr)

outdir <- "data"

# ---------------------------------------------------------------------------
# 1. Extreme poverty headcount ratio, world
#    SI.POV.DDAY — as of the June 2025 revision this is the $3.00/day 2021 PPP line.
#    Confirm the line definition in the indicator metadata before using; the World
#    Bank has changed it (was $2.15/day 2017 PPP) and will change it again.
# ---------------------------------------------------------------------------
pov <- wb_data("SI.POV.DDAY", country = "WLD", start_date = 1990, end_date = 2030) %>%
  filter(!is.na(SI.POV.DDAY)) %>%
  transmute(year = date,
            headcount_ratio = round(SI.POV.DDAY, 1),
            source_note = "World Bank SI.POV.DDAY; verify PPP base in metadata")

write_csv(pov, file.path(outdir, "poverty-headcount-world.csv"))

# ---------------------------------------------------------------------------
# 2. Population and GDP shares by income group
#    Aggregate codes: HIC, UMC, LMC, LIC, WLD. Pull both indicators in the same
#    call so the classification vintage behind them is identical — the whole
#    point of the waffle chart is that the two panels are comparable.
# ---------------------------------------------------------------------------
grp_raw <- wb_data(c("SP.POP.TOTL", "NY.GDP.MKTP.CD"),
                   country = c("WLD", "HIC", "UMC", "LMC", "LIC"),
                   start_date = 2025, end_date = 2025)

w_pop <- grp_raw$SP.POP.TOTL[grp_raw$iso3c == "WLD"]
w_gdp <- grp_raw$NY.GDP.MKTP.CD[grp_raw$iso3c == "WLD"]

grp <- grp_raw %>%
  filter(iso3c != "WLD") %>%
  transmute(income_group = recode(iso3c,
                                  HIC = "High", UMC = "Upper-middle",
                                  LMC = "Lower-middle", LIC = "Low"),
            pop_share = round(100 * SP.POP.TOTL / w_pop, 1),
            gdp_share = round(100 * NY.GDP.MKTP.CD / w_gdp, 1))

write_csv(grp, file.path(outdir, "income-group-shares.csv"))

# ---------------------------------------------------------------------------
# 2b. Top economies for the treemap — NOT refreshed here.
#     gdp-top-economies.csv carries IMF WEO (Oct 2025) country values plus
#     World Bank FY2027 income-group labels, entered by hand. To update:
#       - GDP: IMF WEO database, or wb_data("NY.GDP.MKTP.CD") for a WDI version
#         (the totals differ slightly between the two, so do not mix them)
#       - income groups: https://api.worldbank.org/v2/country?format=json
#         (the incomeLevel field carries the current fiscal-year classification)
#     Check the FY move list each July; Philippines and Vietnam moved up in FY27.
# ---------------------------------------------------------------------------

# ---------------------------------------------------------------------------
# 3. HDI, world
#    NOT available through WDI. UNDP publishes a wide composite-indices file.
#
#    WARNING, learned the hard way on 2026-08-18: an earlier version of this
#    block guessed at the column layout, matched nothing, and silently
#    overwrote a good hand-entered file with a header-only one. Everything
#    below therefore validates before it writes, and writes nothing on failure.
#
#    Note on interpretation: UNDP revises the entire historical back-series with
#    each report, so the 2020-21 pandemic decline reported in HDR 2021/22 does
#    not appear in the HDR 2025 vintage. Keep the vintage label on any chart.
# ---------------------------------------------------------------------------
hdr_url <- "https://hdr.undp.org/sites/default/files/2025_HDR/HDR25_Composite_indices_complete_time_series.csv"

hdi_ok <- FALSE

try({
  hdr <- read_csv(hdr_url, show_col_types = FALSE)

  # The file is wide: one row per country/aggregate, columns hdi_1990 ... hdi_2023.
  # Aggregate rows are labelled inconsistently across vintages, so match on the
  # country name as well as any iso-like code column.
  name_col <- intersect(c("country", "Country"), names(hdr))
  iso_col  <- intersect(c("iso3", "iso3c", "ISO3"), names(hdr))

  world <- hdr
  if (length(name_col)) {
    world <- dplyr::filter(hdr, trimws(.data[[name_col[1]]]) == "World")
  }
  if (nrow(world) == 0 && length(iso_col)) {
    world <- dplyr::filter(hdr, .data[[iso_col[1]]] %in% c("WLD", "ZZZ.World", "World"))
  }

  if (nrow(world) != 1) {
    stop("Could not identify a single World row. Columns present: ",
         paste(head(names(hdr), 20), collapse = ", "))
  }

  hdi_new <- world %>%
    select(starts_with("hdi_")) %>%
    tidyr::pivot_longer(everything(), names_to = "year", values_to = "hdi") %>%
    mutate(year = as.integer(sub("hdi_", "", year))) %>%
    filter(!is.na(hdi)) %>%
    mutate(source_note = "UNDP HDR 2025 composite indices time series (World)")

  # Refuse to write a result that is obviously wrong. The series should run
  # from 1990 and carry at least twenty usable years.
  stopifnot(nrow(hdi_new) >= 20,
            min(hdi_new$year) <= 1990,
            all(hdi_new$hdi > 0.3 & hdi_new$hdi < 1))

  write_csv(hdi_new, file.path(outdir, "hdi-world-trend.csv"))
  hdi_ok <- TRUE
}, silent = FALSE)

if (!hdi_ok) {
  message("HDI refresh FAILED. hdi-world-trend.csv left untouched.")
  message("Download the trends table by hand from ",
          "https://hdr.undp.org/data-center/documentation-and-downloads ",
          "and take the World row.")
}

message("Done. Re-render the deck and check every figure caption's year label.")

# ---------------------------------------------------------------------------
# 4. Poverty headcount at all three World Bank lines (2021 PPP)
#    SI.POV.DDAY  = $3.00/day   (the "extreme poverty" line since June 2025)
#    SI.POV.LMIC  = $4.20/day   (lower-middle-income line)
#    SI.POV.UMIC  = $8.30/day   (upper-middle-income line)
#
#    Feeds the "same world, counted at four thresholds" slide. Until this file
#    exists the deck falls back to a placeholder, so run it before teaching.
# ---------------------------------------------------------------------------
lines <- wb_data(c("SI.POV.DDAY", "SI.POV.LMIC", "SI.POV.UMIC"),
                 country = "WLD", start_date = 1990, end_date = 2030) %>%
  tidyr::pivot_longer(c(SI.POV.DDAY, SI.POV.LMIC, SI.POV.UMIC),
                      names_to = "indicator", values_to = "headcount_ratio") %>%
  filter(!is.na(headcount_ratio)) %>%
  transmute(year = date,
            line = recode(indicator,
                          SI.POV.DDAY = "$3.00 a day",
                          SI.POV.LMIC = "$4.20 a day",
                          SI.POV.UMIC = "$8.30 a day"),
            headcount_ratio = round(headcount_ratio, 1))

write_csv(lines, file.path(outdir, "poverty-lines-world.csv"))

message("Wrote poverty-lines-world.csv covering ",
        min(lines$year), "-", max(lines$year), ".")
message("Confirm the PPP base in the indicator metadata before teaching — the ",
        "World Bank has changed these lines and will change them again.")
