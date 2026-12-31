# Day 7 · Prediction Without the Hype
#
# R help · https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day7/r-day7
# R for Data Science (2e)
# Define two outcomes · https://r4ds.hadley.nz/logicals.html#if_else
# Count correct predictions · https://r4ds.hadley.nz/logicals.html#sec-numeric-summaries-of-logicals
# Build a wide table · https://r4ds.hadley.nz/data-tidy.html#widening-data
#
# Thursday, 31 December 2026 · Work with your assigned team from the start. Use your
# prediction results on the team decision board from 11:35, then take part in the
# Gallery Walk at 12:15.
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


# 09:00–09:10   Would you buy this AI? ----
# A vendor gets about 65% right by calling every hour quiet. Which busy hours would you catch?
# Your turn
# 1. It’s 07:55. Sort these four into “I know it” and “I don’t know it yet”. The
# clock time, the rain from 8 to 9, the final number of rentals, a forecast from
# 07:45.
# 2. Why can’t the final number of rentals be part of the rule?




# 09:10–09:35   Try a decision tree on paper ----
# Six hours start at 05:00, 06:00, 07:00, 08:00, 09:00 and 10:00. Their rental
# counts are 100, 230, 740, 920, 810 and 610. Label 800 or more as busy. Each leaf
# predicts its majority label. If tied, predict quiet.
# Vote · How many errors would an always-quiet rule make?


# Your turn
# 1. Label the six hours busy or quiet.
# 2. Try the split “before 8”. Count the mistakes.
# 3. Try the split “before 9”. Which one is better?
# 4. Send an 08:00 hour through the better rule.
# Check yourself. The split at 8 makes one mistake. The split at 9 makes two.




# 09:35–09:55   Build one label per operating hour ----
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


# 09:55–10:10   Protect a future test period ----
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


# 10:10–10:30   Give a simple guess a fair chance ----
# Vote · What kind of error can a constant quiet rule never make?
frequency <- train |> count(actual, sort = TRUE)
frequency
guess <- frequency |> slice_head(n = 1) |> pull(actual)
guess

# Your turn
# 1. Calculate how often “always quiet” is right in training.
# 2. Which mistake can it never make? Which one does it always make?
# Check yourself. 4,676 ÷ 7,152 is about 65.4%. That is the AI from 09:00.




# Set the costs before testing ----
# On the six paper hours, the split at 08:00 gives one false alarm. Always quiet
# misses both busy hours. If a missed rush costs 3 points, two misses cost 6. A
# wasted dashboard check might cost 1 point, a wasted truck trip 8. Which rule costs
# less in each setting?
#
# Choose a use and agree on two positive costs before seeing the test results.
# Explain who bears each cost. These are illustrative points. The rental data cannot
# tell us how much a delay or a truck trip costs.

# 10:30–10:40   Break ----

# 10:40–11:15   Fit the tree and follow its branches ----
# At each split, the tree seeks groups with more consistent labels.
# The maximum depth limits how many questions it can ask along a path.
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


# 11:15–11:25   Open the test set once ----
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
# Check yourself. You should get 50.9%, 68.8% and a gap of 18.0 points.
# For the gap, calculate 100 * (904 - 668) / 1313 before rounding.




# 11:25–11:35   Count mistakes before recommending an alert ----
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




# Compare both rules on the same test hours. Each prediction can trigger an
# unnecessary response (false alarm) or fail to flag a busy hour (miss). The
# predicted row below is the tree.
errors <- scored |>
  pivot_longer(c(baseline, predicted),
               names_to = "rule", values_to = "call") |>
  group_by(rule) |>
  summarise(false_alarms = sum(call == "busy" & actual == "quiet"),
            misses = sum(call == "quiet" & actual == "busy"),
            .groups = "drop")
errors

# Baseline has 0 false alarms and 645 misses. Tree has 102 and 307.
# Return to these totals for the 11:35 team mission.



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

# Optional · Compare how many operating hours would be labeled busy at 600, 800 and
# 1,000 rentals. How would a new threshold affect the baseline?

# Team decision board ----

# Day 7 · WISE Team Lab
# https://docs.google.com/presentation/d/1he-RRdFagKZkuLExdlOiZuao02BtHm11BKMzPVAf69c/edit#slide=id.wise7_intro
# 11:35–11:40 · Assign roles for checking the data, operations, costs and riders. A
# fifth person can coordinate. Combine roles as needed and name one editor.
#
# 11:40–11:50 · Check one result independently. How did the two rules perform on the
# same test hours? Which mistakes matter in your setting?
#
# 11:50–12:05 · Use the costs your team agreed on before testing. Replace the two
# example values. Multiply each count by its cost and add. Change just one cost and
# compare again.
fp_cost <- 5  # replace with your team's assumption
fn_cost <- 3  # replace with your team's assumption
errors |>
  mutate(total_cost = fp_cost * false_alarms +
                      fn_cost * misses)

# With the example values 5 and 3, the baseline costs 1,935 points and the tree
# costs 1,431. What changes if only the false alarm cost rises to 10?
#
# 12:05–12:15 · Post one slide. Pick Day 7 and your team number, then add members.
# Recommend deploy, reject or deploy with conditions for review or dispatch. Show
# both costs, a test result and what changed in your second scenario. Name a
# limitation and one extra measurement or safeguard. Citywide rentals cannot tell a
# driver which station needs a truck.
#
# 12:15–12:20 · Gallery Walk. Visit the next two team numbers, wrapping from Team 10
# to Team 1. Leave one question about evidence or costs on each slide. If commenting
# is unavailable, bring the questions to the discussion. Edit only your team’s
# slide.
#
# 12:20–12:25 · Discuss one challenge as a class. Keep your slide and comments. No
# separate upload.

# 12:25–12:30 · Before you leave, agree where to keep drafts. On 7 January your team
# has seven minutes to present and three minutes for questions. The final team
# project and presentation count for 40%.
#
# On Day 8, watch both recordings. Individually bring a question, source and date,
# reason it matters, unit and quality check for Day 9. Wait for approval before
# analyzing external data.
#
# Exit · A teammate wants to use total rentals for the predicted day. Is that known
# at 08:00? Suggest one usable alternative.
