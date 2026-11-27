# flatcor-paper

The paper side of [flatcor](https://github.com/dm-k1/flatcor): the argument for
what a default prior should keep flat, the four priors and their derivations,
and the motivating simulation. For the overview of the whole project, see
[Objective-bayes](https://github.com/dm-k1/Objective-bayes).

## Reading order

| | Document | Where | What it is |
|---|---|---|---|
| 1 | [`docs/1_why_a_choice.md`](docs/1_why_a_choice.md) | here | **Why a choice is needed**: what adding predictors does to valid correlation matrices, and the intuitive choices of what stays flat (four candidates) |
| 2 | [`docs/2_the_four_priors.md`](docs/2_the_four_priors.md) | here | **The four priors**: the family $R^2 \sim$ Beta($a$, 1) (three of them), independent flat partial r, what each keeps flat and expects, what the package computes |
| 3 | [the validation](https://github.com/dm-k1/flatcor-simulation-studies) | flatcor-simulation-studies | **Does each prior work?** Six studies, and what each tests |
| A | [`docs/appendix/A_derivations.md`](docs/appendix/A_derivations.md) | here | The derivations: the density, the Stan model, the Bayes factors, the default-prior criteria |
| B | [`docs/appendix/B_relation_to_other_priors.md`](docs/appendix/B_relation_to_other_priors.md) | here | How the four relate to JZS, `stan_lm`, R2-D2 and other priors; what is new here and what is not |
| | [`docs/reading_list.md`](docs/reading_list.md) | here | What to read, and why |

The paper itself is still to be written: the results of the validation and the
recommendation.

## Figure scripts

| Script | What it makes |
|---|---|
| `R/motivating_simulation.R`, `R/helpers.R` | The motivating simulation (random correlation matrices; no Stan needed) |
| `R/make_figures.R` | Figures 1 and 2 of part 1, and the checks printed for part 1 and appendix B |
| `R/make_figures_from_validation.R` | Figures 3-6 of part 2 and appendix A, and their checks (temporary name, to be merged with `make_figures.R`) |

The figures go to `docs/figures/`. The scripts need
[flatcor](https://github.com/dm-k1/flatcor)
(`remotes::install_github("dm-k1/flatcor")`) and ggplot2, patchwork; run them
from this folder (`Rscript R/motivating_simulation.R`).

## Author

D.M. Kloppenburg, University of Amsterdam.

## License

MIT (`LICENSE.md`).
