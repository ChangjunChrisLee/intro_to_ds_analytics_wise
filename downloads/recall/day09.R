# Day 9 · AI-Assisted and Responsible Data Analysis · Recall practice
# Monday, 4 January 2027 · Live class. Audit the simulated AI response using Seoul
# bike data. Bring your individual candidate for the team approval discussion in the
# last 20 minutes.
# Simulated reply to audit · “Seoul averaged 704.6 rentals per operating hour. The
# 295 zero hours show that nobody wanted bikes. Stations near universities were
# busiest. The 18:00 peak proves students commute home then.”
# Work from the questions. Use the lesson if stuck.
# Files: data/travel_seoul_bikes.csv

# Audit 1 · Mark the claims ----
# Create a four-row audit note. For each claim write a required field, a calculation or
# comparison, and your provisional verdict. Keep the first version to compare with your
# final decision.



# Audit 1 lab · Check the available evidence ----
# Run the check. Write your own vector that tests for `age`, `trip_purpose` and `date`.
# Write the earliest and latest dates and state the geographic unit in words.



# Audit 2 · Reproduce before repairing ----
# Calculate both toy means. Reproduce the assistant’s number in R. Then check whether
# ignoring missing values changes the result. State exactly which hours your first
# number includes.



# Audit 2 lab · Find the missing condition ----
# Write a fresh pipeline to store only operating hours. Summarize their count, sum and
# mean. Compare with the full file and explain why one number stays fixed. Document the
# rule even if a shortcut happens to give the same result.



# Audit 3 · Verify by a second route ----
# Run the independent check. Calculate the change in rentals per hour and write a
# revised sentence reporting both averages. Explain why the change cannot be called a
# gain caused by opening longer.



# Audit 3 lab · Debug a convincing peak ----
# Run the suggested total. Then independently rank mean rentals by clock hour, carrying
# along the number of observations. Keep ties. Report the largest mean and remove the
# unsupported explanation about students.



# Audit 4 · Ask for help without sharing records ----
# Write a prompt asking for an explanation of why a mean is wrong. Use only made-up
# rows. Run the toy example yourself. Add an open hour with zero rentals and compare a
# status filter with a positive-count filter. You do not need to send the prompt.



# Audit 4 lab · Attribute and revise ----
# Return to the four original claims. Assign a verdict to each. Write a corrected
# statement and name the evidence a station-level decision would require. Include your
# own AI-use disclosure.



# Independent check · Submit the audit ----
# Rerun the script and reconcile your note. Reflect on one risk you initially missed and a specific safeguard you will use for your final
# project.



# Stretch · Calculate the mean of the 24 clock-hour means and compare it with the
# operating-hour mean. Explain why giving each clock hour equal weight can differ from
# giving each observed hour equal weight.
# Submit · AI verification note and responsible-use reflection. For each original claim
# record the test, result, verdict and correction. Include your rerunnable R checks,
# data credit, disclosure and a privacy or bias safeguard.
# Exit · An AI assistant invents a station map from the same file. What would you ask
# for before using it?


# Team question approval ----
# Use the last 20 minutes for your team proposal. Compare Day 8 candidates and select
# one question your team can answer. Document the dataset and source, the question
# and why it matters. Explain one planned quality check.

# For external proposals, show the public source, terms of use, size and variable
# descriptions. Ask the instructor to review the question and source. Record approval
# or requested changes, the review date and the next step. While approval is pending,
# use only a WISE sample. Do not begin external data analysis before approval.
