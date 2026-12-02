# Sample size calculators — Northgate Research
# Usage: source("05-code/R/00_sample_size.R")

cochran_n <- function(p = 0.5, d = 0.05, conf = 0.95, N = NULL, nonresponse = 0.10, deff = 1) {
  z <- qnorm(1 - (1 - conf) / 2)
  n0 <- (z^2 * p * (1 - p)) / d^2
  n <- if (!is.null(N)) n0 / (1 + (n0 - 1) / N) else n0
  n <- n * deff
  final <- ceiling(n / (1 - nonresponse))
  list(n_base = round(n0), n_adjusted = ceiling(n), n_final = final,
       inputs = list(p = p, d = d, conf = conf, N = N, nonresponse = nonresponse, deff = deff))
}

yamane_n <- function(N, e = 0.05, nonresponse = 0.10) {
  n <- N / (1 + N * e^2)
  list(n = ceiling(n), n_final = ceiling(n / (1 - nonresponse)))
}

design_effect <- function(m, icc) 1 + (m - 1) * icc

two_proportions_n <- function(p1, p2, power = 0.8, sig = 0.05) {
  r <- power.prop.test(p1 = p1, p2 = p2, power = power, sig.level = sig)
  ceiling(r$n)  # per group
}

two_means_n <- function(delta, sd, power = 0.8, sig = 0.05) {
  r <- power.t.test(delta = delta, sd = sd, power = power, sig.level = sig)
  ceiling(r$n)  # per group
}

# Examples
# cochran_n()                         # 384 -> 427 with 10% non-response
# cochran_n(p = 0.3, N = 2000)
# yamane_n(N = 1200)
# two_proportions_n(0.30, 0.45)
