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
# Hints and answers are on the lesson page.

# Self-check. It prints OK or Not yet. Nothing is recorded or sent.
check <- function(label, ok) {
  passed <- tryCatch(isTRUE(ok), error = function(e) FALSE)
  message(if (passed) "OK       " else "Not yet  ", label)
}


# 09:00–09:15   Which game would you recommend? ----
# Your turn
# 1. Put both games together. What share of all 1,100 reviews is positive?
# 2. Now take the average of the two percentages. Why is it different?
# Check yourself. You should get 80.9% and 85%.




# 09:15–09:35   Rehearse on a different dataset ----
# Vote · If you change the grouping variable from drive system to vehicle class,
# which lines must change together?
library(tidyverse)
cars <- ggplot2::mpg
cars |>
  group_by(drv) |>
  summarise(rows = n(), middle = median(hwy), .groups = "drop")

ggplot(cars, aes(x = drv, y = hwy)) +
  geom_boxplot() +
  labs(x = "Drive system", y = "Highway miles per gallon")

# Your turn
# 1. Run the example with `drv`.
# 2. Change the summary and the chart to compare `class`. Fix the axis label too.
# 3. Match one median in the table to its line in the chart.
# Check yourself. You should get seven groups. The medians for compact and midsize
# are both 27.




# Level up. Three medians are in the table. What does the boxplot show that they
# can’t?



# Advanced 1. A second way to be “better”. For each `drv`, find the share of cars
# that reach at least 30 miles per gallon on the highway. Does the best group
# change?
# Check yourself. Front-wheel drive has about 24.5%. The other two groups have 0%.


check("Front-wheel share is about 24.5", round(max(shares$share), 1) == 24.5)

# Advanced 2. Sort the boxes. Draw `hwy` for each `class` again, with the lowest
# median at one end and the highest at the other. Which class is lowest?
# Check yourself. Pickup is lowest with a median of 17. Compact and midsize share
# the top with 27.




# 09:35–09:50   Inspect the case file ----
# Vote · Which variable would you count to check that games are represented once?
games <- read_csv("data/games_steam.csv", show_col_types = FALSE)
glimpse(games)
games |>
  arrange(desc(review_count)) |>
  select(app_id, game_title, review_count, positive_pct) |>
  slice_head(n = 2)

# Your turn
# 1. Find the two games with the most reviews. Which one has the higher positive
# share?
# 2. Read the column names. Write down the ones you might need.
# 3. One release year is missing. Which question does that hurt?
# Check yourself. You should see 200 games. Counter-Strike 2 has 86.7% positive
# reviews and PUBG has 59.4%.



check("200 games", nrow(games) == 200)


# 09:50–10:05   Timed investigation I · Commit to a question ----
# Vote · Could the game with the largest review volume reverse a mean comparison?
# Would the same change affect a median as strongly?


# Your turn
# 1. Choose a route. Route A compares positive share. Route B compares the number of
# reviews.
# 2. Write your question in one sentence.
# 3. Sketch the chart you hope to make.
# 4. Write your rule for keeping a game.




# 10:05–10:30   Timed investigation II · Audit the table ----
# Vote · Where does a 2016 title belong? How should a missing release year affect
# your denominator?


# Your turn
# 1. Count the rows, the different IDs and the missing years.
# 2. Check that positive and negative reviews add up to the total.
# 3. Make a new table with a column for the release period.
# 4. Write one comment that says which games you kept.
# Check yourself. Your two periods should add up to 199 games.




# 10:40–11:10   Timed investigation III · Build the evidence ----
# Vote · Which values would disappear if you plotted only two bars for group means?


# Your turn
# 1. Summarise each period. Include the number of games.
# 2. Draw a chart from the games themselves, so the spread is visible.
# 3. Add a title, units and the source.
# 4. Save it with `ggsave()`.




# 11:10–11:30   Timed investigation IV · Explain the result ----
# Vote · Which verb in your draft implies a causal effect?


# Your turn
# 1. Write the result with both groups, the direction and the size of the gap.
# 2. Add one limit.
# 3. Restart R and run your file from the top. Fix the first error only, then run
# again.




# 11:30–11:50   Peer critique · Try to disprove the headline ----
# Vote · Could a reader tell whether each game or each review has equal weight?


# Your turn
# 1. Show your partner only the chart and the caption. Listen without explaining.
# 2. Your partner says what they learned and traces one number to your code.
# 3. Write down one comment you will act on. Swap roles.




# 11:50–12:30   Revise, verify and hand in ----
# Vote · What would a reader need to reproduce your comparison six months from now?


# Your turn
# 1. Fix one thing your partner found.
# 2. Restart R and run the whole file once more.
# 3. Open the saved chart. Is it the new version?
# 4. Go through the hand-in list below.




# Level up. Move the cut-off from 2016 to 2015 and run your summary again. Does the
# direction stay the same?



# Advanced 1. Do games with more reviews also have happier reviewers? Put all 200
# games on one chart, with the number of reviews across and the positive share up.
# Check yourself. With log10 of the review count, r is about 0.22.



# Advanced 2. A leaderboard for the million club. Keep only games with at least one
# million reviews. Rank them by positive share. How many games are there, and who
# wins?
# Check yourself. You should get 11 games, with Terraria first at about 97.5%.


check("11 games in the million club", nrow(million_club) == 11)


# Hand in · chart PNG, short story, R script, source and which games you kept, one
# partner comment with your change and any AI help.
# Exit · An editor claims that an earlier launch causes a game to get more reviews. What
# evidence would you need to distinguish launch timing from time available to accumulate
# reviews?
