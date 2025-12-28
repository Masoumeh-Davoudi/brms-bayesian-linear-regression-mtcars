library(brms)

fit_gaussian_1 <- brm(
  mpg ~ wt + hp + am,
  data = mtcars,
  family = gaussian(),
  chains = 4,
  cores = 1
)

summary(fit_gaussian_1)
pp_check(fit_gaussian_1)

png("results/plots/pp_check_gaussian.png", width = 1200, height = 800)
pp_check(fit_gaussian_1)
dev.off()

saveRDS(fit_gaussian_1, "results/models/fit_gaussian_1.rds")

sink("results/summaries/fit_gaussian_1_summary.txt")
print(summary(fit_gaussian_1))
sink()
