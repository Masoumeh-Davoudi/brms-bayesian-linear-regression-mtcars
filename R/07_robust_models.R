
fit_student <- brm(
  mpg ~ wt * am + hp,
  data = mtcars,
  family = student(),
  control = list(adapt_delta = 0.95)
)

saveRDS(fit_student, "results/models/fit_student.rds")

sink("results/summaries/fit_student_summary.txt")
print(summary(fit_student))
sink()

fit_skew <- brm(
  mpg ~ wt * am + hp,
  data = mtcars,
  family = skew_normal(),
  control = list(adapt_delta = 0.95)
)
saveRDS(fit_skew, "results/models/fit_skew.rds")

sink("results/summaries/fit_skew_summary.txt")
print(summary(fit_skew))
sink()

summary(fit_student)
summary(fit_skew)

pp_check(fit_student)

png("results/plots/pp_check_fit_student.png", width = 1200, height = 800)
pp_check(fit_student)
dev.off()

pp_check(fit_skew)

png("results/plots/pp_check_fit_skew.png", width = 1200, height = 800)
pp_check(fit_skew)
dev.off()

