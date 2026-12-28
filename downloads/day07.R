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
# Hints and answers are on the lesson page.

# Self-check. It prints OK or Not yet. Nothing is recorded or sent.
check <- function(label, ok) {
  passed <- tryCatch(isTRUE(ok), error = function(e) FALSE)
  message(if (passed) "OK       " else "Not yet  ", label)
}


# Would you buy this AI? ----
# Your turn
# 1. It’s 07:55. Sort these four into “I know it” and “I don’t know it yet”. The
# clock time, the rain from 8 to 9, the final number of rentals, a forecast from
# 07:45.
# 2. Why can’t the final number of rentals be part of the rule?




# Try a decision tree on paper ----
# Vote · How many errors would an always-quiet rule make?


# Your turn
# 1. Label the six hours busy or quiet.
# 2. Try the split “before 8”. Count the mistakes.
# 3. Try the split “before 9”. Which one is better?
# 4. Send an 08:00 hour through the better rule.
# Check yourself. The split at 8 makes one mistake. The split at 9 makes two.




# Build one label per operating hour ----
# Vote · How would 799, 800 and 801 be labelled?
library(tidyverse)
raw <- read_csv("data/travel_seoul_bikes.csv", show_col_types = FALSE)
hours <- raw |>
  filter(functioning_day) |>
  transmute(date = as.Date(date), hour,
            actual = factor(if_else(bike_count >= 800, "busy", "quiet"),
                            levels = c("quiet", "busy")))
glimpse(hours)

# Your turn
# 1. Run the code. Which rows did `filter()` remove?
# 2. Which columns did `transmute()` keep?
# 3. Write one line that counts the rows in `hours`.
# Check yourself. `hours` has 8,465 rows. 799 is quiet. 800 and 801 are busy.



check("8,465 operating hours", nrow(hours) == 8465)

# Level up. We chose 800 as “busy”. If we chose 1,000, would there be more busy
# hours or fewer? Would “always quiet” look better or worse?



# Advanced 1. Let R find the best split. Put the six toy hours in a table. For every
# cut from 6 to 10, count the mistakes. Which cut wins?
# Check yourself. The cut at 8 wins with one mistake.


check("The best cut is 8", splits$cut[which.min(splits$errors)] == 8)

# Advanced 2. Where would you cut the day? Before we let R build a tree, look for
# yourself. For dates before 1 October, find the share of busy hours for each clock
# hour and draw it. Where would you put your one question?
# Check yourself. 18:00 is highest, with about 61% busy.


check("18:00 is the busiest clock hour", by_clock$hour[which.max(by_clock$share)] == 18)


# Protect a future test period ----
# Vote · Which table receives the hour beginning on 1 October at midnight if it is
# open?
cutoff <- as.Date("2018-10-01")
train <- hours |> filter(date < cutoff)
test <- hours |> filter(date >= cutoff)
nrow(train)
nrow(test)

# Your turn
# 1. Count both tables. Do they add up to all operating hours?
# 2. Find the last training date and the first test date.
# 3. Don’t look at the test answers yet. Why not?
# Check yourself. You should have 7,152 training hours and 1,313 test hours.



check("Nothing lost in the split", nrow(train) + nrow(test) == nrow(hours))


# Give a simple guess a fair chance ----
# Vote · What kind of error can a constant quiet rule never make?
frequency <- train |> count(actual, sort = TRUE)
frequency
guess <- frequency |> slice_head(n = 1) |> pull(actual)
guess

# Your turn
# 1. Calculate how often “always quiet” is right in training.
# 2. Which mistake can it never make? Which one does it always make?
# Check yourself. 4,676 ÷ 7,152 is about 65.4%. That is the AI from 09:00.




# Fit the tree and follow its branches ----
# Vote · Could two leaves make the same prediction but contain different proportions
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

# Your turn
# 1. Trace midnight, 08:00 and 18:00 through the tree by hand.
# 2. Run the three predictions. Were you right?
# 3. Find a leaf that says “busy” but still contains many quiet hours.
# Check yourself. R predicts quiet, quiet and busy.



check("Tree predicts quiet, quiet, busy", identical(as.character(predict(tree, probes, type = "class")), c("quiet", "quiet", "busy")))

# Level up. Two leaves both say “quiet”. Which one would you trust more?



# Advanced 1. Does a deeper tree learn more? Fit a second tree with `maxdepth = 3`.
# Compare the training accuracy of both trees. Don’t touch the test data.
# Check yourself. You should get about 68.5% and 68.9%.


check("The deeper tree is slightly better in training", accuracy(tree3) > accuracy(tree))

# Advanced 2. Can you replace the AI with one line? Write a rule with `if_else()`
# that makes exactly the same predictions as the tree. Check it on all the training
# hours.
# Check yourself. Your rule agrees with the tree on 100% of the training hours.


check("Your rule matches the tree", mean(my_rule == predict(tree, train, type = "class")) == 1)


# Open the test set once ----
# Vote · Will the training majority necessarily remain equally common in October and
# November?
labels <- predict(tree, newdata = select(test, hour), type = "class")
scored <- test |> mutate(baseline = guess, predicted = labels)
scored |>
  summarise(cases = n(), baseline_correct = sum(baseline == actual),
            tree_correct = sum(predicted == actual),
            baseline_accuracy = mean(baseline == actual),
            tree_accuracy = mean(predicted == actual))

# Your turn
# 1. Turn 668 and 904 into percentages by hand.
# 2. How many percentage points is the tree ahead?
# 3. Why must both rules face the same 1,313 hours?
# Check yourself. You should get 50.9%, 68.9% and a gap of 18.0 points.




# Count mistakes before recommending an alert ----
# Vote · Which cell contains a missed rush?
scored |>
  count(actual, predicted) |>
  pivot_wider(names_from = predicted, values_from = n, values_fill = 0)

# Your turn
# 1. Of all busy hours, what share did the tree catch?
# 2. Of all alerts, what share was right?
# 3. Why are the two answers so different?
# Check yourself. The tree caught 52.4% of the busy hours. 76.8% of its alerts were
# right.




# Level up. A false alarm costs 1 and a missed rush costs 3. Which rule is cheaper?
# What if a false alarm costs 10?



# Advanced 1. What does the clock not know? Go back to the raw data before October.
# For 8:00, find the share of busy hours on weekdays and at weekends.
# Check yourself. About 58% on weekdays and 11.5% at weekends.


check("Weekday share is about 58", round(max(eight$busy_share)) == 58)

# Advanced 2. Which clue helps the tree most? Give the tree one extra column, first
# the day type, then the season. Keep `maxdepth = 2` and compare training accuracy.
# Guess the winner first.
# Check yourself. With the day type you stay at about 68.5%. With the season you
# reach about 80.9%.


check("Season helps most", which.max(clue_scores) == 3)


# Write a model card and challenge it ----
# Vote · Would you send a truck automatically for every alert?


# Your turn
# 1. Write a model card in five lines. What it is for. What it knows. How it was
# tested. What it misses. What you would do with an alert.
# 2. Swap with a partner. They check one number.
# 3. Go back to 09:00. What would you ask the start-up now?


# Further study · Move the line · What if “busy” meant 600 or 1,000? ----
# For the cut-offs 600, 800 and 1,000, find the share of operating hours that would
# be busy.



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
