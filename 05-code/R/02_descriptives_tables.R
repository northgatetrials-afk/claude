# Descriptive statistics and publication tables — Northgate Research
# Packages: gtsummary, flextable (Word export), psych (reliability)
library(tidyverse); library(gtsummary)

# Table 1: characteristics, optionally by group, with p-values
table_one <- function(df, vars, by = NULL) {
  t <- df |> select(all_of(c(vars, by))) |>
    tbl_summary(by = if (!is.null(by)) all_of(by) else NULL,
                statistic = list(all_continuous() ~ "{mean} ({sd}); {median} [{p25}, {p75}]",
                                 all_categorical() ~ "{n} ({p}%)"),
                missing_text = "Missing")
  if (!is.null(by)) t <- t |> add_p() |> add_overall()
  t |> bold_labels()
}

# Save any gtsummary table to Word
save_word <- function(tbl, path) {
  tbl |> as_flex_table() |> flextable::save_as_docx(path = path)
}

# Reliability of a scale (Cronbach's alpha)
scale_alpha <- function(df, items) psych::alpha(df[, items], check.keys = TRUE)$total

# Example
# t1 <- table_one(df, c("age", "sex", "education"), by = "outcome")
# save_word(t1, "outputs/table1.docx")
