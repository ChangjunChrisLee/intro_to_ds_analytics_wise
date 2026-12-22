# Day 2 · From Messy to Tidy
#
# R help · https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day2/r-day2
# R for Data Science (2e)
# Check column types · https://r4ds.hadley.nz/data-import.html#sec-col-types
# Create columns with mutate() · https://r4ds.hadley.nz/data-transform.html#sec-mutate
# Match rows across tables · https://r4ds.hadley.nz/joins.html#sec-mutating-joins
#
# Did a majority watch at least an hour of video yesterday?
# A program coordinator wants to schedule an evening screening. A survey asked about
# yesterday’s video viewing, but a second export repeated a response and some people
# left the question blank. Decide what the records support before the coordinator sends
# an announcement. These are fictional teaching records. No real participants or
# countries can be evaluated from this exercise.
# Start in the WISE project. Work through each block in order. Save your own attempts.


# 09:00–09:10   Decide what counts as an answer ----
# Predict · Of these six people, how many definitely watched at least one hour? Can you
# tell whether a strict majority of all six did?


# Try · Draw six rows. Give each row a yes, no or unknown label. Compare the proportion
# among usable answers with the lowest and highest possible proportions among all six.
# Ask a partner to challenge your denominator.
# Write your attempt here.



# 09:10–09:25   Read a pipe one verb at a time ----
# Predict · Which operation could change the number of vehicle rows? Which could remove
# the manufacturer column?
library(tidyverse)

mpg |> select(class, hwy) |> head(3)

suv <- mpg |>
  filter(class == "suv") |>
  select(class, hwy)

dim(mpg)
dim(suv)

# Try · Run the first small preview and point to a row and a column. Then run the
# assignment as one expression. Change the category to `compact`, add `manufacturer` as
# a third column and store the result under a fresh name. Read both dimensions aloud.
# Write your attempt here.



# 09:25–09:45   Import without losing the original answers ----
# Predict · When `60 min` and `30` enter the same text column, can we calculate its
# average immediately?
list.files("data")

survey_raw <- read_csv(
  "data/survey.csv",
  col_types = cols(.default = col_character()),
  trim_ws = FALSE,
  na = ""
)
countries <- read_csv("data/countries.csv", show_col_types = FALSE)

glimpse(survey_raw)
head(survey_raw, 6)
countries

# Try · Compare the first six entries with your paper labels. In RStudio, click the
# imported table in the Environment pane and locate the question mark. On a blank line
# write a command that shows the last three records. Record the number of rows in each
# input and the exact names of the two code columns.
# Write your attempt here.



# 09:45–10:05   Count duplicates before deciding what to remove ----
# Predict · If two students both report 60 minutes, does that make their answers
# duplicates? What evidence would establish a copied record?
survey_raw |>
  count(respondent) |>
  filter(n > 1)

survey_raw |> filter(respondent == "S05")

people <- survey_raw |> distinct()

nrow(survey_raw)
nrow(people)
n_distinct(people$respondent)

# Try · Work in pairs. One person checks why S05 is safe to collapse. The other writes
# the repeated-ID test again using `people`. Swap roles and discuss what you would do if
# one of the two values had been 12 instead of 120. Start the quality log with your
# decision.
# Write your attempt here.



# 10:05–10:30   Separate meaning from spelling ----
# Predict · What should the standardized code and parsed duration be for S03? What
# happens to the question mark in S18?
people |> count(country_code)
people |> count(minutes_text)

parsed <- people |>
  mutate(
    code = str_to_upper(str_trim(country_code)),
    response = na_if(minutes_text, "?"),
    digits = str_remove(response, " min"),
    reported = parse_double(digits)
  )

parsed |> count(code)
parsed |>
  select(respondent, minutes_text, reported) |>
  filter(is.na(reported) | reported == 60)

# Try · Run each count first. Circle unexpected text formats. Write a three-column
# comparison of ID, old country code and new code from memory. Trace S03 and S18 on
# paper through each new field. Write a second filter that finds reported zeros. Explain
# why they should stay.
# Write your attempt here.



# 10:40–11:05   Distinguish an impossible response from a missing one ----
# Predict · Which of −1, 0, 1,440, 1,500 and an unknown value pass the test? Why keep a
# row with a bad duration?
test_values <- c(-1, 0, 1440, 1500, NA)
between(test_values, 0, 1440)

checked <- parsed |>
  mutate(
    status = case_when(
      is.na(reported) ~ "missing",
      !between(reported, 0, 1440) ~ "outside range",
      TRUE ~ "usable"
    ),
    minutes = if_else(status == "usable", reported, NA_real_)
  )

checked |> count(status)
checked |>
  filter(status != "usable") |>
  select(respondent, minutes_text, status, minutes)

# Try · Make a paper trace for S01, S06, S18 and S24. Write a filter for people with a
# usable answer of exactly zero. Then remove the exclamation mark from the range test in
# a temporary copy of the code. Predict the mistake and check the status counts. Keep
# the original `checked` object for the next steps.
# Write your attempt here.



# 11:05–11:25   Match people to country labels ----
# Predict · What happens to S25 if we keep every respondent? Would its 100 minutes still
# support a statement about the whole sample?
countries |>
  count(code) |>
  filter(n > 1)

checked |>
  anti_join(countries, by = "code") |>
  select(respondent, code, minutes)

clean <- checked |>
  left_join(countries, by = "code") |>
  select(respondent, country_code, code, country,
         minutes_text, status, minutes)

nrow(clean)
n_distinct(clean$respondent)
clean |> filter(is.na(country))

# Try · Use a blank line to compare `inner_join()` with `left_join()` by row count.
# Write down the lost ID. Sketch what would happen if the lookup contained two rows for
# KR. Decide whether you would trust an overall mean computed after that join.
# Write your attempt here.



# 11:25–11:45   Test the majority claim with a transparent denominator ----
# Predict · If we know only the mean viewing time, do we know how many people watched at
# least an hour?
viewers <- clean |>
  filter(status == "usable") |>
  mutate(hour = minutes >= 60)

viewers |> count(hour)

viewers |>
  summarise(
    answers = n(),
    reached = sum(hour),
    percent = 100 * sum(hour) / n(),
    average_minutes = mean(minutes)
  )

# Try · Compute the fraction on paper from `count(hour)` and check the summary. Then
# test a skeptical editor’s wording, “more than one hour”. Change the comparison in a
# fresh pipeline and report the difference. Identify every ID that changed
# classification.
# Write your attempt here.



# 11:45–12:05   Start again from a blank script ----
# Predict · There are six respondents in each named country. Must there also be six
# usable durations in each?
mpg |>
  group_by(drv) |>
  summarise(
    vehicles = n(),
    mean_hwy = mean(hwy),
    .groups = "drop"
  )

# Try · Close the example. Starting from `clean`, keep only verified country names. For
# each country, report total respondents, usable durations and average minutes among
# usable answers. Compare the usable counts with the 22 in the overall headline. Explain
# the difference to a classmate without reading your script.
# Write your attempt here.



# 12:05–12:20   Verify the file a partner will open ----
# Predict · Should your exported file have 21, 22, 25 or 26 rows? Name one row your
# partner should inspect.
write_csv(clean, "survey_clean.csv", na = "")

saved <- read_csv(
  "survey_clean.csv",
  na = "",
  col_types = cols(.default = col_character(), minutes = col_double())
)

stopifnot(
  nrow(saved) == 25,
  n_distinct(saved$respondent) == 25,
  sum(is.na(saved$minutes)) == 3,
  sum(is.na(saved$country)) == 1
)

saved |> count(status)

# Try · Exchange the exported table and the quality log with a partner. Ask them to
# trace the original entry for S24 and to reproduce the 60-minute count from `saved`
# alone. Write one correction or clarification in the log.
# Write your attempt here.



# 12:20–12:30   Decide what the coordinator can publish ----
# Predict · Could the conclusion about the entire group reverse even if the twelve
# observed yes answers stay fixed?


# Try · Write the lowest and highest feasible fractions among all 25 respondents. Give
# the coordinator one sentence they can defend, followed by one uncertainty. Finish the
# quality log, then answer the individual exit question.
# Write your attempt here.



# Stretch · The coordinator proposes filling every unavailable duration with zero.
# Without changing `clean`, compare `mean(clean$minutes, na.rm = TRUE)` with
# `mean(replace_na(clean$minutes, 0))`. Explain which assumption changes, then propose
# one improvement to the survey form that would reduce future cleaning.
# Submit · Submit `survey_clean.csv` plus a brief quality log. For each issue, record an
# example ID, your decision, the number of affected records and a check. Cover the
# export retry, country spelling and unmatched code, missing responses, the out-of-range
# value and genuine zeros. End with your headline, denominator, uncertainty and one peer
# clarification. Keep the script so you can reproduce the export.
# Exit · A new respondent reports 0 minutes and gives an unknown country code. What
# happens to the overall usable denominator, the count reaching at least one hour and
# the named-country comparison? Explain each change in plain language.
