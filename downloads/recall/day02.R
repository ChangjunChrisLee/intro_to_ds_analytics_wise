# Day 2 · From Messy to Tidy · Recall practice
# Work from the questions. Use the lesson if stuck.
# Files: data/survey.csv, data/countries.csv

# 09:00–09:10   Decide what counts as an answer ----
# Draw six rows. Give each row a yes, no or unknown label. Compare the proportion among
# usable answers with the lowest and highest possible proportions among all six. Ask a
# partner to challenge your denominator.



# 09:10–09:25   Read a pipe one verb at a time ----
# Run the first small preview and point to a row and a column. Then run the assignment
# as one expression. Change the category to `compact`, add `manufacturer` as a third
# column and store the result under a fresh name. Read both dimensions aloud.



# 09:25–09:45   Import without losing the original answers ----
# Compare the first six entries with your paper labels. In RStudio, click the imported
# table in the Environment pane and locate the question mark. On a blank line write a
# command that shows the last three records. Record the number of rows in each input and
# the exact names of the two code columns.



# 09:45–10:05   Count duplicates before deciding what to remove ----
# Work in pairs. One person checks why S05 is safe to collapse. The other writes the
# repeated-ID test again using `people`. Swap roles and discuss what you would do if one
# of the two values had been 12 instead of 120. Start the quality log with your
# decision.



# 10:05–10:30   Separate meaning from spelling ----
# Run each count first. Circle unexpected text formats. Write a three-column comparison
# of ID, old country code and new code from memory. Trace S03 and S18 on paper through
# each new field. Write a second filter that finds reported zeros. Explain why they
# should stay.



# 10:40–11:05   Distinguish an impossible response from a missing one ----
# Make a paper trace for S01, S06, S18 and S24. Write a filter for people with a usable
# answer of exactly zero. Then remove the exclamation mark from the range test in a
# temporary copy of the code. Predict the mistake and check the status counts. Keep the
# original `checked` object for the next steps.



# 11:05–11:25   Match people to country labels ----
# Use a blank line to compare `inner_join()` with `left_join()` by row count. Write down
# the lost ID. Sketch what would happen if the lookup contained two rows for KR. Decide
# whether you would trust an overall mean computed after that join.



# 11:25–11:45   Test the majority claim with a transparent denominator ----
# Compute the fraction on paper from `count(hour)` and check the summary. Then test a
# skeptical editor’s wording, “more than one hour”. Change the comparison in a fresh
# pipeline and report the difference. Identify every ID that changed classification.



# 11:45–12:05   Start again from a blank script ----
# Close the example. Starting from `clean`, keep only verified country names. For each
# country, report total respondents, usable durations and average minutes among usable
# answers. Compare the usable counts with the 22 in the overall headline. Explain the
# difference to a classmate without reading your script.



# 12:05–12:20   Verify the file a partner will open ----
# Exchange the exported table and the quality log with a partner. Ask them to trace the
# original entry for S24 and to reproduce the 60-minute count from `saved` alone. Write
# one correction or clarification in the log.



# 12:20–12:30   Decide what the coordinator can publish ----
# Write the lowest and highest feasible fractions among all 25 respondents. Give the
# coordinator one sentence they can defend, followed by one uncertainty. Finish the
# quality log, then answer the individual exit question.



# Stretch · The coordinator proposes filling every unavailable duration with zero.
# Without changing `clean`, compare `mean(clean$minutes, na.rm = TRUE)` with
# `mean(replace_na(clean$minutes, 0))`. Explain which assumption changes, then propose
# one improvement to the survey form that would reduce future cleaning.
# Keep · Save `survey_clean.csv` and a brief quality log. For each issue, record an
# example ID, your decision, the number of affected records and a check. Cover the
# export retry, country spelling and unmatched code, missing responses, the out-of-range
# value and genuine zeros. End with your headline, denominator, uncertainty and one peer
# clarification. Keep the script so you can reproduce the export.
# Show your work in class and keep a local copy. No separate upload.
# Exit · A new respondent reports 0 minutes and gives an unknown country code. What
# happens to the overall usable denominator, the count reaching at least one hour and
# the named-country comparison? Explain each change in plain language.
