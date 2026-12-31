# Day 7 · Prediction Without the Hype · Recall practice
# Thursday, 31 December 2026 · Work with your assigned team from the start. Use your
# prediction results on the team decision board from 11:35, then take part in the
# Gallery Walk at 12:15.
# Work from the questions. Use the lesson if stuck.
# Files: data/travel_seoul_bikes.csv

# 09:00–09:10   Identify the answer before building the model ----
# Classify the next hour’s clock time, actual rain during that hour, final rental count
# and a forecast issued at 07:45 as available or unavailable. Explain why the rental
# count cannot appear on both sides of the rule.



# 09:10–09:35   Try a decision tree on paper ----
# Six hours start at 05:00, 06:00, 07:00, 08:00, 09:00 and 10:00. Their rental
# counts are 100, 230, 740, 920, 810 and 610. Label 800 or more as busy. Each leaf
# predicts its majority label. If tied, predict quiet.
# Compare two splits on paper. First separate hours before 8 from the rest. Then try
# hours before 9. Write the two leaf predictions and count mistakes for each candidate.
# Trace an unseen 08:00 hour through the first rule.



# 09:35–09:55   Build one label per operating hour ----
# Run the code and inspect the types. Explain the difference between `filter()`, which
# changes which rows remain, and `transmute()`, which builds the named columns. Write
# one line to count retained hours.



# 09:55–10:10   Protect a future test period ----
# Count both sets. Check that their sizes sum to the operating-hour total and that the
# latest training date is earlier than the earliest test date. Do not inspect the test
# labels yet.



# 10:10–10:30   Give a simple guess a fair chance ----
# Work out its training accuracy as correct guesses divided by all guesses. Explain why
# this is not yet our test score. Draw the two possible mistakes for a busy alert.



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
# Trace midnight, 08:00 and 18:00 by hand. Ask a partner to read the branch questions
# aloud. Run the three probe predictions after writing your guesses. Explain why an hour
# with a busy prediction can still be quiet.



# 11:15–11:25   Open the test set once ----
# Use 668 correct for the baseline and 904 for the tree. Compute both percentages
# from 1,313 hours. Subtract before rounding. Report the difference in
# percentage points. Explain why using the same 1,313 hours matters.



# 11:25–11:35   Count mistakes before recommending an alert ----
# In a blank script section, calculate the fraction of actual busy hours the tree
# caught. Compare that with the fraction of alerts that were correct. Explain why the
# two denominators differ. Then count mistakes for the baseline.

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

# Write a calculation here for each rule and both scenarios.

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
