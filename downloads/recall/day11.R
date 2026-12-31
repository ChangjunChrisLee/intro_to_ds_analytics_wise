# Day 11 · Choose & Build Your Data Story · Part B · Recall practice
# Wednesday, 6 January 2027 · Main team studio. Open your Day 10 draft. If needed,
# consult day11_choose.R for the optional Part A canvas and prototype. Use approved
# data only. Review, revise and rehearse for 7 January.
# Work from the questions. Use the lesson if stuck.
# Files: data/games_steam.csv

# 09:00–09:15   Would your claim survive a different rule?
# Start with yesterday’s feedback. In the film example, the count changed from 89 to
# 60 of 146 when the threshold moved from 10 to 15 points. Would changing the
# summary reverse a comparison?
#
# Open hours.qmd beside data/ in RStudio. Confirm data/travel_seoul_bikes.csv is
# present. Render once with measure set to "mean", then with "median". Compare 19:00
# minus 08:00 on weekdays and weekends. Which sign changes?
# https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day11/b11-1
# https://changjunchrislee.github.io/intro_to_ds_analytics_wise/downloads/data/travel_seoul_bikes.csv

# Use your own Day 10 report throughout the studio. The Steam code below is an
# optional worked example. If you try it, run the games import first. Mark your own
# data source, unit and check in your project.

# 09:15–09:35   Restart and recover ----
# Swap roles. Ask someone other than the original author to regenerate the prototype.
# Record the first mismatch, its cause and the correction. Compare your reproducibility
# check with the WISE example.



# 09:35–10:00   Make the comparison visible ----
# Choose one comparison. Show the eligible counts, the unit and the summary. A
# boxplot uses the individual rows. A two-row summary cannot show how the values
# vary within a group.
# For the Steam example, summarize positive_pct by free or paid status,
# then draw a boxplot from the individual game rows.

# 10:00–10:30   See how weighting changes a question ----
# Calculate both answers before running the code. Then design an extreme case where the
# larger game has the lower rating. Explain which number would help a reader choosing a
# game uniformly at random.



# Separate the effects of two choices ----
# Use the results to calculate three signed differences. Explain the denominator of
# each. Then calculate the programmatically selected difference for the pooled measure
# without relying on row order.



# Run a sensitivity check on your project ----
# Open a blank script. Write your original calculation and an alternative. Change one
# rule, record the retained counts and results, and write one sentence on stability. In
# the rehearsal data, use a minimum of 500,000 reviews as a test of a narrower sample.



# 10:30–10:40   Break ----

# 10:40–11:05   Choose a visual sequence ----
# Place your first chart beside an alternative. Have someone point to the evidence for
# the claim and the place where uncertainty appears. Write your own plot of one check or
# comparison. Remove redundant screens.



# 11:05–11:30   Make the report auditable ----
# Continue in your Day 10 QMD. Trace one result from the input through a filter and
# summary to the chart and sentence. Render in a fresh session. If the result
# changes, explain why. Use team.qmd as an optional example.

# Day 11 · Team work and Gallery Walk ----

# Day 11 · WISE Team Lab
# https://docs.google.com/presentation/d/1he-RRdFagKZkuLExdlOiZuao02BtHm11BKMzPVAf69c/edit#slide=id.wise11_intro

# 11:30–11:45 · Plan the argument. Assign speakers, a timer and someone to question
# the claim. Cover the reader, source, comparison, evidence, limitation and action.
# What would change your mind?
#
# 11:45–11:55 · First rehearsal. Present for seven minutes and take three minutes of
# questions. Record when your first result appears, one unclear term and a question.

# 11:55–12:00 · Post one slide for Day 11. Choose your team number and add members.
# Show the claim, both estimates with n and units, one reason to keep or narrow the
# claim, and a limitation. Reserve the final box for your answer and rehearsal
# times. Keep earlier slides intact.

# 12:00–12:10 · Gallery Walk. Give five minutes to each of the next two team
# numbers. After Team 10, continue with Team 1. Ask which assumption could change
# the conclusion. Point to one of the two estimates. Leave one comment on each
# slide. If comments are unavailable, give the teams your questions directly.

# 12:10–12:15 · Address the hardest question. Write one sentence with a number and
# one with a limitation. Revise the report, talk and team slide together.
#
# 12:15–12:25 · Second rehearsal. Run the seven-minute talk and three minutes of
# questions again. Have another teammate answer the gallery question first. Record
# the actual timing.

# 12:25–12:30 · Check the displayed numbers against the latest report. Save the
# rehearsed slides, QMD, HTML, permitted data or access instructions, credits,
# contributions and AI disclosure. Keep an offline copy and name the person who will
# open it tomorrow. No separate upload today.

# Exit · A headline stays positive after reweighting, but the gap halves. What
# should you report?
