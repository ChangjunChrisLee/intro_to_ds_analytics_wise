# Day 6 · Data Detective Challenge · Recall practice
# Work from the questions. Use the lesson if stuck.
# Files: data/games_steam.csv

# 09:00–09:15   Separate volume from approval ----
# A has 90 positive reviews out of 100, and B has 800 out of 1,000.
# Calculate both percentages. Pool the two games, divide total positives by total
# reviews, and compare that answer with the average of the two game percentages. Write
# down whose experience each number summarizes.



# 09:15–09:35   Rehearse on a different dataset ----
# Run the example. Change both the summary and chart to compare `class`. Match one
# printed median to its line in the plot. Update the horizontal label. Close the example
# before the timed investigation.



# 09:35–09:55   Live demonstration · Compact cars and SUVs ----
# Open Day06_Live_Demo.R. After the demonstration, try the following from memory.
# Keep compact and suv rows in ggplot2::mpg. Count each group, find both median
# highway ratings and their difference, and draw a boxplot of the records. Check the
# SUV median from the original table and revise the claim that every compact beats
# every SUV.




# 09:55–10:10   Inspect the case file ----
# Locate the two largest review counts and compare their positive shares. Make a private
# list of fields needed for one question below. Explain why blank release years might
# matter for one comparison and be irrelevant to another.



# 10:10–10:25   Timed investigation I · Commit to a question ----
# Start a new detective.R alongside WISE.Rproj. Work independently for 90 minutes,
# pausing for the break. Read data/games_steam.csv. Compare games released before
# 2016 with those from 2016 onward. Pick Route A (positive percentage per game) or B
# (reviews per game). Explain which statistic best describes a typical game. Save a
# draft by 11:50.
# Spend five minutes writing a question with a sample, group and measured quantity.
# Sketch one possible chart. Spend the remaining time drafting a rule for keeping rows
# and a result that would challenge your expectation.



# 10:25–10:50   Timed investigation II · Audit the table ----
# Use a blank section of the script. Produce one audit table, one analysis table and an
# inclusion note. Check that the two groups together account for every retained title.



# 10:50–11:00   Break ----
# Save your work. The investigation clock pauses for ten minutes.


# 11:00–11:30   Timed investigation III · Build the evidence ----
# Save chart.png. Use percentage points for the difference between percentages and
# reviews for the difference between counts.
# Write the summary from memory, check it and draw the chart. Add an informative title
# and source. Save a named plot with `ggsave()`. Use the final five minutes to verify
# that the label names the statistic actually calculated.



# 11:30–11:50   Timed investigation IV · Explain the result ----
# Write the caption and a limitation. Close your script, restart R, reopen the project
# and run your own file from the beginning. Record the first error, if any, and its fix.
# Save your own draft by 11:50. Check one number next.

# 11:50–12:00   Check one number independently ----
# Choose one number from your story. Use the original data and a different route to
# recalculate it, such as filtering to one period first. Compare both values. Record
# the number, the method and whether they agree. If they differ, check your groups,
# missing values and units before revising.


# 12:00–12:25   Revise and rerun ----
# Compare the chart with the numbers. Record one change to the wording or chart, or
# explain why you kept it. Give your data source and inclusion rule. Restart R and
# run detective.R in WISE.Rproj. Check that it prints both group sizes and
# statistics plus the gap, then creates a fresh chart.png. Open the exported image
# and your final story.pdf.


# Use WISE_Day06_Story_Template.docx or the same layout. Your one-page English story
# needs a headline, a question, the chart, both group sizes and results, and the
# source and sample decisions. In three or four sentences explain your statistic,
# the direction and size of the gap and one limitation. Include your number check
# and revision. Name any AI tool, its role and one result you verified in R, or
# write "No AI used."

# Stretch · Change only the cutoff to before 2015 versus 2015 onward. Repeat the summary
# for both outcomes. Do the directions of the median differences survive? Report both
# cutoffs even if one contradicts your first headline.

# 12:25–12:30   Check your files and review the upload steps ----
# Upload one StudentID_D6.zip by 11:59 p.m. KST on Saturday, 2 January 2027.
# Sign in with Google and open the Day 6 form.
# https://docs.google.com/forms/d/e/1FAIpQLSe_ORmTDQhQvb_tpi812ni0D2f9EveHUpX8jjSwZZmPd0d2DA/viewform
# Replace StudentID with your ID. Include only story.pdf, chart.png and detective.R.
# Attach one ZIP. Click Submit and wait for confirmation.
# Leave out the CSV and the car demonstration.


# Exit · An editor claims that an earlier launch causes a game to get more reviews.
# What evidence would distinguish launch timing from time available to accumulate
# reviews?
