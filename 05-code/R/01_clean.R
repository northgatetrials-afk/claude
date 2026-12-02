# Data import, cleaning and validation — Northgate Research
# Packages: tidyverse, janitor, readxl, haven, skimr
library(tidyverse); library(janitor)

import_data <- function(path) {
  ext <- tolower(tools::file_ext(path))
  df <- switch(ext,
    csv  = readr::read_csv(path, show_col_types = FALSE),
    xlsx = readxl::read_excel(path),
    xls  = readxl::read_excel(path),
    sav  = haven::read_sav(path),
    dta  = haven::read_dta(path),
    stop("Unsupported file type: ", ext))
  janitor::clean_names(df)
}

# Data quality report: missingness, duplicates, constant columns
quality_report <- function(df, id = NULL) {
  miss <- df |> summarise(across(everything(), ~ mean(is.na(.)) * 100)) |>
    pivot_longer(everything(), names_to = "variable", values_to = "pct_missing") |>
    arrange(desc(pct_missing))
  dups <- if (!is.null(id)) sum(duplicated(df[[id]])) else sum(duplicated(df))
  constant <- names(df)[sapply(df, function(x) length(unique(na.omit(x))) <= 1)]
  list(n_rows = nrow(df), n_cols = ncol(df), duplicates = dups,
       constant_columns = constant, missingness = miss)
}

# Range checks from a data dictionary: columns variable_name, min, max
range_check <- function(df, rules) {
  purrr::pmap_dfr(rules, function(variable_name, min, max, ...) {
    x <- df[[variable_name]]
    tibble(variable = variable_name,
           below_min = sum(x < min, na.rm = TRUE),
           above_max = sum(x > max, na.rm = TRUE))
  })
}

# Likert recode (e.g. "Strongly disagree" ... "Strongly agree" -> 1..5)
recode_likert <- function(x, levels = c("Strongly disagree", "Disagree", "Neutral", "Agree", "Strongly agree")) {
  as.integer(factor(str_trim(x), levels = levels))
}

# Example
# df <- import_data("data/raw/survey.xlsx")
# qr <- quality_report(df, id = "respondent_id"); qr$missingness
