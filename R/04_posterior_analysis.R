library(posterior)
library(bayesplot)
library(magrittr)

draws <- as_draws_df(fit_gaussian_1) %>%
  mutate_variables(
    sigma2 = sigma^2
  )

mcmc_plot(fit_gaussian_1, type = "trace")
mcmc_plot(fit_gaussian_1, type = "hist")
mcmc_plot(fit_gaussian_1, type = "dens")

mcmc_hist(draws, "sigma2", bins = 30)
