# Regression models with clean output — Northgate Research
library(tidyverse); library(gtsummary)

# Logistic: crude and adjusted ORs side by side
logistic_table <- function(df, outcome, predictors) {
  uni <- df |> select(all_of(c(outcome, predictors))) |>
    tbl_uvregression(method = glm, y = all_of(outcome),
                     method.args = list(family = binomial), exponentiate = TRUE)
  f <- as.formula(paste(outcome, "~", paste(predictors, collapse = " + ")))
  m <- glm(f, data = df, family = binomial)
  multi <- tbl_regression(m, exponentiate = TRUE)
  list(model = m, table = tbl_merge(list(uni, multi),
       tab_spanner = c("**Crude OR**", "**Adjusted OR**")))
}

# Linear regression
linear_table <- function(df, outcome, predictors) {
  f <- as.formula(paste(outcome, "~", paste(predictors, collapse = " + ")))
  m <- lm(f, data = df)
  list(model = m, table = tbl_regression(m))
}

# Poisson / negative binomial for counts
count_model <- function(df, outcome, predictors, nb = FALSE) {
  f <- as.formula(paste(outcome, "~", paste(predictors, collapse = " + ")))
  m <- if (nb) MASS::glm.nb(f, data = df) else glm(f, data = df, family = poisson)
  list(model = m, table = tbl_regression(m, exponentiate = TRUE))
}

# Diagnostics
check_vif <- function(model) car::vif(model)
hosmer_lemeshow <- function(model, g = 10) ResourceSelection::hoslem.test(model$y, fitted(model), g = g)

# Example
# res <- logistic_table(df, "tb_outcome", c("age_group", "sex", "hiv_status", "art"))
# res$table
