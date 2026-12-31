# Day 5 · Relationships and Change
#
# R help · https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day5/r-day5
# R for Data Science (2e)
# Plot a relationship · https://r4ds.hadley.nz/data-visualize.html#two-numerical-variables
# Choose a plot layer · https://r4ds.hadley.nz/layers.html#sec-geometric-objects
# Round dates to months · https://r4ds.hadley.nz/datetimes.html#rounding
#
# Do warmer afternoons always mean more bike rentals in Seoul?
# A planner wants to send more bikes to busy areas whenever a hotter afternoon is
# forecast. You have a year of citywide records. Show the association, follow it through
# the seasons and test whether the same pattern appears in summer.
# Start in the WISE project. Work through each block in order. Save your own attempts.
# Hints and answers are on the lesson page.

# Self-check. It prints OK or Not yet. Nothing is recorded or sent.
check <- function(label, ok) {
  passed <- tryCatch(isTRUE(ok), error = function(e) FALSE)
  message(if (passed) "OK       " else "Not yet  ", label)
}


# 09:00–09:10   Would you send more bikes tomorrow? ----
# At 14:00 in Seoul there were 116 rentals at −12.1 °C on 26 January 2018 and
# 2,128 at 22.8 °C on 19 May. What would you predict for 38.7 °C?
# Your turn
# 1. Sketch two curves that both pass through the January and May points. One keeps
# rising. One turns down.
# 2. Mark the temperatures where you would need more data to tell them apart.




# 09:10–09:30   From groups to a line ----
# Vote · Bigger engines, more or fewer miles per gallon? What will the averages do?
library(tidyverse)
engines <- mpg |> mutate(size = round(displ))
ggplot(engines, aes(x = factor(size), y = hwy)) +
  geom_boxplot() +
  labs(x = "Engine size, rounded (litres)", y = "Highway miles per gallon")

by_size <- engines |>
  group_by(size) |>
  summarise(n = n(), average = mean(hwy))
by_size

ggplot(engines, aes(displ, hwy)) +
  geom_point(alpha = 0.4) +
  geom_line(data = by_size, aes(size, average), colour = "firebrick") +
  geom_point(data = by_size, aes(size, average), colour = "firebrick", size = 3) +
  labs(x = "Engine size (litres)", y = "Highway miles per gallon")

# Your turn
# 1. Read the red averages from 2 to 5 litres aloud. Which way do they go?
# 2. A friend buys a car with a 4-litre engine. What mileage would you guess?
# 3. Which red point do you trust least? Look at the column `n`.
# 4. You may use one straight line instead of the red zigzag. Draw it with your
# finger.
# Check yourself. A fair guess is about 21 miles per gallon. The 7-litre group has
# only one car.



check("Six engine sizes", nrow(by_size) == 6)


# 09:30–09:45   Learn to read a fitted line ----
# Vote · Which way will the line slope if larger engines usually travel fewer miles
# per gallon?
library(tidyverse)
cars_plot <- ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_point(alpha = 0.5)
cars_plot
cars_plot +
  geom_smooth(method = "lm", formula = y ~ x, se = FALSE)

# Your turn
# 1. Draw your own line on paper before you run the second plot.
# 2. Read the height of the line at 4 litres. Compare it with the red average, 21.4.
# 3. Find two cars with nearly the same engine size and very different mileage. What
# does the line hide?
# Check yourself. At 4 litres the line is at about 21.6, almost the same as the
# average.




# Level up. Change `hwy` to `cty` and draw the plot again. Does the line still go
# down?




# 09:45–10:05   Put a number on direction ----
# Vote · Look at the five days in the code. When it is warmer than average, are
# rentals also above average?
toy <- tibble(temp = c(5, 10, 15, 20, 25),
              rentals = c(10, 20, 30, 40, 50))
toy |> mutate(temp_from_average = temp - mean(temp),
              rentals_from_average = rentals - mean(rentals))
toy |> summarise(r = cor(temp, rentals))
mpg |> summarise(r = cor(displ, hwy))

# Your turn
# 1. Reverse the rentals to 50, 40, 30, 20, 10. Say r before you run it.
# 2. Now try a peak, 10, 30, 50, 30, 10. On how many days do both point the same
# way? Guess r, then run it.
# 3. For the cars r was −0.77. Match that number with the line you drew.
# Check yourself. You should get −1 for the reversed days and 0 for the peak.




# Level up. The symmetric peak gave r = 0. Your friend says, “So temperature has
# nothing to do with rentals.” Are they right?



# Advanced 1. Can one afternoon flip the sign of r? Go back to rentals 10, 20, 30,
# 40, 50. Change just one number so that r becomes negative. Rentals can’t go below
# zero.
# Check yourself. Your r is below 0. With 100 in the first place it is about −0.41.


check("r is negative", cor(flip$temp, flip$rentals) < 0)

# Advanced 2. Same r, different picture. R has a small table called `anscombe` with
# four pairs of columns. Find r for `x1` and `y1`, then for `x2` and `y2`. Draw
# both. What do you notice?
# Check yourself. Both values are about 0.816.


check("Same r twice", round(cor(anscombe$x1, anscombe$y1), 2) == round(cor(anscombe$x2, anscombe$y2), 2))


# 10:05–10:20   Choose comparable operating hours ----
# Vote · Will there be 365 comparable afternoon observations? What could make the
# count smaller?
bikes <- read_csv("data/travel_seoul_bikes.csv", show_col_types = FALSE)
bikes |> count(functioning_day)
bikes |> filter(hour == 14) |> count(functioning_day)
afternoons <- bikes |>
  filter(functioning_day, hour == 14) |>
  select(date, temperature_c, bike_count, season, rainfall_mm, weekday)
afternoons |> summarise(rows = n(), days = n_distinct(date),
                         missing = sum(is.na(temperature_c) | is.na(bike_count)))

# Your turn
# 1. Finish this sentence. “We kept an hour if ___.”
# 2. How many afternoons did the closures remove?
# 3. Name one question where you should keep the closed hours.
# Check yourself. You should have 353 afternoons. The closures removed 12.



check("353 operating afternoons", nrow(afternoons) == 353)


# 10:20–10:40   Panel A. Describe the full year ----
# Vote · The line will slope up. Where will the hottest afternoon sit, above the
# line or below it?
panel_a <- ggplot(afternoons, aes(temperature_c, bike_count)) +
  geom_point(alpha = 0.45) +
  geom_smooth(method = "lm", formula = y ~ x, se = FALSE) +
  labs(title = "A. Seoul rentals at 14:00 across the year",
       x = "Temperature (°C)", y = "Rentals in one hour")
panel_a
afternoons |> summarise(r = cor(temperature_c, bike_count))
afternoons |> slice_max(temperature_c, n = 1)

# Your turn
# 1. Write one line that finds the afternoon with the most rentals. What was the
# date?
# 2. On the chart, point to that afternoon and to the hottest one.
# 3. Say one sentence with the overall direction and one exception.
# Check yourself. The busiest afternoon was 19 May 2018, with 2,128 rentals.




# 10:40–10:50   Break ----

# 10:50–11:05   Turn dates into comparable months ----
# Vote · Would June and August contribute the same number of operating afternoons?
monthly <- afternoons |>
  mutate(month = lubridate::floor_date(date, unit = "month")) |>
  group_by(month) |>
  summarise(days = n(), avg_temp = mean(temperature_c),
            avg_rentals = mean(bike_count), .groups = "drop") |>
  arrange(month)
monthly |> print(n = 12)
sum(monthly$days)

# Your turn
# 1. Read June and August aloud. Then calculate August minus June for both means.
# 2. Check that the 12 monthly day counts add up to your number in Panel A.
# Check yourself. The mean fell by about 599 rentals while the temperature rose by
# about 4.6 °C. The days add up to 353.



check("Twelve months", nrow(monthly) == 12)
check("Days add up to 353", sum(monthly$days) == 353)


# 11:05–11:25   Panel B. Trace the time pattern ----
# Vote · Which month will sit highest on the rental line? Will it be the warmest
# month?
panel_b <- ggplot(monthly, aes(month, avg_rentals)) +
  geom_line(colour = "steelblue") +
  geom_point(size = 2) +
  scale_x_date(date_breaks = "2 months", date_labels = "%b %y") +
  labs(title = "B. Mean rentals per operating afternoon",
       x = NULL, y = "Mean rentals at 14:00")
panel_b

# Your turn
# 1. Draw the same chart for the mean temperature. Use a new name so Panel B stays.
# 2. Which month is the peak in each chart?
# 3. Add a subtitle to Panel B with one number from the table.
# Check yourself. Rentals peak in June. Temperature peaks in August.




# Level up. Compare total rentals instead of means. Which two months swap places
# near the top, and why?



# Advanced 1. At what temperature do people ride most? Put the 353 afternoons into
# 5-degree bands. Find the mean rentals in each band and draw the result.
# Check yourself. You should get 11 bands. The highest is the 25-degree band, with a
# mean of about 1,202.


check("11 temperature bands", nrow(bands) == 11)
check("The 25-degree band is highest", bands$band[which.max(bands$avg_rentals)] == 25)

# Advanced 2. Do weekends follow the same year? At 14:00, compare weekdays with
# weekends for each month. Draw two lines. Is there any month when weekdays win?
# Check yourself. You should get 24 rows. Weekends are higher in all 12 months, but
# July is almost a tie.


check("24 rows", nrow(by_day_type) == 24)


# 11:25–11:50   Panel C. Test the summer pattern independently ----
# Vote · Given Panel B, what sign do you expect within summer? Record the prediction
# before calculating.


# Your turn
# 1. Keep only the summer afternoons and save them as `summer`.
# 2. Find the number of rows and r.
# 3. Draw `panel_c` with points and a line, using the same variables as Panel A.
# 4. Now find r for all four seasons at once.
# Check yourself. Summer has 92 afternoons and r is about −0.23. The other three
# seasons are positive.



check("92 summer afternoons", nrow(summer) == 92)
check("Summer r is about -0.23", round(cor(summer$temperature_c, summer$bike_count), 2) == -0.23)


# 11:50–12:10   Challenge the explanation and assemble the storyboard ----
# Vote · Could a year-round rise and a summer decline both appear even if temperature
# were only one of many influences?


# Your turn
# 1. Write one sentence for each panel. Include the days you counted and one number.
# 2. Save the three plots with `ggsave()`. Name the plot each time.
# 3. Give one explanation other than heat.
# Check yourself. Open all three PNG files. They should show three different charts.




# Level up. Which panel would you show first to someone who has ten seconds?



# Advanced 1. Is 2 p.m. special? For summer days, find r between temperature and
# rentals for every hour from 0 to 23. Draw r by hour. When is it below zero?
# Check yourself. You should get 24 rows. The lowest r is about −0.27 at 11:00. At
# 18:00 it is slightly above zero.


check("24 hours", nrow(by_hour) == 24)
check("Lowest at 11:00", by_hour$hour[which.min(by_hour$r)] == 11)

# Advanced 2. Is there a better clue than temperature? For the 92 summer afternoons,
# find r between rentals and three other columns, `humidity_pct`, `solar_mj_m2` and
# `dew_point_c`. Which one has the strongest link?
# Check yourself. Dew point is strongest, with r of about −0.65. Temperature gave
# only −0.23.


check("Dew point is strongest", names(clues)[which.max(abs(unlist(clues)))] == "dew_point")


# 12:10–12:30   Defend a decision under uncertainty ----
# Vote · Which word in the opening question is hardest to defend?


# Your turn
# 1. Brief your partner in one minute. They play the planner and ask, “So how many
# bikes?”
# 2. Your partner names your strongest and your weakest claim. Swap roles.
# 3. Go back to the vote at 09:00. Finish the sentence “Send more bikes when it’s
# warmer, unless ___.”


# Further study · Dry afternoons · Does rain explain the summer line? ----
# Keep only the summer afternoons with zero rainfall. Predict r before you run it.



# Further study · Four small charts · One line per season ----
# Draw Panel A again with one panel for each season. Give all four the same scale.



# Show all three charts with captions in class. Keep your R script, charts and one
# limitation for Day 6. No separate upload.
# Exit · At 18:00 the summer association is weakly positive. Does that prove the 14:00
# analysis is wrong? Identify the changed condition and one possible reason it matters.
