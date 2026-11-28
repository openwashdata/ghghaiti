# Description ------------------------------------------------------------------
# R script to process uploaded raw data into a tidy, analysis-ready data frame
# Load packages ----------------------------------------------------------------
## Run the following code in console if you don't have the packages
## install.packages(c("usethis", "fs", "here", "readr", "readxl", "openxlsx"))
library(usethis)
library(fs)
library(here)
library(readr)
library(readxl)
library(openxlsx)
library(dplyr)

# Read data --------------------------------------------------------------------
# Source: Ryals, R. (2019). Data for: Greenhouse gas fluxes from human waste
# management pathways in Haiti. Mendeley Data, V1.
# https://doi.org/10.17632/s6jgw63dg6.1 (CC BY 4.0)
# The second sheet of the file ("Tab desc.") describes the columns.
data_in <- readxl::read_excel(
  here::here("data-raw", "Data_Lining_Experiment.xlsx"),
  sheet = "Out 2016 Gaz Emisyons"
)

# Tidy data --------------------------------------------------------------------
# Column names in lower case English, the coded pile type written out as given
# in the "Tab desc." sheet (1 = Static Pile, 2 = Turned Pile). No value is
# changed and no row is removed. One variable is added: the floor of the bin
# (lining). The article (https://doi.org/10.1016/j.jclepro.2019.04.079,
# section 2.3 and Table 2) compares a bin with a cement floor (lined) with a bin
# with a soil floor (unlined); the mean fluxes per bin in this file match Table 2
# with bin 12 as the lined and bin 16 as the unlined bin.
ghghaiti <- data_in |>
  dplyr::transmute(
    date = as.Date(Date),
    pile_type = dplyr::case_match(Loc, 1 ~ "static", 2 ~ "turned"),
    bin_number = as.integer(Loc_num),
    lining = dplyr::case_match(Loc_num, 12 ~ "lined", 16 ~ "unlined"),
    pile_number = as.integer(Pil_num),
    position = Pozisyon,
    replicate = as.integer(Replike),
    edges = as.integer(Edges),
    co2_flux = CO2,
    ch4_flux = CH4,
    n2o_flux = N2O,
    position_length = Longe,
    position_width = Laje,
    temp_6in = Temp_6,
    temp_18in = Temp_18
  )

# Export Data ------------------------------------------------------------------
usethis::use_data(ghghaiti, overwrite = TRUE)
fs::dir_create(here::here("inst", "extdata"))
for (name in c("ghghaiti")) {
  obj <- get(name)
  readr::write_csv(obj, here::here("inst", "extdata", paste0(name, ".csv")))
  openxlsx::write.xlsx(obj, here::here("inst", "extdata", paste0(name, ".xlsx")))
}
