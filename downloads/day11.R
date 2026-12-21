# Day 11 · Build Your Data Story
# Does your headline survive a different reasonable calculation?
# The games club could ask about a typical game or about all reviews together. Reproduce
# the original comparison, then test how much the answer depends on the choice. Apply
# the same kind of challenge to your own project.
# Start in the WISE project. Work through each block in order. Save your own attempts.


# 09:00–09:15   Restart and recover ----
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



# 09:15–09:40   See how weighting changes a question ----
# Predict · Will pooling move the answer closer to 90% or 50%?
tiny <- tibble(positive = c(9, 1), reviews = c(10, 2))
tiny |>
  summarise(equal_games = mean(100 * positive / reviews),
            pooled = 100 * sum(positive) / sum(reviews))

# Try · Calculate both answers before running the code. Then design an extreme case
# where the larger game has the lower rating. Explain which number would help a reader
# choosing a game uniformly at random.
# Write your attempt here.



# 09:40–10:05   Separate the effects of two choices ----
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



# 10:05–10:30   Run a sensitivity check on your project ----
# Predict · What would you say if the direction reversed?


# Try · Open a blank script. Write your original calculation and an alternative. Change
# one rule, record the retained counts and results, and write one sentence on stability.
# In the rehearsal data, use a minimum of 500,000 reviews as a test of a narrower
# sample.
# Write your attempt here.



# 10:40–11:05   Choose a visual sequence ----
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



# 11:05–11:30   Make the report auditable ----
# Predict · If your input uses several rows per title, should a title-level uniqueness
# check pass?


# Try · Save a copy beside data. Replace the example with your own question, source,
# code, figure, check, implications and credit. Render in a fresh session. For an
# intentionally different unit, write an appropriate test and explain it.
# Write your attempt here.



# 11:30–11:50   Review another team’s work ----
# Predict · Which claim would an informed skeptic challenge first?


# Try · Exchange drafts. For each criterion, label one item clear or needs work and
# identify a line or chart as evidence. Give the team one priority revision, one
# question and one result you verified independently.
# Write your attempt here.



# 11:50–12:15   Rehearse with a timer ----
# Predict · Which sentence will you drop if the opening runs long?


# Try · Draft a speaking order. Run two complete ten-minute rounds with different
# listeners and reserve five minutes for edits. Record the end time, first unclear term
# and one audience question from each round.
# Write your attempt here.



# 12:15–12:30   Freeze a reproducible draft ----
# Predict · Does the presentation use numbers from the latest render?


# Try · Compare every displayed number with your report. Save a contribution record and
# disclose AI use and checks. Give one teammate the job of opening the files on a second
# machine or in a clean folder.
# Write your attempt here.



# Stretch · Only if prediction answers a separate reader need, compare a model and a
# transparent baseline on the same held-out cases. State what was known at prediction
# time. Complexity alone earns no extra credit.
# Submit · Near-final Quarto report and presentation draft. Keep your reproducible code,
# peer feedback, one revision and the result of a sensitivity check with the draft.
# Exit · A headline stays positive after reweighting, but the gap halves. What should
# you report?
