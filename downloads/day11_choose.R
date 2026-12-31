# Day 11 · Choose & Build Your Data Story · Part A
#
# R help · https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day11/r-day11
# R for Data Science (2e)
# Check several columns · https://r4ds.hadley.nz/iteration.html#sec-across
# Group the rows · https://r4ds.hadley.nz/data-transform.html#group_by
# Compare distributions · https://r4ds.hadley.nz/data-visualize.html#a-numerical-and-a-categorical-variable
#
# https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day11
# Wednesday, 6 January 2027 · Optional reference for choosing a comparison and
# prototyping a chart. Revisit your Day 9 approval and Day 10 draft. Use only the
# sections you need, then continue with day11.R, Part B.
# Could a second team answer your question from the same file?
# Choose Your Data Story begins with a proposal another person can test. Use a campus
# games club as a rehearsal, then replace its question with your own.
# Start in the WISE project. Follow the team studio timetable and use relevant examples as needed. Save your own attempts.


# Revisit the audience and decision ----
# Predict · Which version could you investigate with a store snapshot?


# Try · Each person proposes one reader and a decision. Choose one pair. Assign a data
# lead, analyst, visual editor and skeptical reviewer. Combine roles in smaller groups
# and give everyone a second person to check their work.
# Write your attempt here.



# Select a feasible source ----
# Predict · Could you identify a person’s route from one hour of bike rentals?


# Try · Write down a preferred source and a WISE fallback. Name the row unit, coverage,
# available measurements, permission to reuse the file and one question it cannot
# answer.
# Write your attempt here.



# Turn an interest into a proposal ----
# Predict · Does a title with a million reviews have more influence on that median than
# one with a thousand?


# Try · Write the three proposal lines. Dataset and source __. Research question with
# population, period, variable and comparison __. Why this matters to a specific reader
# __. Trade proposals and underline every word without a corresponding measurement.
# Write your attempt here.



# Test the example and meet the instructor ----
# Predict · What evidence would tell you that an identifier repeats?
library(tidyverse)
games <- read_csv("data/games_steam.csv", show_col_types = FALSE)
games |> glimpse()
games |>
  summarise(across(c(is_free, positive_pct, release_year),
                   ~ sum(is.na(.x))))

# Try · Inspect the sample and write a check for the number of distinct IDs. Take your
# three proposal lines and the planned dictionary to an instructor check-in. Record
# requested changes and approval status. Use only a course dataset until external
# approval arrives.
# Write your attempt here.



# Design the minimum analysis ----
# Predict · Which part of your plan could you remove without changing the question?


# Try · Write the inclusion rule, denominator, statistic, chart type and one alternative
# definition. Draw a small example with four invented records. Mark it as fictional.
# Calculate the result by hand.
# Write your attempt here.



# Build an exploratory table ----
# Predict · How many rows should the summary contain? Which columns should be numeric?
sample_games <- games |>
  mutate(plan = if_else(is_free, "Free", "Paid"))
sample_games |>
  group_by(plan) |>
  summarise(titles = n(), typical = median(positive_pct),
            .groups = "drop")

# Try · Run the example, then close it. From a blank R script, import your approved
# data, name the rows you retain and create one summary that shows both the result and
# its denominator. Explain each line to a teammate.
# Write your attempt here.



# Sketch first and then code ----
# Predict · Could a difference between medians coexist with overlapping groups?
prototype <- ggplot(sample_games, aes(plan, positive_pct)) +
  geom_boxplot() +
  labs(x = NULL, y = "Positive reviews per title (%)",
       title = "Steam sample, July 2026")
prototype

# Try · Draw your axes and mark each observation or summary. Write a new ggplot call for
# your own data. Add units, a period and an informative title. Save a PNG using an
# explicitly named plot object.
# Write your attempt here.



# Challenge the prototype ----
# Predict · What could reverse your comparison or weaken its relevance?


# Try · Write a claim in one sentence. Ask the other team to identify the source,
# measurement, comparison and one missing fact. Set a specific test for Part B. Have
# the instructor confirm the revised canvas before calling it approved.
# Write your attempt here.



# Leave a handoff ----
# Predict · Could a teammate start if the analyst were absent?


# Try · Save the canvas and prototype. Exchange a fresh copy with a teammate. Have them
# locate the command that produced the chart and say which change they will test first.
# Write your attempt here.



# Stretch · Propose one additional analysis and explain which decision it could change.
# If it cannot change the answer, simplify the plan.
# Reference · Project canvas and prototype visualization. Canvas fields: dataset
# and source, question, importance, audience, permissions and approval, row unit,
# variable dictionary, inclusion rule, summary, chart, limitation, minimum and stretch
# goals, roles, next check. Record pending approval truthfully.
# Exit · Your team learns that each row is a transaction and customers can return. What
# claim needs rewriting?


# Return to the main studio ----
# Save your prototype and work through day11.R with your team. Use only the WISE
# example while external approval is pending.
