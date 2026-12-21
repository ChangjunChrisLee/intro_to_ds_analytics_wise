# Day 7 · Prediction Without the Hype · Recall practice
# Thursday, 31 December 2026 · Prediction lab, team formation and final project
# brief. Reserve the last 15 minutes for your team.
# Work from the questions. Use the lesson if stuck.
# Files: data/travel_seoul_bikes.csv

# Identify the answer before building the model ----
# Classify the next hour’s clock time, actual rain during that hour, final rental count
# and a forecast issued at 07:45 as available or unavailable. Explain why the rental
# count cannot appear on both sides of the rule.



# Try a decision tree on paper ----
# Compare two splits on paper. First separate hours before 8 from the rest. Then try
# hours before 9. Write the two leaf predictions and count mistakes for each candidate.
# Trace an unseen 08:00 hour through the first rule.



# Build one label per operating hour ----
# Run the code and inspect the types. Explain the difference between `filter()`, which
# changes which rows remain, and `transmute()`, which builds the named columns. Write
# one line to count retained hours.



# Protect a future test period ----
# Count both sets. Check that their sizes sum to the operating-hour total and that the
# latest training date is earlier than the earliest test date. Do not inspect the test
# labels yet.



# Give a simple guess a fair chance ----
# Work out its training accuracy as correct guesses divided by all guesses. Explain why
# this is not yet our test score. Draw the two possible mistakes for a busy alert.



# Fit the tree and follow its branches ----
# Trace midnight, 08:00 and 18:00 by hand. Ask a partner to read the branch questions
# aloud. Run the three probe predictions after writing your guesses. Explain why an hour
# with a busy prediction can still be quiet.



# Open the test set once ----
# Compute both percentages from the displayed counts by hand. Write the difference in
# percentage points. Explain why using the same 1,313 hours matters.



# Count mistakes before recommending an alert ----
# In a blank script section, calculate the fraction of actual busy hours the tree
# caught. Compare that with the fraction of alerts that were correct. Explain why the
# two denominators differ. Then count mistakes for the baseline.



# Write a model card and challenge it ----
# Draft the card, trade checks with a partner and revise one recommendation.
# Answer the exit question.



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
