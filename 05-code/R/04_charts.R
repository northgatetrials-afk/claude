# Consistent Northgate chart style — ggplot2
library(tidyverse)

northgate_cols <- c("#1F4E79", "#2E8B57", "#C9772B", "#6B7B8C", "#8E44AD")

theme_northgate <- function(base = 12) {
  theme_minimal(base_size = base) +
    theme(plot.title = element_text(face = "bold"),
          plot.caption = element_text(colour = "grey40", hjust = 0),
          panel.grid.minor = element_blank(), legend.position = "bottom")
}

bar_pct <- function(df, var, title = NULL, source = "Source: Northgate Research analysis") {
  df |> count({{ var }}) |> mutate(pct = n / sum(n)) |>
    ggplot(aes(x = reorder({{ var }}, pct), y = pct)) +
    geom_col(fill = northgate_cols[1]) +
    geom_text(aes(label = scales::percent(pct, 0.1)), hjust = -0.1, size = 3.5) +
    coord_flip() + scale_y_continuous(labels = scales::percent, expand = expansion(c(0, .15))) +
    labs(x = NULL, y = NULL, title = title, caption = source) + theme_northgate()
}

forest_plot <- function(model, title = "Adjusted odds ratios (95% CI)") {
  broom::tidy(model, conf.int = TRUE, exponentiate = TRUE) |>
    filter(term != "(Intercept)") |>
    ggplot(aes(x = estimate, y = reorder(term, estimate))) +
    geom_vline(xintercept = 1, linetype = 2, colour = "grey50") +
    geom_errorbarh(aes(xmin = conf.low, xmax = conf.high), height = .2) +
    geom_point(colour = northgate_cols[1], size = 2.5) +
    scale_x_log10() + labs(x = "OR (log scale)", y = NULL, title = title) + theme_northgate()
}

save_chart <- function(p, path, w = 7, h = 4.5) ggsave(path, p, width = w, height = h, dpi = 300)
