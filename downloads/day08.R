# Day 8 · From Patterns to Questions
#
# Optional R help · https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day8/r-day8
# R for Data Science (2e)
# Identify one observation · https://r4ds.hadley.nz/data-tidy.html#sec-tidy-data
# Check for repeated IDs · https://r4ds.hadley.nz/joins.html#checking-primary-keys
#
# Friday, 1 January 2027 · Asynchronous study via WISE iCampus. Watch both ML4HS
# recordings and bring an individual proposal to your team on Monday, 4 January. You
# can do the entire task on paper. No programming or data upload is required.

# Self-check. It prints OK or Not yet. Nothing is recorded or sent.
check <- function(label, ok) {
  passed <- tryCatch(isTRUE(ok), error = function(e) FALSE)
  message(if (passed) "OK       " else "Not yet  ", label)
}

# Choose a pattern ----
# ML4HS Week 4 · From Patterns to Questions (46:22)

# Watch on WISE iCampus. As you listen, note an observation and the question it
# suggests. Separate what you saw from one explanation you are tempted to add.

# Try it with a course example. A game can have many reviews and a low share of
# positive reviews. Could those two measures answer different questions for a student
# games club? Decide which measure your reader actually needs.

# My notes


# Write an answerable question ----
# “Are free games better?” leaves the outcome and population open. A narrower
# question is “In the WISE July 2026 Steam sample, how does the median positive
# review share compare between free and paid games?” One game contributes one
# percentage.

# Now choose your own topic. Specify the records, period, groups or trend,
# measurement and unit. Name the reader and one decision the answer could influence.
# Keep a possible explanation separate from the comparison.

# My notes


# Keep the comparison reproducible ----
# ML4HS Week 12 · Data Freeze and Comparison Readiness (42:27)

# Watch on WISE iCampus. A data freeze keeps the exact version used for a comparison.
# Write down the provider, date, version, file name and how someone could obtain that
# version again. Preserve the raw input.

# Ask whether both groups use the same unit, time window and definition. A review
# count and a percentage cannot be compared as if they measured the same thing. List
# the columns that would support your own question.

# My notes


# Plan a quality check ----
# If each game should have one row, a repeated identifier could give one game extra
# weight. Before computing anything, choose one check for your own candidate and
# describe what you would do if it failed. A missing release year affects a
# comparison by release year even when a free-versus-paid comparison remains
# possible.

# Use the WISE course sample for practice. If you propose an external public dataset,
# consult its documentation and use terms only. Wait for instructor approval before
# any external data analysis.

# My notes


# Bring one individual candidate ----
# Fill this in independently. It is a proposal, so leave the answer open.

# My candidate question is __. My source and snapshot are __. One row represents __.
# This matters to __ because __. Before analysis, I will check __. If the check
# fails, I will __.

# Bring it to the Day 9 live class. Your team will compare ideas, choose one, and
# request instructor approval. Keep a WISE fallback if your first choice is external.

# My notes


# Optional R check · WISE Steam sample only ----
# Predict whether counting rows gives the same result as counting distinct game IDs.
# Read the pipe as passing the game table into a one-row summary. The test is.na()
# flags missing years. Summing those flags counts missing entries.
library(tidyverse)
games <- read_csv("data/games_steam.csv", show_col_types = FALSE)
games |>
  summarise(rows = n(), ids = n_distinct(app_id),
            missing_years = sum(is.na(release_year)))

# Compare your result with 200 rows, 200 distinct IDs and 1 missing release year.
# Which question would that blank affect? A count of distinct IDs alone cannot
# guarantee complete IDs or balanced groups. Keep this check separate from your own
# proposal.


# Extra · Inspect a data source ----
# Level up. One game has no release year. Would you remove it before comparing free
# and paid games?



# Advanced. Optional, in RStudio. Answer the example question yourself. What are the
# median positive shares of free and paid games in the WISE Steam file?
# Check yourself. You should get 58 free games at about 81.1% and 142 paid games at
# about 92.8%.
