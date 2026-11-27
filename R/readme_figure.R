## =====================================================================
##  The README figure: what each of the four priors keeps flat as k grows
##
##  One row per prior, two columns: the partial correlation of y with x1
##  (given the other predictors) and R-squared. Lines for k = 1, 5 and 20
##  predictors. Each row reads as "this prior keeps one quantity flat, and
##  the other moves with k".
##
##  The draws come from flatcor::draw_coefficients_from_prior(), with
##  uncorrelated predictors (identity covariance) for all four priors. With
##  uncorrelated predictors the R-squared of independent_partial_r follows
##  from the partial correlations alone; with correlated predictors it would
##  differ (see ?flatcor::draw_coefficients_from_prior).
##
##  Run from the project folder: Rscript R/readme_figure.R
##  Takes under a minute. Writes docs/figures/four_priors_what_stays_flat.png.
## =====================================================================

library(ggplot2)
source("R/helpers.R") # save_figure()
figures_folder <- file.path("docs", "figures") # save_figure() writes here

set.seed(2026)
number_of_draws <- 100000
numbers_of_predictors <- c(1, 5, 20)
k_colours <- setNames(c("#9ECAE1", "#3182BD", "#08306B"), numbers_of_predictors)

priors <- c("joint_partial_r", "independent_partial_r", "flat_r", "flat_r_squared")
prior_titles <- setNames(flatcor::prior_labels()[priors], priors)

quantity_titles <- c(
  partial_r = "partial r of y with x1, given the others",
  r_squared = "R-squared"
)


## ---- Draw from each prior at each k ------------------------------------------
draws_for <- function(prior, k) {
  draws <- flatcor::draw_coefficients_from_prior(
    number_of_draws,
    diag(k),
    prior = prior
  )
  data.frame(
    prior = prior,
    k = k,
    partial_r = attr(draws, "partial_r")[, 1],
    r_squared = attr(draws, "R_squared")
  )
}

all_draws <- do.call(rbind, lapply(priors, function(prior) {
  do.call(rbind, lapply(numbers_of_predictors, function(k) draws_for(prior, k)))
}))


## ---- Long format: one row per draw and quantity --------------------------------
long_draws <- rbind(
  data.frame(all_draws[c("prior", "k")], quantity = "partial_r", value = all_draws$partial_r),
  data.frame(all_draws[c("prior", "k")], quantity = "r_squared", value = all_draws$r_squared)
)
long_draws$prior <- factor(long_draws$prior, levels = priors, labels = prior_titles)
long_draws$quantity <- factor(
  long_draws$quantity,
  levels = names(quantity_titles),
  labels = quantity_titles
)
long_draws$k <- factor(long_draws$k, levels = numbers_of_predictors)


## ---- The figure -----------------------------------------------------------------
figure <- ggplot(long_draws, aes(value, colour = k)) +
  stat_bin(
    aes(y = after_stat(density)),
    geom = "line",
    position = "identity",
    binwidth = 0.05,
    boundary = 0,
    linewidth = 0.8
  ) +
  facet_grid(prior ~ quantity, scales = "free_x", switch = "y") +
  coord_cartesian(ylim = c(0, 3)) +
  scale_colour_manual(values = k_colours, name = "number of predictors k") +
  labs(
    title = "What each default prior keeps flat as predictors are added",
    subtitle = paste0(
      "Keep the partial r flat and R-squared grows with k; ",
      "keep R or R-squared flat and the partial r narrows.\n",
      "Densities from 100,000 prior draws per line, uncorrelated predictors."
    ),
    x = NULL,
    y = NULL
  ) +
  theme_minimal(base_size = 12) +
  theme(
    legend.position = "bottom",
    strip.placement = "outside",
    strip.text.y.left = element_text(angle = 0, hjust = 1, face = "bold"),
    strip.text.x = element_text(face = "bold"),
    panel.spacing = unit(1, "lines"),
    axis.text.y = element_blank(),
    panel.grid.minor = element_blank()
  )

save_figure(figure, "four_priors_what_stays_flat", width = 10, height = 8)
