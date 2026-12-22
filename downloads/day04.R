# Day 4 · Comparing People and Groups
#
# R help · https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day4/r-day4
# R for Data Science (2e)
# Summarize each group · https://r4ds.hadley.nz/data-transform.html#sec-summarize
# Measure spread · https://r4ds.hadley.nz/numbers.html#spread
# Compare distributions · https://r4ds.hadley.nz/data-visualize.html#a-numerical-and-a-categorical-variable
#
# Can two groups have nearly the same middle and very different spreads?
# An editor proposes the headline “Life expectancy was about the same in Asia and the
# Americas.” You have country estimates from 2007. A single statistic could make the
# headline sound convincing. Your job is to find what it leaves out.
# Start in the WISE project. Work through each block in order. Save your own attempts.


# 09:00–09:15   Two queues at lunch ----
# Predict · Which stand has the lower mean? Which has fewer waits over eight minutes?


# Try · Draw a number line from 0 to 12 and place five marks for each queue on separate
# rows. Calculate both means, both medians and both ranges. Pick a stand and defend your
# decision.
# Write your attempt here.



# 09:15–09:35   Watch an extreme observation move the mean ----
# Predict · Which summary changes by six minutes? Does the median also move?
library(tidyverse)
waits <- tibble(
  original = c(4, 5, 6, 7, 8),
  delayed = c(4, 5, 6, 7, 38)
)
waits |>
  summarise(before = mean(original), after = mean(delayed),
            middle_before = median(original), middle_after = median(delayed))

# Try · Explain each column in the result. Now add `sandwich` as a column with the other
# five waits. Compute its mean, median and width in one row. Decide which number helps
# someone who cannot risk a long delay.
# Write your attempt here.



# 09:35–09:55   Learn to read a histogram ----
# Predict · If you double the bin width, will the number of diamonds change?
nrow(diamonds)
weights <- ggplot(diamonds, aes(x = carat))
weights + geom_histogram(binwidth = 0.1, boundary = 0)
weights + geom_histogram(binwidth = 0.02, boundary = 0)

# Try · Draw a third version with a bin width of 0.2. Find a concentration that survives
# all three choices and one fine detail that becomes hard to see. Tell a partner what a
# tall bar represents.
# Write your attempt here.



# 09:55–10:10   Define who enters the comparison ----
# Predict · Why would filtering only by continent give too many observations?
world <- read_csv("data/global_gapminder.csv", show_col_types = FALSE)
world |> count(year)
sample07 <- world |>
  filter(year == 2007, continent %in% c("Asia", "Americas")) |>
  select(country, continent, life_expectancy, population)
sample07 |> count(continent)
sample07 |> summarise(rows = n(), countries = n_distinct(country),
                       missing = sum(is.na(life_expectancy)))

# Try · Write a sentence defining one row before and after the filter. Rerun just the
# count after changing 2007 to 1952 in a separate pipeline. Keep `sample07` unchanged.
# Write your attempt here.



# 10:10–10:30   Calculate the middle half ----
# Predict · Which group would you expect to have the wider middle half? State your guess
# before reading the table.
by_region <- sample07 |>
  group_by(continent) |>
  summarise(countries = n(), average = mean(life_expectancy),
            q1 = quantile(life_expectancy, 0.25),
            middle = median(life_expectancy),
            q3 = quantile(life_expectancy, 0.75),
            spread = IQR(life_expectancy), .groups = "drop")
by_region

# Try · Calculate Q3 minus Q1 for each group on paper and verify the result against
# `spread`. Report the median difference and the mean difference in the same direction.
# Keep full precision until the last step.
# Write your attempt here.



# 10:40–11:05   Read a boxplot from the inside out ----
# Predict · Which box should be taller? Do you expect the boxes to overlap?
country_plot <- ggplot(sample07, aes(x = continent, y = life_expectancy)) +
  geom_boxplot(width = 0.45, outlier.shape = NA) +
  geom_point(position = position_jitter(width = 0.12, height = 0, seed = 4),
             alpha = 0.65, colour = "steelblue") +
  labs(x = NULL, y = "Life expectancy at birth (years)")
country_plot

# Try · Sketch the expected two boxes from your table before running the code. Identify
# the median, quartiles and one low observation. Draw a version with the boxplot alone.
# Explain what a reader loses when the points disappear.
# Write your attempt here.



# 11:05–11:25   Investigate a flagged country ----
# Predict · How many rows should the joined table have? Would a low value alone justify
# deletion?
checked <- sample07 |>
  left_join(by_region, by = "continent") |>
  mutate(low = q1 - 1.5 * spread, high = q3 + 1.5 * spread,
         flagged = life_expectancy < low | life_expectancy > high)
checked |> summarise(rows = n(), missing_bounds = sum(is.na(low)))
checked |> filter(flagged) |> select(country, life_expectancy, low, high)

# Try · Compute the lower fence for one region by hand. Write a note explaining how you
# would check a flagged value against its source. Preserve the country rows in the main
# analysis.
# Write your attempt here.



# 11:25–11:45   Test how much your claim depends on two rows ----
# Predict · Will the median gap grow beyond a year if both flagged rows are set aside?


# Try · From a blank line, filter `checked` to unflagged rows, group by continent and
# compute the count, median and mean. Compare both gaps with the full sample. Identify a
# reason the 2007 estimates may poorly describe current conditions.
# Write your attempt here.



# 11:45–12:10   Choose a headline for the full sample ----
# Predict · If a reader can remember only one fact, should it be the median gap or the
# difference in spread?


# Try · Build your own chart from `sample07`. Show the spread and the centre, give the
# year and group sizes and write a claim in the title. Include the source. Save a PNG.
# Have another student check your label against the summary table without seeing your
# written conclusion.
# Write your attempt here.



# 12:10–12:30   Revisit the editor’s headline ----
# Predict · Could the result support a claim about the experience of every person living
# in either region?


# Try · Read your claim aloud to a partner. Have the partner challenge one word and
# propose an alternative explanation. Rewrite the claim with the comparison and its
# scope. Restart R and reproduce the final chart before handing it in.
# Write your attempt here.



# Stretch · Compare `weighted.mean(life_expectancy, population)` with the ordinary mean
# within each region. Explain why an average of national life expectancies weighted by
# population should not be presented as a pooled life table.
# Submit · One comparison chart, one numerical comparison and one carefully qualified
# conclusion. Keep the R script and a short record of the sensitivity check so a partner
# can reproduce the figures.
# Exit · Two groups have identical medians and IQRs. Must they have the same minimum?
# Explain using two five-value lists.
