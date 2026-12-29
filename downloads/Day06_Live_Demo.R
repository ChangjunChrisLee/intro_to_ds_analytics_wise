# WISE Day 6 | Live demonstration | 20 minutes
# Run one block at a time in RStudio. No download is needed for the data.
# Read the questions silently. Make a prediction before each run.

# 09:35-09:39 | Turn a claim into a question ----
# Draft claim: "Every compact car gets better highway mileage than every SUV."
# What would it take to justify the word "every"?
# Question: In these records, how do the two classes compare in median
# highway miles per US gallon? Each row represents a vehicle configuration.
library(tidyverse)
cars <- ggplot2::mpg

# Look at the labels first. R uses "suv" in this table.
cars |> count(class)
cars |> summarise(rows = n(), missing_class = sum(is.na(class)),
                 missing_hwy = sum(is.na(hwy)))

# Keep the two classes we are comparing. %in% means "one of these".
chosen <- cars |>
  filter(class %in% c("compact", "suv")) |>
  drop_na(hwy)
nrow(chosen)

# 09:39-09:42 | Calculate the two typical values and their gap ----
# A few high highway ratings can pull the mean up. We want the middle.
by_class <- chosen |>
  group_by(class) |>
  summarise(n_cars = n(), median_mpg = median(hwy), .groups = "drop")
print(by_class)

# pull() takes the numbers out of one column. Use labels to pick the rows.
compact_mpg <- by_class |> filter(class == "compact") |> pull(median_mpg)
suv_mpg <- by_class |> filter(class == "suv") |> pull(median_mpg)
gap_mpg <- compact_mpg - suv_mpg
print(gap_mpg)

# 09:42-09:45 | Draw the distribution and save the figure ----
# Use the individual rows in chosen. A two-row table of medians loses the spread.
p <- ggplot(chosen, aes(x = class, y = hwy)) +
  geom_boxplot(fill = "#B7E1D4", colour = "#143D39", width = 0.50) +
  scale_x_discrete(labels = c(compact = "Compact", suv = "SUV")) +
  labs(
    title = "Compact cars have the higher median in this sample",
    x = NULL, y = "Highway miles per US gallon",
    caption = "Source: ggplot2::mpg | 1999 and 2008 vehicle configurations"
  ) +
  theme_minimal(base_size = 14)
print(p)
ggsave("demo_cars.png", plot = p, width = 9, height = 5, dpi = 160, bg = "white")

# 09:45-09:49 | Trace one number and revise the claim ----
# Go back to the original table. Can we reproduce the SUV median directly?
suv_check <- cars |>
  filter(class == "suv") |>
  summarise(low = min(hwy), middle = median(hwy), high = max(hwy))
print(suv_check)
print(suv_check$middle == suv_mpg)

# Compare one extreme from each class. Can "every" still be true?
chosen |>
  group_by(class) |>
  summarise(low = min(hwy), high = max(hwy), .groups = "drop") |>
  print()

# Self-check: the SUV median matches. The highest SUV rating (27) exceeds
# the lowest compact rating (23), so I removed "every" from my headline.
# Revised claim: Among these 109 configurations, median highway fuel economy
# was 27 mpg for 47 compacts and 17.5 mpg for 62 SUVs, a gap of 9.5 mpg.
# Limit: These models come from 1999 and 2008. The pattern may differ today.

# 09:49–09:55   Turn the same analysis into a Quarto report ----
# Open demo_cars.qmd in RStudio. Render runs the R chunks and inserts calculated
# values into the prose. Inspect the chart and the median gap in the HTML.
# Change only comparison <- "suv" to comparison <- "midsize" and render again.
# The second group changes from 62 SUVs to 41 midsize cars. The gap changes
# from 9.5 mpg to 0 mpg. Reread the headline and revise the words yourself.
# The demo is practice. Keep it out of your assignment ZIP.
# https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day6/q6-quarto
