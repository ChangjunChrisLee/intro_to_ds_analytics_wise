# Day 9 · Checking AI Answers with Data · Recall practice
# Monday, 4 January 2027 · Live class. Audit the simulated AI response using Seoul
# bike data. Bring your individual candidate for the team approval discussion in the
# last hour, 11:30–12:30.
# Simulated reply to audit · “Seoul averaged 704.6 rentals per operating hour. The
# 295 zero hours show that nobody wanted bikes. Stations near universities were
# busiest. The 18:00 peak proves students commute home then.”
# Work from the questions. Use the lesson if stuck.
# Files: data/travel_seoul_bikes.csv

# 09:00–09:15   Audit 1 · Mark the claims ----
# Create a four-row audit note. For each claim write a required field, a calculation or
# comparison, and your provisional verdict. Keep the first version to compare with your
# final decision.



# 09:15–09:30   Audit 1 lab · Check the available evidence ----
# Run the check. Write your own vector that tests for `age`, `trip_purpose` and `date`.
# Write the earliest and latest dates and state the geographic unit in words.



# 09:30–09:45   Audit 2 · Reproduce before repairing ----
# Calculate both toy means. Reproduce the assistant’s number in R. Then check whether
# ignoring missing values changes the result. State exactly which hours your first
# number includes.



# 09:45–10:00   Audit 2 lab · Find the missing condition ----
# Write a fresh pipeline to store only operating hours. Summarize their count, sum and
# mean. Compare with the full file and explain why one number stays fixed. Document the
# rule even if a shortcut happens to give the same result.



# 10:00–10:10   Audit 3 · Verify by a second route ----
# Run the independent check. Calculate the change in rentals per hour and write a
# revised sentence reporting both averages. Explain why the change cannot be called a
# gain caused by opening longer.



# 10:10–10:20   Audit 3 lab · Debug a convincing peak ----
# Run the suggested total. Then independently rank mean rentals by clock hour, carrying
# along the number of observations. Keep ties. Report the largest mean and remove the
# unsupported explanation about students.



# 10:20–10:30   Audit 4 · Ask for help without sharing records ----
# Write a prompt asking for an explanation of why a mean is wrong. Use only made-up
# rows. Run the toy example yourself. Add an open hour with zero rentals and compare a
# status filter with a positive-count filter. You do not need to send the prompt.



# Audit 4 lab · Attribute and revise ----
# Return to the four original claims. Assign a verdict to each. Write a corrected
# statement and name the evidence a station-level decision would require. Include your
# own AI-use disclosure.

# Check one corrected sentence before the break. State the period, unit, denominator
# and corrected result. Keep your four verdicts, R checks, data credit and AI
# disclosure. Tell a partner which check you will reuse.

# Optional check 1 · Does the 18:00 peak hold for both weekday and weekend hours?
# Predict first. Calculate the hourly means on operating dates. Keep the peak for
# each group in peaks with weekend (TRUE on Saturday and Sunday), hour and average.
# Can these rows identify students?

# Optional check 2 · How do wet and dry hours compare? Save rain_check with rain
# (TRUE when rainfall_mm > 0) and average. After checking the two means, add a
# filter for hour == 18 in a separate copy. Would your sentence still hold?

# Optional · Give each of the 24 clock-hour means equal weight. Does that result
# match the average of all operating hours? Why might they differ?

# 10:30–10:40   Break ----

# Group hours without a target label ----
# 10:40–10:55 · On Day 7 we predicted a known label. Here we give each clock hour
# two coordinates, its mean rentals on weekdays and weekends. Which hours look
# alike? Compare 08:00 and 19:00 first.

# 10:55–11:15 · Choose K. Start with centers at 04:00 and 18:00, then add noon.
# Assign each point to its nearest center. Replace each center with its group
# average and repeat until the assignments settle.

# 11:15–11:30 · Check the two plots. With K = 2, 08:00 and 19:00 are together. With
# K = 3, they split. Which coordinate explains the split? Pick one grouping for a
# service briefing and name its limit. There are no true group labels to score.
# These data cannot tell us who rode or why. Clustering is optional for the final
# project.

# Day 9 · Team work and Gallery Walk ----

# Day 9 · WISE Team Lab
# https://docs.google.com/presentation/d/1he-RRdFagKZkuLExdlOiZuao02BtHm11BKMzPVAf69c/edit#slide=id.wise9_intro

# 11:30–11:55 · Compare the ideas you brought from Day 8. Choose a reader and a
# question worth answering. From 11:45, ask the instructor to review the question
# and source. For external data, check the documentation, permissions, size and
# fields. Use only the WISE example while waiting for approval.

# 11:55–12:00 · Post one slide for Day 9. Choose your team number and add members.
# Show the reader, question, reason, source, snapshot date, unit, fields and first
# quality check. Mark the approval status as pending until confirmed. Keep earlier
# slides intact.

# 12:00–12:10 · Gallery Walk. Give five minutes to each of the next two team
# numbers. After Team 10, continue with Team 1. Ask which field supports the
# proposed comparison. Leave one comment on each slide. If comments are unavailable,
# give the teams your questions directly.

# 12:10–12:25 · Use the comments to revise the question or explain why it stands.
# Confirm the approval status with the instructor. If still pending, ask for a WISE
# fallback before analyzing data.

# 12:25–12:30 · Save the source, decision, revision and first check for Day 10.
# Agree who will open the file. No separate upload today.

# Exit · An AI assistant invents a station map from the same file. What evidence
# would you need before using it?
