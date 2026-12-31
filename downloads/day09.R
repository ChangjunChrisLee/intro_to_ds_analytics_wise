# Day 9 · AI-Assisted and Responsible Data Analysis
#
# R help · https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day9/r-day9
# R for Data Science (2e)
# Check numerical comparisons · https://r4ds.hadley.nz/logicals.html#sec-fp-comparison
# Inspect missing values · https://r4ds.hadley.nz/logicals.html#is.na
# Check group sizes · https://r4ds.hadley.nz/data-transform.html#sec-sample-size
#
# Monday, 4 January 2027 · Live class. Audit the simulated AI response using Seoul
# bike data. Bring your individual candidate for the team approval discussion in the
# last hour. At 10:40 use day09_clusters.R, also included below.
# Simulated reply to audit · “Seoul averaged 704.6 rentals per operating hour. The
# 295 zero hours show that nobody wanted bikes. Stations near universities were
# busiest. The 18:00 peak proves students commute home then.”
# Can a correct calculation support a misleading AI answer?
# We use an instructor-written simulation of an AI response. Everyone audits the same
# claims. You can finish without an AI account or uploading any data. The question is
# how many rentals Seoul recorded per hour while the system was operating.
# Start in the WISE project. Work through each block in order. Save your own attempts.
# Hints and answers are on the lesson page.

# Self-check. It prints OK or Not yet. Nothing is recorded or sent.
check <- function(label, ok) {
  passed <- tryCatch(isTRUE(ok), error = function(e) FALSE)
  message(if (passed) "OK       " else "Not yet  ", label)
}


# How many of these four sentences would you publish? ----
# Your turn
# 1. For each sentence, name the column you would need.
# 2. Give each one a first verdict. Can test, can’t test, or partly.




# Audit 1 lab · Check the available evidence ----
# Vote · Would `is.na()` tell you whether a proposed column exists?
library(tidyverse)
bike <- read_csv("data/travel_seoul_bikes.csv", show_col_types = FALSE)
names(bike)
c("hour", "station_id", "bike_count", "functioning_day") %in% names(bike)

# Your turn
# 1. Run the check. Which of the four columns doesn’t exist?
# 2. Test three more names, `age`, `trip_purpose` and `date`.
# 3. Find the first and last date in the file.
# Check yourself. Only `date` exists. The file runs from 1 December 2017 to 30
# November 2018.




# Level up. The AI could have written “stations near rivers” instead. How would you
# know it was invented?



# Advanced 1. Make your script refuse invented columns. Write a check that stops
# with an error if a column you need is missing. Test it with `station_id`.
# Check yourself. The first check is silent. The second one, with `station_id`,
# stops with an error.


check("All needed columns exist", all(needed %in% names(bike)))

# Advanced 2. Is the file complete? A year of hourly data should have the same
# number of rows for every date. Check it without looking at 8,760 rows.
# Check yourself. You should see one line, 24 rows for each of 365 days.


check("365 complete days", nrow(per_day) == 365 && all(per_day$rows == 24))


# Audit 2 · Reproduce before repairing ----
# Vote · For the counts 0, 3 and 9, what happens when the zero represents a
# closure?
all_hours <- bike |>
  summarise(hours = n(), missing = sum(is.na(bike_count)),
            rentals = sum(bike_count), average = mean(bike_count))
print(all_hours, width = Inf)
round(all_hours$average, 4)

# Your turn
# 1. For 0, 3 and 9, find the mean of all three hours. Then find the mean of the two
# open hours.
# 2. Reproduce the AI’s 704.6 in R.
# 3. Say exactly which hours that number includes.
# Check yourself. You should get 4 and 6. The AI’s number is 704.6021 across all
# 8,760 hours.



check("Reproduced the AI number", round(all_hours$average, 1) == 704.6)


# Audit 2 lab · Find the missing condition ----
# Vote · A new row has a true service flag and zero rentals. Should it enter an
# operating-hour average?
bike |>
  mutate(zero = bike_count == 0) |>
  count(functioning_day, zero)

# Your turn
# 1. Keep only the operating hours in a new table called `operating`.
# 2. Find the number of hours, the total and the mean.
# 3. Which of the three stayed the same? Why?
# Check yourself. You should have 8,465 hours, the same 6,172,314 rentals, and a
# mean of about 729.2.



check("8,465 operating hours", nrow(operating) == 8465)
check("Mean is about 729.2", round(mean(operating$bike_count), 1) == 729.2)


# Audit 3 · Verify by a second route ----
# Vote · What assumption would fail if a closed hour had a positive rental count?
operating <- bike |> filter(functioning_day)
direct <- mean(operating$bike_count)
closed <- sum(!bike$functioning_day)
reconstructed <- sum(bike$bike_count) / (nrow(bike) - closed)
stopifnot(near(direct, reconstructed))
round(c(direct, reconstructed), 4)

# Your turn
# 1. Run the second route. Do the two answers match?
# 2. How much did the correct average change?
# 3. Write one sentence that reports both numbers.
# Check yourself. Both routes give 729.157. The difference is about 24.6 rentals per
# hour.




# Level up. The average went up by 24.6. Did Seoul rent more bikes?



# Advanced 1. Where did the mistake hurt most? For each season, find the AI’s way of
# averaging and the correct one. In which season is the gap largest?
# Check yourself. Autumn has the largest gap, about 105 rentals per hour.


check("Autumn has the largest gap", by_season$season[which.max(by_season$gap)] == "Autumn")

# Advanced 2. What kind of days were closed? 295 closed hours is an odd number. If
# only whole days had closed, it would divide by 24. Find out what happened.
# Check yourself. Twelve days were closed all day. One day was closed for only 7
# hours.


check("13 dates with closed hours", nrow(closed_days) == 13)


# Audit 3 lab · Debug a convincing peak ----
# Vote · Can a high average at 18:00 establish who took the trips?
operating |>
  group_by(hour) |>
  summarise(total = sum(bike_count), .groups = "drop") |>
  arrange(desc(total)) |>
  slice_head(n = 3)

# Your turn
# 1. Run the AI’s version. It ranks total rentals.
# 2. Now rank the mean per hour. Include how many days each hour has.
# 3. Which part of the 18:00 sentence survives? Which part goes?
# Check yourself. 18:00 is still first, with a mean of about 1,554 across 353 days.




# Audit 4 · Ask for help without sharing records ----
# Vote · Could an assistant explain the problem using three invented rows?
toy <- tibble(open = c(FALSE, TRUE, TRUE), rentals = c(0, 3, 9))
toy |> filter(open) |> summarise(average = mean(rentals))

# Your turn
# 1. Write a prompt that asks why a mean is wrong. Use only the three made-up rows.
# 2. Add an open hour with zero rentals. What is the mean now?
# 3. Name one thing in a real file that you would never paste into an AI tool.
# Check yourself. The mean falls from 6 to 4 when you add the open zero.




# Audit 4 lab · Attribute and revise ----
# Vote · Which audience might be harmed by a decision based on the unsupported
# station claim?


# Your turn
# 1. Give each of the four sentences a final verdict.
# 2. Rewrite one so that it could be published.
# 3. Write one line that credits the data and one line about any AI help.




# Level up. How many of the four sentences can be published exactly as written?



# Advanced 1. Give the AI’s last sentence a fair test. Compare the busiest hours on
# weekdays and at weekends. Does the 18:00 peak hold for both? Does that prove
# anything about students?
# Check yourself. On weekdays 18:00 leads with about 1,724. At weekends 17:00 leads
# with about 1,161.


check("Weekday peak is 18:00", peaks$hour[which.max(peaks$average)] == 18)

# Advanced 2. Write a claim that survives. Your turn to be the AI. Compare operating
# hours with rain and without rain. Write one sentence with two numbers. Then try to
# break it. Does it still hold if you look only at 18:00?
# Check yourself. You should get about 167 rentals per hour in the rain and 766 when
# it is dry. At 18:00 the means are about 265 and 1,657.


check("Rainy hours average about 167", round(min(rain_check$average)) == 167)


# Run it once more ----
# Vote · Which statement from the original reply was easiest to believe?


# Your turn
# 1. Restart R and run your script from the top.
# 2. Check that your corrected sentence has a number, a period and the words
# “operating hour”.
# 3. Tell your partner one check you will use in your team project.


# Further study · Equal hours · Does each clock hour deserve one vote? ----
# Find the mean for each clock hour. Then take the mean of those 24 numbers. Compare
# it with 729.157.



# Exit · An AI assistant invents a station map from the same file. What would you ask
# for before using it?


# 10:40 · Group hours without a target label ----
# Day 9 | Which clock hours look alike?
# Run in WISE.Rproj. Start with the same classroom CSV used on Day 7.
# One row in bike represents one citywide date and hour.
library(tidyverse)
bike <- read_csv("data/travel_seoul_bikes.csv", show_col_types = FALSE)
operating <- bike |> filter(functioning_day)

# A. Give each clock hour two coordinates. Keep holidays on their calendar day.
profiles <- operating |>
  mutate(weekend = weekday %in% c("Saturday", "Sunday")) |>
  group_by(hour) |>
  summarise(mon_fri = mean(bike_count[!weekend]),
            sat_sun = mean(bike_count[weekend]),
            .groups = "drop") |>
  arrange(hour)
profiles |> filter(hour %in% c(8, 19)) |> print()
stopifnot(nrow(profiles) == 24, !anyNA(profiles))

# B. Use the two means as features. The clock hour identifies each point.
# Pick starting profiles explicitly so the class can reproduce the display.
x <- as.matrix(select(profiles, mon_fri, sat_sun))
starts <- match(c(4, 18, 12), profiles$hour)
fit2 <- kmeans(x, centers = x[starts[1:2], ], algorithm = "Lloyd")
fit3 <- kmeans(x, centers = x[starts, ], algorithm = "Lloyd")
groups <- profiles |>
  mutate(k2 = fit2$cluster, k3 = fit3$cluster)
groups |> filter(hour %in% c(8, 19)) |> print()
print(fit2$size)
print(fit3$size)
print(round(fit3$centers, 1))

# C. Each panel has its own group labels. Compare membership within each panel.
panel <- groups |>
  pivot_longer(c(k2, k3), names_to = "choice", values_to = "group")
chart <- ggplot(panel, aes(mon_fri, sat_sun)) +
  geom_point(aes(colour = factor(group), shape = factor(group)), size = 3) +
  geom_text(data = filter(panel, hour %in% c(8, 19)),
            aes(label = sprintf("%02d:00", hour)), nudge_y = 90) +
  facet_wrap(~choice, nrow = 1) +
  coord_equal(xlim = c(0, 1800), ylim = c(0, 1400)) +
  labs(x = "Mon–Fri mean rentals per operating hour",
       y = "Sat–Sun mean rentals per operating hour",
       colour = "Group", shape = "Group") +
  theme_minimal(base_size = 11) +
  theme(legend.position = "bottom")
print(chart)
# Which hours stay together? What can these groups tell you about trip purpose?
# No Busy/Quiet label entered the fit. There is no known group answer to score.
# Source: WISE classroom copy of Seoul Bike Sharing Demand (UCI, 10.24432/C5F62R).

# Last hour · Day 9 ----
# 11:30–11:55 · Compare your Day 8 candidates. Choose a reader, a question and
# a source. Explain the unit, inclusion rule, why the question matters and one
# quality check. Request instructor approval from 11:45. For external data,
# check the documentation and reuse terms first. Work with WISE examples while
# waiting for approval.
#
# 11:55–12:00 · Post one slide in the Day 9 section of WISE Team Lab. Keep
# earlier work intact.
#
# 12:00–12:10 · Gallery Walk. Visit the next two teams, wrapping from 10 to 1.
# Leave one comment on each slide. Can the proposed data answer the question?
# Name one field you would need.
#
# 12:10–12:25 · Record the revision and instructor decision. If pending, ask
# for a WISE fallback before analysis.
#
# 12:25–12:30 · Record what changed, save your files and agree who opens them
# next time.
