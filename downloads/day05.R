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


# 09:00–09:15   Draw a forecast before seeing the data ----
# Predict · Would you expect an extra degree to have the same association at 5 °C and 35
# °C?


# Try · Sketch two possible curves. Label temperature in degrees Celsius across the
# bottom and rentals per hour up the side. Mark a range of temperatures that would help
# distinguish the curves. Compare your reasoning with a neighbour.
# Write your attempt here.



# 09:15–09:35   Learn to read a fitted line ----
# Predict · Which way will the line slope if larger engines usually travel fewer miles
# per gallon?
library(tidyverse)
cars_plot <- ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_point(alpha = 0.5)
cars_plot
cars_plot +
  geom_smooth(method = "lm", formula = y ~ x, se = FALSE)

# Try · Draw your line on a sketch before running the second plot. Find a region where
# cars with similar engines have different fuel economy. Build a version using city
# mileage, `cty`, and compare the directions.
# Write your attempt here.



# 09:35–09:50   Put a number on direction ----
# Predict · For five days with equally spaced temperatures, can a perfectly symmetric
# peak give a correlation near zero?
toy <- tibble(temp = c(5, 10, 15, 20, 25),
              rentals = c(10, 30, 50, 30, 10))
ggplot(toy, aes(temp, rentals)) + geom_point(size = 3)
toy |> summarise(r = cor(temp, rentals))
mpg |> summarise(r = cor(displ, hwy))

# Try · Replace the toy rental counts with 10, 20, 30, 40 and 50. Predict and check the
# new r. Reverse just this increasing toy sequence and repeat the calculation.
# Write your attempt here.



# 09:50–10:10   Choose comparable operating hours ----
# Predict · Will there be 365 comparable afternoon observations? What could make the
# count smaller?
bikes <- read_csv("data/travel_seoul_bikes.csv", show_col_types = FALSE)
bikes |> count(functioning_day)
bikes |> filter(hour == 14) |> count(functioning_day)
afternoons <- bikes |>
  filter(functioning_day, hour == 14) |>
  select(date, temperature_c, bike_count, season, rainfall_mm, weekday)
afternoons |> summarise(rows = n(), days = n_distinct(date),
                         missing = sum(is.na(temperature_c) | is.na(bike_count)))

# Try · Write an inclusion rule in everyday words. Check counts for the full file and
# for 14:00. Calculate how many candidate afternoons you excluded. Name one question
# that still requires keeping the closed hours.
# Write your attempt here.



# 10:10–10:30   Panel A. Describe the full year ----
# Predict · Will the hottest day also have the largest rental count?
panel_a <- ggplot(afternoons, aes(temperature_c, bike_count)) +
  geom_point(alpha = 0.45) +
  geom_smooth(method = "lm", formula = y ~ x, se = FALSE) +
  labs(title = "A. Seoul rentals at 14:00 across the year",
       x = "Temperature (°C)", y = "Rentals in one hour")
panel_a
afternoons |> summarise(r = cor(temperature_c, bike_count))
afternoons |> slice_max(temperature_c, n = 1)

# Try · Write one line finding the afternoon with the most rentals. Mark that point and
# the hottest point on your sketch. Write a sentence describing both the overall
# direction and one exception.
# Write your attempt here.



# 10:40–11:00   Turn dates into comparable months ----
# Predict · Would June and August contribute the same number of operating afternoons?
monthly <- afternoons |>
  mutate(month = lubridate::floor_date(date, unit = "month")) |>
  group_by(month) |>
  summarise(days = n(), avg_temp = mean(temperature_c),
            avg_rentals = mean(bike_count), .groups = "drop") |>
  arrange(month)
monthly |> print(n = 12)
sum(monthly$days)

# Try · Read the June and August rows aloud. Compute August minus June for each mean.
# Check that the sum of monthly observation counts equals the number used in Panel A.
# Write your attempt here.



# 11:00–11:20   Panel B. Trace the time pattern ----
# Predict · Which month will sit highest on the rental line? Will it be the warmest
# month?
panel_b <- ggplot(monthly, aes(month, avg_rentals)) +
  geom_line(colour = "steelblue") +
  geom_point(size = 2) +
  scale_x_date(date_breaks = "2 months", date_labels = "%b %y") +
  labs(title = "B. Mean rentals per operating afternoon",
       x = NULL, y = "Mean rentals at 14:00")
panel_b

# Try · Build a separate time plot from memory for mean temperature. Compare the two
# peak months. Add one subtitle to Panel B that a reader could verify from the monthly
# table.
# Write your attempt here.



# 11:20–11:45   Panel C. Test the summer pattern independently ----
# Predict · Given Panel B, what sign do you expect within summer? Record the prediction
# before calculating.


# Try · Start with blank lines. Inspect the season labels and count the groups. Save the
# operating summer afternoons as `summer`. Report the count and r. Build `panel_c` as a
# labelled scatterplot with a fitted line. Use the same variables as Panel A. Finally,
# calculate a separate correlation for every season.
# Write your attempt here.



# 11:45–12:10   Challenge the explanation and assemble the storyboard ----
# Predict · Could a year-round rise and a summer decline both appear even if temperature
# were only one of many influences?


# Try · Write a one-sentence caption per panel. Include the observation unit, restricted
# dates or season and one checkable number. Save each plot with a separate explicit
# `plot` argument. Arrange the three PNGs in one document or present them as an ordered
# sequence. Give one alternative explanation and describe the data needed to examine it.
# Write your attempt here.



# 12:10–12:30   Defend a decision under uncertainty ----
# Predict · Which word in the opening question is hardest to defend?


# Try · Give a one-minute briefing to a partner. Have the listener identify the
# strongest and weakest claims. Exchange roles, revise the final sentence and rerun the
# script from a clean session. Verify the three saved figures against the source table.
# Write your attempt here.



# Stretch · Try only summer afternoons with zero recorded rainfall in that hour. Predict
# the change, then report how many records remain and the new r. Explain why selecting
# dry hours still leaves differences in humidity and schedules.
# Submit · Three ordered panels with captions, a source line for Seoul Bike Sharing
# Demand (UCI, December 2017 to November 2018), one alternative explanation and a
# limitation. Keep the script that rebuilds all three panels.
# Exit · At 18:00 the summer association is weakly positive. Does that prove the 14:00
# analysis is wrong? Identify the changed condition and one possible reason it matters.
