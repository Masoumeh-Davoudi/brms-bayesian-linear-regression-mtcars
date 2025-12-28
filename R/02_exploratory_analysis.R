library(ggplot2)

ggplot(mtcars, aes(wt, mpg, color = am)) +
  geom_point() +
  geom_smooth(method = "lm") +
  theme_minimal()
