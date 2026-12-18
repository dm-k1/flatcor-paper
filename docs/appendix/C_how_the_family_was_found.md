# Appendix C. How the family was found: simulate, derive, check

How the $R^2$ prior of joint flat partial r, Beta($k/2$, 1), was found. Its
relation to other priors is in [appendix B](B_relation_to_other_priors.md).

The approach was to draw whole correlation matrices with no preference,
compute the $R^2$ each one implies, and compare the spread of those values
with the Beta distribution that a short argument predicts.

1. **Make "the correlations, flat, as $k$ grows" well defined.** The $k$
   correlations of $y$ with the predictors cannot be drawn one at a time:
   together with the correlations among the predictors they must form a valid
   correlation matrix, or $R^2$ can exceed 1. The whole matrix of
   $(y, x_1 \ldots x_k)$ is therefore drawn at once, with every valid matrix
   equally likely (LKJ with η = 1). At $k = 1$ this is a flat correlation, the
   starting point of [`1_why_a_choice.md`](../1_why_a_choice.md), section 1.
2. **Draw such matrices.** The LKJ algorithm does not draw the correlations
   directly. It draws **partial correlations** (= the correlation left after
   the earlier variables are taken out), which can be chosen independently
   and always give a valid matrix. Each is a Beta variable on (−1, 1), and they
   are converted back into ordinary correlations by
   `draw_lkj_correlation_matrix()` in
   [`R/motivating_simulation.R`](../../R/motivating_simulation.R) (also used by
   its check M0).
3. **Compute each matrix's population $R^2$.** With $\rho$ the correlations of
   $y$ with the predictors and $\Sigma$ the correlations among the predictors:

   ```r
   r_squared <- rho %*% solve(Sigma, rho)   # population R-squared of y on the x's
   ```

   Thousands of matrices at $k$ = 1, 2 and 5 give the distribution of $R^2$
   that "every correlation matrix equally likely" implies.
4. **Predict the formula, then test it.** $R^2$ builds up one predictor at a
   time:

   $$
   1 - R^2 = (1 - p_1^2)(1 - p_2^2) \cdots (1 - p_k^2),
   $$

   with $p_j$ the partial correlations of step 2: independent Beta variables
   whose parameters increase by ½ at each step. A product of such Betas
   collapses into a single Beta, which predicts $R^2 \sim$ Beta($k/2$, η). For
   η = 1 the simulated $R^2$ matches that Beta to within simulation noise at
   every $k$ of the motivating simulation (check M3). Other values of η
   are not checked for $R^2$.

Each half needs the other: the simulation without the formula gives only
numbers, and the formula without the simulation could hide a slip. The
literal reading "every single correlation flat" was checked in the same way,
with the correlations of an inverse-Wishart with $k + 2$ degrees of freedom
(Barnard et al., 2000), and gives the same Beta($k/2$, 1) by simulation
(`R/make_figures.R`).

This is the $R^2$ prior of joint flat partial r. The share per predictor,
Beta(½, $(k-1)/2$) for every member of the family, is a separate result found
in the same way ([`2_the_four_priors.md`](../2_the_four_priors.md), "The share per predictor").
