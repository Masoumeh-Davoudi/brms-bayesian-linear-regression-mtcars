pp_check(fit_gaussian_2)
pp_check(fit_gaussian_2, type = "error_scatter_avg")

newdata <- data.frame(
  wt = c(2.5, 3.5),
  hp = mean(mtcars$hp),
  am = factor(c("Automatic", "Manual"),
              levels = levels(mtcars$am))
)

pp <- posterior_predict(fit_gaussian_2, newdata = newdata)
posterior_summary(pp)
