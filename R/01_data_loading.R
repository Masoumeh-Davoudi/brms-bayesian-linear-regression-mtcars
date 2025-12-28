library(dplyr)

mtcars <- read.csv("data/mtcars.csv")

mtcars <- mtcars %>%
  mutate(
    am = factor(am, labels = c("Automatic", "Manual")),
    cyl = factor(cyl)
  )

head(mtcars)
summary(mtcars)
