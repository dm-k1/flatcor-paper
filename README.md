# flatcor-paper

The paper side of [flatcor](https://github.com/dm-k1/flatcor): the argument for
what a default prior should keep flat, the four priors and their derivations,
and the motivating simulation. For the overview of the whole project, see
[Objective-bayes](https://github.com/dm-k1/Objective-bayes).

**Status:** the argument, the four priors and the derivations are written. The
validation has run for three of the four priors; independent flat partial r
waits for the next full run. The recommendation is provisional, and the paper
itself is still to be written.

## Reading order

| | Document | Where | What it is |
|---|---|---|---|
| 1 | [`docs/1_why_a_choice.md`](docs/1_why_a_choice.md) | here | **Why a choice is needed**: what adding predictors does to valid correlation matrices, and the intuitive choices of what stays flat (four candidates) |
| 2 | [`docs/2_the_four_priors.md`](docs/2_the_four_priors.md) | here | **The four priors**: the family $R^2 \sim$ Beta($a$, 1) (three of them), independent flat partial r, what each keeps flat and expects, what the package computes |
| 3 | [the validation](https://github.com/dm-k1/flatcor-simulation-studies) | flatcor-simulation-studies | **Does each prior work?** Six studies, and what each tests |
| A | [`docs/appendix/A_derivations.md`](docs/appendix/A_derivations.md) | here | The derivations: the density, the Stan model, the Bayes factors, the default-prior criteria |
| B | [`docs/appendix/B_relation_to_other_priors.md`](docs/appendix/B_relation_to_other_priors.md) | here | How the four relate to JZS, `stan_lm`, R2-D2 and other priors; what is new here and what is not |
| C | [`docs/appendix/C_how_the_family_was_found.md`](docs/appendix/C_how_the_family_was_found.md) | here | How the $R^2$ prior of joint flat partial r was found: simulate, derive, check |

## Figure scripts

| Script | What it makes |
|---|---|
| `R/motivating_simulation.R`, `R/helpers.R` | The motivating simulation (random correlation matrices; no Stan needed) |
| `R/make_figures.R` | The other figures of parts 1 and 2 and appendix A, and the checks printed for the documents |
| `R/readme_figure.R` | What each of the four priors keeps flat as predictors are added (takes several minutes) |

The figures go to `docs/figures/`. The scripts need
[flatcor](https://github.com/dm-k1/flatcor)
(`remotes::install_github("dm-k1/flatcor")`) and ggplot2, patchwork; run them
from this folder (`Rscript R/motivating_simulation.R`).

## Citing

Cite this repository with the entry in [`CITATION.cff`](CITATION.cff) (GitHub:
"Cite this repository").

## Author

D.M. Kloppenburg, University of Amsterdam.

## License

MIT (`LICENSE.md`).
