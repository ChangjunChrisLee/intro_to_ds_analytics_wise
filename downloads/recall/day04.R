# Day 4 · Same middle. Same story? · Recall practice
# Try this after class with the lesson closed. Files: data/global_gapminder.csv

library(tidyverse)
world <- read_csv("data/global_gapminder.csv", show_col_types = FALSE)

# 1 For Asia and the Americas in 1952, find the median and IQR of life expectancy. ----
# You should have 58 countries and medians 9.9 years apart.



# 2 Draw a box plot with one point per country for the same rows. ----
# Afghanistan should be lowest at 28.8 years.



# 3 Compare Africa and Europe in 2007 with one chart and one sentence. ----
# You should have 82 countries and medians of 52.9 and 78.6.



# 4 Write two lists with the same median and IQR but different lowest values. ----



# Keep your script and chart for Day 6. No separate upload.
# Optional · Compare the 2007 median gap with and without Afghanistan and Haiti.
