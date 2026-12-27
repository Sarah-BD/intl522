# make-mpi-scatter.R — assemble the data behind the MPI/monetary comparison
#
# The original (UNDP/OPHI Global MPI 2025, Figure 3) is a ranked horizontal bar
# chart of 109 countries in portrait orientation. It does not survive being
# shrunk onto a 16:9 slide, and its licensing is ambiguous, so the deck rebuilds
# the same comparison as a scatter of multidimensional against monetary poverty
# with a 45-degree reference line.
#
# This script only assembles the data. The plotting lives in the .qmd so the
# figure inherits the deck's theme and sizing. It writes:
#   slides/data/mpi-vs-monetary.csv
#
# The deck degrades gracefully: until that file exists, the slide renders a
# placeholder instead of failing.
#
# install.packages(c("readxl", "wbstats", "dplyr", "readr"))
#
# Run from the slides/ directory:  Rscript data/make-mpi-scatter.R

library(readxl)
library(wbstats)
library(dplyr)
library(readr)

# ---------------------------------------------------------------------------
# 1. OPHI Global MPI 2025, Table 1.1 (national results)
#
#    Verified layout as of the 28 September 2025 revision of the file:
#      sheet   "1.1 National MPI Results"
#      rows 1-4    title, description, citation
#      rows 5-8    four stacked header rows
#      row  9      blank
#      rows 10+    109 country rows, then a "Notes" footer block
#
#    Columns, by position (the headers are merged across several rows, so
#    reading by name does not work — position is the reliable handle):
#      2  ISO3 code
#      3  country
#      4  world region
#      7  MPI value, 0 to 1
#      8  headcount ratio, % of population in multidimensional poverty  <- this
#      9  intensity of deprivation
#     11  % in severe poverty
#
#    Everything is read as text and converted explicitly, so the footer rows
#    fall out at the is.na filter rather than corrupting the column type.
# ---------------------------------------------------------------------------
xlsx <- "data/ophi-mpi-2025-table1.xlsx"

if (!file.exists(xlsx)) {
  url <- "https://ophi.org.uk/sites/default/files/2025-10/Table%201%20National%20Results%20MPI%202025.xlsx"
  download.file(url, xlsx, mode = "wb")
}

raw <- read_excel(xlsx,
                  sheet     = "1.1 National MPI Results",
                  skip      = 9,
                  col_names = FALSE,
                  col_types = "text")

mpi <- raw %>%
  transmute(iso3c         = trimws(.[[2]]),
            country       = trimws(.[[3]]),
            region_ophi   = trimws(.[[4]]),
            mpi_incidence = suppressWarnings(as.numeric(.[[8]]))) %>%
  filter(!is.na(mpi_incidence),
         !is.na(iso3c),
         nchar(iso3c) == 3)

# The 2025 release covers 109 countries. If this trips, OPHI has republished the
# file with a different layout — open it and re-check the column positions above
# rather than adjusting the threshold.
if (nrow(mpi) < 100) {
  stop("Expected ~109 country rows from OPHI Table 1.1, got ", nrow(mpi),
       ". The sheet layout has probably changed; check the column positions.")
}

message("Read ", nrow(mpi), " countries from OPHI Table 1.1.")

# ---------------------------------------------------------------------------
# 2. Monetary poverty at $3.00/day 2021 PPP, most recent year per country
# ---------------------------------------------------------------------------
mon <- wb_data("SI.POV.DDAY", country = "countries_only",
               start_date = 2015, end_date = 2025) %>%
  filter(!is.na(SI.POV.DDAY)) %>%
  group_by(iso3c) %>%
  slice_max(date, n = 1, with_ties = FALSE) %>%
  ungroup() %>%
  transmute(iso3c, monetary_incidence = SI.POV.DDAY, monetary_year = date)

dat <- mpi %>%
  inner_join(mon, by = "iso3c") %>%
  mutate(gap = mpi_incidence - monetary_incidence)

if (nrow(dat) < 40) {
  stop("Only ", nrow(dat), " countries matched between OPHI and the World Bank. ",
       "Expected roughly 60-80. Check the ISO3 codes on both sides.")
}

write_csv(dat, "data/mpi-vs-monetary.csv")

message("Wrote data/mpi-vs-monetary.csv with ", nrow(dat), " countries.")
message(sum(dat$gap > 0), " of them sit above the 45-degree line ",
        "(more multidimensionally poor than monetarily poor).")
message("Put that count into the slide text — do not carry over the number ",
        "from the original figure, since the samples will not match exactly.")
