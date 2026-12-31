# Day 11 · Choose & Build Your Data Story · Part B
#
# R help · https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day11/r-day11
# R for Data Science (2e)
# Compare measures in long format · https://r4ds.hadley.nz/data-tidy.html#sec-pivoting
# Label a chart · https://r4ds.hadley.nz/communication.html#labels
# Create a portable report · https://r4ds.hadley.nz/quarto.html#self-contained
#
# Wednesday, 6 January 2027 · Main team studio. Open your Day 10 draft. If needed,
# consult day11_choose.R for the optional Part A canvas and prototype. Use approved
# data only. Review, revise and rehearse for 7 January.
# Does your headline survive a different reasonable calculation?
# The games club could ask about a typical game or about all reviews together. Reproduce
# the original comparison, then test how much the answer depends on the choice. Apply
# the same kind of challenge to your own project.
# Start in the WISE project. Follow the team studio timetable and use relevant examples as needed. Save your own attempts.
# Hints and answers are on the lesson page.

# Self-check. It prints OK or Not yet. Nothing is recorded or sent.
check <- function(label, ok) {
  passed <- tryCatch(isTRUE(ok), error = function(e) FALSE)
  message(if (passed) "OK       " else "Not yet  ", label)
}


# Restart and recover ----
# Predict · What result should the analyst expect before running anything?
library(tidyverse)
games <- read_csv("data/games_steam.csv", show_col_types = FALSE)
games |>
  summarise(rows = n(), ids = n_distinct(app_id),
            missing = sum(is.na(positive_pct)))

# Try · Swap roles. Ask someone other than the original author to regenerate the
# prototype. Record the first mismatch, its cause and the correction. Compare your
# reproducibility check with the WISE example.
# Write your attempt here.



# See how weighting changes a question ----
# Predict · Will pooling move the answer closer to 90% or 50%?
tiny <- tibble(positive = c(9, 1), reviews = c(10, 2))
tiny |>
  summarise(equal_games = mean(100 * positive / reviews),
            pooled = 100 * sum(positive) / sum(reviews))

# Try · Calculate both answers before running the code. Then design an extreme case
# where the larger game has the lower rating. Explain which number would help a reader
# choosing a game uniformly at random.
# Write your attempt here.



# Separate the effects of two choices ----
# Predict · Will the paid-minus-free difference have the same sign in all three
# comparisons?
rates <- games |>
  mutate(plan = if_else(is_free, "Free", "Paid")) |>
  group_by(plan) |>
  summarise(typical = median(positive_pct),
            avg = mean(positive_pct),
            pooled = 100 * sum(positive_reviews) / sum(review_count),
            .groups = "drop")
rates

# Try · Use the results to calculate three signed differences. Explain the denominator
# of each. Then calculate the programmatically selected difference for the pooled
# measure without relying on row order.
# Write your attempt here.



# Run a sensitivity check on your project ----
# Predict · What would you say if the direction reversed?


# Try · Open a blank script. Write your original calculation and an alternative. Change
# one rule, record the retained counts and results, and write one sentence on stability.
# In the rehearsal data, use a minimum of 500,000 reviews as a test of a narrower
# sample.
# Write your attempt here.



# Choose a visual sequence ----
# Predict · What does your second visual add that a sentence could not?
rates |>
  pivot_longer(cols = c(typical, avg, pooled),
               names_to = "measure", values_to = "share") |>
  ggplot(aes(share, measure, colour = plan, shape = plan)) +
  geom_point(size = 3) +
  scale_x_continuous(limits = c(0, 100)) +
  labs(x = "Positive share (%)", y = NULL, colour = "Plan", shape = "Plan")

# Try · Place your first chart beside an alternative. Have someone point to the evidence
# for the claim and the place where uncertainty appears. Write your own plot of one
# check or comparison. Remove redundant screens.
# Write your attempt here.



# Make the report auditable ----
# Predict · If your input uses several rows per title, should a title-level uniqueness
# check pass?


# Try · Save a copy beside data. Replace the example with your own question, source,
# code, figure, check, implications and credit. Render in a fresh session. For an
# intentionally different unit, write an appropriate test and explain it.
# Write your attempt here.



# Review another team’s work ----
# Predict · Which claim would an informed skeptic challenge first?


# Try · Exchange drafts. For each criterion, label one item clear or needs work and
# identify a line or chart as evidence. Give the team one priority revision, one
# question and one result you verified independently.
# Write your attempt here.



# Rehearse with a timer ----
# Predict · Which sentence will you drop if the opening runs long?


# Try · Draft a speaking order. Practise a seven-minute talk and three minutes of questions. Record the end time, first unclear term
# and one audience question from your listener.
# Write your attempt here.



# Freeze a reproducible draft ----
# Predict · Does the presentation use numbers from the latest render?


# Try · Compare every displayed number with your report. Save a contribution record and
# disclose AI use and checks. Give one teammate the job of opening the files on a second
# machine or in a clean folder.
# Write your attempt here.


# Extra · Build the comparison and chart ----
# Level up. Put the group sizes in your chart or your caption. Does the comparison
# look different now?



# Advanced 1. Write the group sizes on the axis with code. In the Steam example,
# turn “Free” into “Free (58 games)” without typing 58.
# Check yourself. The axis says “Free (58 games)” and “Paid (142 games)”.


check("Two labels with sizes", setequal(unique(labelled$label), c("Free (58 games)", "Paid (142 games)")))

# Advanced 2. Print the median on the box. Your audience has seven minutes. Put the
# two medians on the chart as numbers, so nobody has to read them off the axis.
# Don’t type them.
# Check yourself. The chart shows 81.1 for free games and 92.8 for paid games.


check("Two medians", nrow(middles) == 2)

# Extra · Choose the sequence and refine the chart ----
# Level up. Your result keeps its direction but shrinks by half. What do you tell
# the audience?



# Advanced 1. Test many cut-offs at once. In the Steam data, keep only games with at
# least 0, 100,000, 250,000 and 500,000 reviews. Find the paid-minus-free gap for
# each.
# Check yourself. The gaps are about 11.7, 12.7, 9.7 and 8.9 points.


check("Paid leads at every cut-off", all(gaps_by_cutoff$gap > 0))

# Advanced 2. Could this gap be luck? Pretend the labels “free” and “paid” mean
# nothing. Shuffle them 1,000 times and find the paid-minus-free gap each time. How
# often is a shuffled gap as big as the real one?
# Check yourself. The real gap is about 11.7. With `set.seed(11)`, the largest
# shuffled gap is about 7.6, so the answer is 0 out of 1,000.


check("No shuffle beats the real gap", sum(abs(shuffled) >= real_gap) == 0)

# Extra · Rehearse twice and edit ----
# Level up. Your timer says six minutes and you haven’t shown the chart. What do you
# cut?



# Further study · Rows or people? ----
# Your data has one row per purchase, and some customers buy twice. You wrote “60%
# of customers chose the free plan”. What is wrong, and how would you fix it?



# Exit · A headline stays positive after reweighting, but the gap halves. What should
# you report?

# Last hour · Day 11 ----
# 11:30–11:55 · Rehearse once for seven minutes plus three minutes of
# questions. Show how one change affects the result. Prepare to answer the
# strongest objection in a second timed rehearsal.
#
# 11:55–12:00 · Post one slide in the Day 11 section of WISE Team Lab. Keep
# earlier work intact.
#
# 12:00–12:10 · Gallery Walk. Visit the next two teams, wrapping from 10 to 1.
# Leave one comment on each slide. Which assumption could change the
# conclusion? Ask a question the team can answer with the two results.
#
# 12:10–12:25 · Allow five minutes to repair the answer, then run the full 7 +
# 3 again.
#
# 12:25–12:30 · Record what changed, save your files and agree who opens them
# next time.
