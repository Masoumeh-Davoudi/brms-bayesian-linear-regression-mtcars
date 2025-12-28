
fit_gaussian_2 <- brm(
  mpg ~ wt * am + hp,
  data = mtcars
)

summary(fit_gaussian_2)
pp_check(fit_gaussian_2)

png("results/plots/pp_check_gaussian2.png", width = 1200, height = 800)
pp_check(fit_gaussian_2)
dev.off()

ce <- conditional_effects(fit_gaussian_2, effects = "wt:am")
plot(ce, points = TRUE)
saveRDS(fit_gaussian_2, "results/models/fit_gaussian_2.rds")

sink("results/summaries/fit_gaussian_2_summary.txt")
print(summary(fit_gaussian_2))
sink()
