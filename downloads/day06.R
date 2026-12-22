# Day 6 · Data Detective Challenge
#
# R help · https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day6/r-day6
# R for Data Science (2e)
# Filter rows · https://r4ds.hadley.nz/data-transform.html#filter
# Choose a typical value · https://r4ds.hadley.nz/numbers.html#center
# Save a plot · https://r4ds.hadley.nz/data-visualize.html#sec-ggsave
#
# Which games have the stronger review record, releases before 2016 or those from 2016
# onward?
# Your campus games club wants a recommendation for its newsletter. One editor counts
# reviews, another compares the share of positive reviews. They have one page for a
# chart and an honest explanation. Today you will choose a question, build an argument
# independently and let a partner try to break it.
# This is the Individual Visual Data Story, worth 30% of the course. Keep your own
# script and wording. The worked example uses cars so you can make your own decisions
# about games.
# Start in the WISE project. Work through each block in order. Save your own attempts.


# 09:00–09:15   Separate volume from approval ----
# Predict · Which game leads on total reviews? Which leads on positive share?


# Try · Calculate both percentages. Pool the two games, divide total positives by total
# reviews, and compare that answer with the average of the two game percentages. Write
# down whose experience each number summarizes.
# Write your attempt here.



# 09:15–09:35   Rehearse on a different dataset ----
# Predict · If you change the grouping variable from drive system to vehicle class,
# which lines must change together?
library(tidyverse)
cars <- ggplot2::mpg
cars |>
  group_by(drv) |>
  summarise(rows = n(), middle = median(hwy), .groups = "drop")

ggplot(cars, aes(x = drv, y = hwy)) +
  geom_boxplot() +
  labs(x = "Drive system", y = "Highway miles per gallon")

# Try · Run the example. Change both the summary and chart to compare `class`. Match one
# printed median to its line in the plot. Update the horizontal label. Close the example
# before the timed investigation.
# Write your attempt here.



# 09:35–09:50   Inspect the case file ----
# Predict · Which variable would you count to check that games are represented once?
games <- read_csv("data/games_steam.csv", show_col_types = FALSE)
glimpse(games)
games |>
  arrange(desc(review_count)) |>
  select(app_id, game_title, review_count, positive_pct) |>
  slice_head(n = 2)

# Try · Locate the two largest review counts and compare their positive shares. Make a
# private list of fields needed for one question below. Explain why blank release years
# might matter for one comparison and be irrelevant to another.
# Write your attempt here.



# 09:50–10:05   Timed investigation I · Commit to a question ----
# Predict · Could the game with the largest review volume reverse a mean comparison?
# Would the same change affect a median as strongly?


# Try · Spend five minutes writing a question with a sample, group and measured
# quantity. Sketch one possible chart. Spend the remaining time drafting a rule for
# keeping rows and a result that would challenge your expectation.
# Write your attempt here.



# 10:05–10:30   Timed investigation II · Audit the table ----
# Predict · Where does a 2016 title belong? How should a missing release year affect
# your denominator?


# Try · Use a blank section of the script. Produce one audit table, one analysis table
# and an inclusion note. Check that the two groups together account for every retained
# title.
# Write your attempt here.



# 10:40–11:10   Timed investigation III · Build the evidence ----
# Predict · Which values would disappear if you plotted only two bars for group means?


# Try · Write the summary from memory, check it and draw the chart. Add an informative
# title and source. Save a named plot with `ggsave()`. Use the final five minutes to
# verify that the label names the statistic actually calculated.
# Write your attempt here.



# 11:10–11:30   Timed investigation IV · Explain the result ----
# Predict · Which verb in your draft implies a causal effect?


# Try · Write the caption and a limitation. Close your script, restart R, reopen the
# project and run your own file from the beginning. Record the first error, if any, and
# its fix. Save your independent draft before peer feedback.
# Write your attempt here.



# 11:30–11:50   Peer critique · Try to disprove the headline ----
# Predict · Could a reader tell whether each game or each review has equal weight?


# Try · Take ten minutes per author. State the claim you heard, trace one value to code
# and ask one question about exclusions or scope. Record the exact feedback and your
# planned response.
# Write your attempt here.



# 11:50–12:30   Revise, verify and hand in ----
# Predict · What would a reader need to reproduce your comparison six months from now?


# Try · Spend ten minutes comparing the claim to your original sketch, ten on revisions
# and fifteen on a final rerun. Revise individually, rerun the full file and open the
# exported chart. Make a short source and AI-use note. Reserve five minutes for
# submission and the exit question.
# Write your attempt here.



# Stretch · Change only the cutoff to before 2015 versus 2015 onward. Repeat the summary
# for both outcomes. Do the directions of the median differences survive? Report both
# cutoffs even if one contradicts your first headline.
# Submit · Individual Visual Data Story (30%). Hand in your chart and short narrative,
# the R script that reproduces them, your source and cleaning decisions, one peer
# comment and your response, and a disclosure of any AI assistance. Include the
# question, a numerical comparison and one limitation.
# Exit · An editor claims that an earlier launch causes a game to get more reviews. What
# evidence would you need to distinguish launch timing from time available to accumulate
# reviews?
