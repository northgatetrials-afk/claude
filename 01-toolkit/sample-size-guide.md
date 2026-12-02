# Sample Size Quick Guide

State every input and its source. Add 10–20% for non-response. Adjust for clustering (design effect) when sampling clusters. Code versions are in `05-code/R/00_sample_size.R`.

| Situation | Formula / method | Inputs |
|---|---|---|
| Estimate a proportion (large population) | Cochran: n = Z²·p(1−p)/d² | Z=1.96, p from prior study (0.5 if unknown), d (precision, e.g. 0.05) |
| Finite population correction | n_adj = n / (1 + (n−1)/N) | N = population size |
| Known small population (social science) | Yamane: n = N / (1 + N·e²) | e = 0.05. Acceptable in many Kenyan business/social programmes; less rigorous than Cochran + FPC |
| Compare two proportions | `power.prop.test` (R) | p1, p2, α=0.05, power=0.8 |
| Compare two means | `power.t.test` (R) | difference, SD, α, power |
| Cluster sampling | n × DEFF, DEFF = 1 + (m−1)·ICC | m = cluster size, ICC from literature |
| Regression | ≥10–20 events/observations per predictor (rule of thumb), or `pwr.f2.test` | number of predictors, f² |
| Qualitative | Saturation; typical 12–30 IDIs, 4–8 FGDs of 6–10 | justify by saturation, not formula |

Worked example: p = 0.5, d = 0.05 → n = 384; with 10% non-response → 427.
