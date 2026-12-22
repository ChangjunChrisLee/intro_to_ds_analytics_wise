# Day 7 · Prediction Without the Hype
#
# R help · https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day7/r-day7
# R for Data Science (2e)
# Define two outcomes · https://r4ds.hadley.nz/logicals.html#if_else
# Count correct predictions · https://r4ds.hadley.nz/logicals.html#sec-numeric-summaries-of-logicals
# Build a wide table · https://r4ds.hadley.nz/data-tidy.html#widening-data
#
# Thursday, 31 December 2026 · Prediction lab, team formation and final project
# brief. Reserve the last 15 minutes for your team.
# Would a rule based only on the clock help a team spot busy rental hours?
# A Seoul bike operations team wants to flag hours that might need extra attention. For
# this exercise, a busy hour means at least 800 recorded rentals across the system. We
# chose this classroom threshold before fitting a model. It is not an official service
# target.
# We will predict a category for a new hour, compare the predictions with a simple guess
# and decide which errors would matter. The records cover December 2017 through November
# 2018. No individual rider is identifiable.
# Start in the WISE project. Work through each block in order. Save your own attempts.


# Identify the answer before building the model ----
# Predict · At 07:55, what can you know about the hour beginning at 08:00?


# Try · Classify the next hour’s clock time, actual rain during that hour, final rental
# count and a forecast issued at 07:45 as available or unavailable. Explain why the
# rental count cannot appear on both sides of the rule.
# Write your attempt here.



# Try a decision tree on paper ----
# Predict · How many errors would an always-quiet rule make?


# Try · Compare two splits on paper. First separate hours before 8 from the rest. Then
# try hours before 9. Write the two leaf predictions and count mistakes for each
# candidate. Trace an unseen 08:00 hour through the first rule.
# Write your attempt here.



# Build one label per operating hour ----
# Predict · How would 799, 800 and 801 be labelled?
library(tidyverse)
raw <- read_csv("data/travel_seoul_bikes.csv", show_col_types = FALSE)
hours <- raw |>
  filter(functioning_day) |>
  transmute(date = as.Date(date), hour,
            actual = factor(if_else(bike_count >= 800, "busy", "quiet"),
                            levels = c("quiet", "busy")))
glimpse(hours)

# Try · Run the code and inspect the types. Explain the difference between `filter()`,
# which changes which rows remain, and `transmute()`, which builds the named columns.
# Write one line to count retained hours.
# Write your attempt here.



# Protect a future test period ----
# Predict · Which table receives the hour beginning on 1 October at midnight if it is
# open?
cutoff <- as.Date("2018-10-01")
train <- hours |> filter(date < cutoff)
test <- hours |> filter(date >= cutoff)
nrow(train)
nrow(test)

# Try · Count both sets. Check that their sizes sum to the operating-hour total and that
# the latest training date is earlier than the earliest test date. Do not inspect the
# test labels yet.
# Write your attempt here.



# Give a simple guess a fair chance ----
# Predict · What kind of error can a constant quiet rule never make?
frequency <- train |> count(actual, sort = TRUE)
frequency
guess <- frequency |> slice_head(n = 1) |> pull(actual)
guess

# Try · Work out its training accuracy as correct guesses divided by all guesses.
# Explain why this is not yet our test score. Draw the two possible mistakes for a busy
# alert.
# Write your attempt here.



# Fit the tree and follow its branches ----
# Predict · Could two leaves make the same prediction but contain different proportions
# of busy hours?
tree <- rpart::rpart(
  actual ~ hour, data = train, method = "class",
  control = rpart::rpart.control(maxdepth = 2, cp = 0, xval = 0)
)
print(tree)
plot(tree, uniform = TRUE, margin = 0.12)
text(tree, use.n = TRUE, all = TRUE, cex = 0.8)
probes <- tibble(hour = c(0, 8, 18))
predict(tree, newdata = probes, type = "class")

# Try · Trace midnight, 08:00 and 18:00 by hand. Ask a partner to read the branch
# questions aloud. Run the three probe predictions after writing your guesses. Explain
# why an hour with a busy prediction can still be quiet.
# Write your attempt here.



# Open the test set once ----
# Predict · Will the training majority necessarily remain equally common in October and
# November?
labels <- predict(tree, newdata = select(test, hour), type = "class")
scored <- test |> mutate(baseline = guess, predicted = labels)
scored |>
  summarise(cases = n(), baseline_correct = sum(baseline == actual),
            tree_correct = sum(predicted == actual),
            baseline_accuracy = mean(baseline == actual),
            tree_accuracy = mean(predicted == actual))

# Try · Compute both percentages from the displayed counts by hand. Write the difference
# in percentage points. Explain why using the same 1,313 hours matters.
# Write your attempt here.



# Count mistakes before recommending an alert ----
# Predict · Which cell contains a missed rush?
scored |>
  count(actual, predicted) |>
  pivot_wider(names_from = predicted, values_from = n, values_fill = 0)

# Try · In a blank script section, calculate the fraction of actual busy hours the tree
# caught. Compare that with the fraction of alerts that were correct. Explain why the
# two denominators differ. Then count mistakes for the baseline.
# Write your attempt here.



# Write a model card and challenge it ----
# Predict · Would you send a truck automatically for every alert?


# Try · Draft the card, trade checks with a partner and revise one recommendation.
# Answer the exit question.
# Write your attempt here.



# Stretch · Assign a cost of one unit per false alarm and three per missed rush.
# Calculate the total for each rule without retraining. Explain how the recommendation
# could change if false alarms cost ten units.
# Submit · Model card. Include the purpose, training and test dates, eligibility rule,
# target threshold, feature, one branch in words, baseline and tree accuracy, one error
# count, a limitation and your deployment recommendation.
# Exit · A teammate proposes adding the total number of rentals for the predicted day.
# Is this safe at 08:00? Suggest a replacement.


# Team formation and final project brief ----
# Form your final project team in the last 15 minutes. Choose a shared place for
# notes and assign someone to record decisions. Each person should suggest a possible
# audience and decision.

# Choose Your Data Story counts for 40% of the course. Use a WISE dataset or propose
# an external public source. Explain one question, support a comparison with a clear
# visual and discuss a limitation. The team showcase on Thursday, 7 January includes
# seven minutes to present and three minutes for questions.

# Prepare one candidate individually on Day 8. Bring your source, question,
# motivation and quality check on Day 9. Teams request approval then. Do not analyze
# an external dataset before instructor approval.
