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
# last 20 minutes.
# Simulated reply to audit · “Seoul averaged 704.6 rentals per operating hour. The
# 295 zero hours show that nobody wanted bikes. Stations near universities were
# busiest. The 18:00 peak proves students commute home then.”
# Can a correct calculation support a misleading AI answer?
# We use an instructor-written simulation of an AI response. Everyone audits the same
# claims. You can finish without an AI account or uploading any data. The question is
# how many rentals Seoul recorded per hour while the system was operating.
# Start in the WISE project. Work through each block in order. Save your own attempts.


# Audit 1 · Mark the claims ----
# Predict · Which parts could a table of hourly citywide counts possibly verify?


# Try · Create a four-row audit note. For each claim write a required field, a
# calculation or comparison, and your provisional verdict. Keep the first version to
# compare with your final decision.
# Write your attempt here.



# Audit 1 lab · Check the available evidence ----
# Predict · Would `is.na()` tell you whether a proposed column exists?
library(tidyverse)
bike <- read_csv("data/travel_seoul_bikes.csv", show_col_types = FALSE)
names(bike)
c("hour", "station_id", "bike_count", "functioning_day") %in% names(bike)

# Try · Run the check. Write your own vector that tests for `age`, `trip_purpose` and
# `date`. Write the earliest and latest dates and state the geographic unit in words.
# Write your attempt here.



# Audit 2 · Reproduce before repairing ----
# Predict · For the fictional counts 0, 3 and 9, what happens when the zero represents a
# closure?
all_hours <- bike |>
  summarise(hours = n(), missing = sum(is.na(bike_count)),
            rentals = sum(bike_count), average = mean(bike_count))
print(all_hours, width = Inf)
round(all_hours$average, 4)

# Try · Calculate both toy means. Reproduce the assistant’s number in R. Then check
# whether ignoring missing values changes the result. State exactly which hours your
# first number includes.
# Write your attempt here.



# Audit 2 lab · Find the missing condition ----
# Predict · A new row has a true service flag and zero rentals. Should it enter an
# operating-hour average?
bike |>
  mutate(zero = bike_count == 0) |>
  count(functioning_day, zero)

# Try · Write a fresh pipeline to store only operating hours. Summarize their count, sum
# and mean. Compare with the full file and explain why one number stays fixed. Document
# the rule even if a shortcut happens to give the same result.
# Write your attempt here.



# Audit 3 · Verify by a second route ----
# Predict · What assumption would fail if a closed hour had a positive rental count?
operating <- bike |> filter(functioning_day)
direct <- mean(operating$bike_count)
closed <- sum(!bike$functioning_day)
reconstructed <- sum(bike$bike_count) / (nrow(bike) - closed)
stopifnot(near(direct, reconstructed))
round(c(direct, reconstructed), 4)

# Try · Run the independent check. Calculate the change in rentals per hour and write a
# revised sentence reporting both averages. Explain why the change cannot be called a
# gain caused by opening longer.
# Write your attempt here.



# Audit 3 lab · Debug a convincing peak ----
# Predict · Can a high average at 18:00 establish who took the trips?
operating |>
  group_by(hour) |>
  summarise(total = sum(bike_count), .groups = "drop") |>
  arrange(desc(total)) |>
  slice_head(n = 3)

# Try · Run the suggested total. Then independently rank mean rentals by clock hour,
# carrying along the number of observations. Keep ties. Report the largest mean and
# remove the unsupported explanation about students.
# Write your attempt here.



# Audit 4 · Ask for help without sharing records ----
# Predict · Could an assistant explain the problem using three invented rows?
toy <- tibble(open = c(FALSE, TRUE, TRUE), rentals = c(0, 3, 9))
toy |> filter(open) |> summarise(average = mean(rentals))

# Try · Write a prompt asking for an explanation of why a mean is wrong. Use only made-
# up rows. Run the toy example yourself. Add an open hour with zero rentals and compare
# a status filter with a positive-count filter. You do not need to send the prompt.
# Write your attempt here.



# Audit 4 lab · Attribute and revise ----
# Predict · Which audience might be harmed by a decision based on the unsupported
# station claim?


# Try · Return to the four original claims. Assign a verdict to each. Write a corrected
# statement and name the evidence a station-level decision would require. Include your
# own AI-use disclosure.
# Write your attempt here.



# Independent check · Submit the audit ----
# Predict · Which statement from the original reply was easiest to believe?


# Try · Rerun the script and reconcile your note. Reflect on one risk you initially missed and a specific safeguard you will use for your final
# project.
# Write your attempt here.



# Stretch · Calculate the mean of the 24 clock-hour means and compare it with the
# operating-hour mean. Explain why giving each clock hour equal weight can differ from
# giving each observed hour equal weight.
# Submit · AI verification note and responsible-use reflection. For each original claim
# record the test, result, verdict and correction. Include your rerunnable R checks,
# data credit, disclosure and a privacy or bias safeguard.
# Exit · An AI assistant invents a station map from the same file. What would you ask
# for before using it?


# Team question approval ----
# Use the last 20 minutes for your team proposal. Compare Day 8 candidates and select
# one question your team can answer. Document the dataset and source, the question
# and why it matters. Explain one planned quality check.

# For external proposals, show the public source, terms of use, size and variable
# descriptions. Ask the instructor to review the question and source. Record approval
# or requested changes, the review date and the next step. While approval is pending,
# use only a WISE sample. Do not begin external data analysis before approval.
