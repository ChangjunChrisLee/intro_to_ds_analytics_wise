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
# independently and verify one number yourself.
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
# Game A has 90 positive reviews out of 100, and B has 800 out of 1,000.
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


if (exists("shares")) {
  check("Front-wheel share is about 24.5", round(max(shares$share), 1) == 24.5)
}

# Advanced 2. Sort the boxes. Draw `hwy` for each `class` again, with the lowest
# median at one end and the highest at the other. Which class is lowest?
# Check yourself. Pickup is lowest with a median of 17. Compact and midsize share
# the top with 27.




# 09:35–09:55   Live demonstration · Compact cars and SUVs ----
# Follow these blocks or open Day06_Live_Demo.R. Both use the same example.
# 09:35-09:40 | Turn a claim into a question ----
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

# 09:40-09:45 | Calculate the two typical values and their gap ----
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

# 09:45-09:50 | Draw the distribution and save the figure ----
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

# 09:50-09:55 | Trace one number and revise the claim ----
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


# 09:55–10:10   Inspect the case file ----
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


# 10:10–10:25   Timed investigation I · Commit to a question ----
# Start a new detective.R alongside WISE.Rproj. Work independently for 90 minutes,
# pausing for the break. Read data/games_steam.csv. Compare games released before
# 2016 with those from 2016 onward. Pick Route A (positive percentage per game) or B
# (reviews per game). Explain which statistic best describes a typical game. Save a
# draft by 11:50.
# Vote · Could the game with the largest review volume reverse a mean comparison?
# Would the same change affect a median as strongly?


# Your turn
# 1. Choose a route. Route A compares positive share. Route B compares the number of
# reviews.
# 2. Write your question in one sentence.
# 3. Sketch the chart you hope to make.
# 4. Write your rule for keeping a game.




# 10:25–10:50   Timed investigation II · Audit the table ----
# Vote · Where does a 2016 title belong? How should a missing release year affect
# your denominator?


# Your turn
# 1. Count the rows, the different IDs and the missing years.
# 2. Check that positive and negative reviews add up to the total.
# 3. Make a new table with a column for the release period.
# 4. Write one comment that says which games you kept.
# Check yourself. Your two periods should add up to 199 games.




# 10:50–11:00   Break ----
# Save your work. The investigation clock pauses for ten minutes.


# 11:00–11:30   Timed investigation III · Build the evidence ----
# Save chart.png. Use percentage points for the difference between percentages and
# reviews for the difference between counts.
# Vote · Which values would disappear if you plotted only two bars for group means?


# Your turn
# 1. Summarise each period. Include the number of games.
# 2. Draw a chart from the games themselves, so the spread is visible.
# 3. Add a title, units and the source.
# 4. Save it with `ggsave()`.




# 11:30–11:50   Timed investigation IV · Explain the result ----
# Vote · Which verb in your draft implies a causal effect?


# Your turn
# 1. Write the result with both groups, the direction and the size of the gap.
# 2. Add one limit.
# 3. Restart R and run your file from the top. Fix the first error only, then run
# again.
# Save your draft by 11:50.

# 11:50–12:00   Check one number independently ----
# Choose one number from your story. Use the original data and a different route to
# recalculate it, such as filtering to one period first. Compare both values. Record
# the number, the method and whether they agree. If they differ, check your groups,
# missing values and units before revising.


# 12:00–12:25   Revise and rerun ----
# Compare the chart with the numbers. Record one change to the wording or chart, or
# explain why you kept it. Give your data source and inclusion rule. Restart R and
# run detective.R in WISE.Rproj. Check that it prints both group sizes and
# statistics plus the gap, then creates a fresh chart.png. Open the exported image
# and your final story.pdf.


# Use WISE_Day06_Story_Template.docx or the same layout. Your one-page English story
# needs a headline, a question, the chart, both group sizes and results, and the
# source and sample decisions. In three or four sentences explain your statistic,
# the direction and size of the gap and one limitation. Include your number check
# and revision. Name any AI tool, its role and one result you verified in R, or
# write "No AI used."

# Level up. Move the cut-off from 2016 to 2015 and run your summary again. Does the
# direction stay the same?



# Advanced 1. Do games with more reviews also have happier reviewers? Put all 200
# games on one chart, with the number of reviews across and the positive share up.
# Check yourself. With log10 of the review count, r is about 0.22.



# Advanced 2. A leaderboard for the million club. Keep only games with at least one
# million reviews. Rank them by positive share. How many games are there, and who
# wins?
# Check yourself. You should get 11 games, with Terraria first at about 97.5%.


if (exists("million_club")) {
  check("11 games in the million club", nrow(million_club) == 11)
}

# 12:25–12:30   Check your files and review the upload steps ----
# Upload one StudentID_D6.zip by 11:59 p.m. KST on Saturday, 2 January 2027.
# Sign in with Google and open the Day 6 form.
# https://docs.google.com/forms/d/e/1FAIpQLSe_ORmTDQhQvb_tpi812ni0D2f9EveHUpX8jjSwZZmPd0d2DA/viewform
# Replace StudentID with your ID. Include only story.pdf, chart.png and detective.R.
# Attach one ZIP. Click Submit and wait for confirmation.
# Leave out the CSV and the car demonstration.


# Exit · An editor claims that an earlier launch causes a game to get more reviews.
# What evidence would distinguish launch timing from time available to accumulate
# reviews?
