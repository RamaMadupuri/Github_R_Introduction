#Basic Functions 

log(10)
mean(1:5)
mean(c(1, 2, 3, 4))
c("apple", "pear")
print("Hello World")
paste("Hello", "World", sep = "-")

packageLoad <-
  function(x) {
    for (i in 1:length(x)) {
      if (!x[i] %in% installed.packages()) {
        install.packages(x[i])
      }
      library(x[i], character.only = TRUE)
    }
  }

# create a string of package names
packages <- c('tidyverse',
              'palmerpenguins',
              'sf',
              'terra',
              'tmap',
              'rmarkdown',
              'tigris',
              'elevatr',
              'rgdal')

packageLoad(packages)
