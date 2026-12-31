# Day 6 · Data Detective Challenge · Recall practice
# Work individually. Compare two groups on one chart. Verify one number a second way
# and explain one choice you changed or kept. Use the current Day 6 checklist.
# https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day6/finish6
# Choose ONE format for the same credit. Keep the ZIP at or below 10 MB.
# Recommended Quarto: detective.qmd + detective.html (self-contained).
# Traditional: one-page story.pdf + chart.png + detective.R.
# Leave out the CSV, demo and starter files. You may submit after class.
# Quarto starter: https://changjunchrislee.github.io/intro_to_ds_analytics_wise/downloads/WISE_Day06_Quarto_Starter.zip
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




# 09:49–09:55   Turn the same analysis into a Quarto report ----
# Open demo_cars.qmd in RStudio. Render runs the R chunks and inserts calculated
# values into the prose. Inspect the chart and the median gap in the HTML.
# Change only comparison <- "suv" to comparison <- "midsize" and render again.
# The second group changes from 62 SUVs to 41 midsize cars. The gap changes
# from 9.5 mpg to 0 mpg. Reread the headline and revise the words yourself.
# The demo is practice. Keep it out of your assignment ZIP.
# https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day6/q6-quarto

# 09:55–10:10   Inspect the case file ----
# Locate the two largest review counts and compare their positive shares. Make a private
# list of fields needed for one question below. Explain why blank release years might
# matter for one comparison and be irrelevant to another.



# 10:10–10:25   Timed investigation I · Commit to a question ----
# Open detective.qmd or start detective.R beside WISE.Rproj. Use your own code.
# Work independently for 90 minutes,
# pausing for the break. Read data/games_steam.csv. Compare games released before
# 2016 with those from 2016 onward. Pick Route A (positive percentage per game) or B
# (reviews per game). Explain which statistic best describes a typical game. Save a
# draft by 11:50.
# Spend five minutes writing a question with a sample, group and measured quantity.
# Sketch one possible chart. Spend the remaining time drafting a rule for keeping rows
# and a result that would challenge your expectation.



# 10:25–10:50   Timed investigation II · Audit the table ----
# Use a fresh R chunk or a blank section of the script. Produce one audit table, one analysis table and an
# inclusion note. Check that the two groups together account for every retained title.



# 10:50–11:00   Break ----
# Save your work. The investigation clock pauses for ten minutes.


# 11:00–11:30   Timed investigation III · Build the evidence ----
# Quarto: print the plot in a chunk. Traditional: save chart.png with ggsave().
# Report percentage gaps in percentage points and count gaps in reviews.
# Write the summary from memory, check it and draw the chart. Add an informative title
# and source. Check the chart in the HTML or PNG. Use the final five minutes to verify
# that the label names the statistic actually calculated.



# 11:30–11:50   Timed investigation IV · Explain the result ----
# Write the caption and a limitation. Render the report or restart R
# and run the script from the beginning. Record the first error, if any, and its fix.
# Save your own draft by 11:50. Check one number next.

# 11:50–12:00   Check one number independently ----
# Choose one number from your story. Use the original data and a different route to
# recalculate it, such as filtering to one period first. Compare both values. Record
# the number, the method and whether they agree. If they differ, check your groups,
# missing values and units before revising.


# 12:00–12:10   Write for your reader ----
# A driver asks which cars to short-list. An analyst asks how the gap was computed.
# In the SUV comparison, a driver might read "The typical compact went 9.5 miles
# farther per gallon on the highway." An analyst needs the group medians and
# counts: 27 mpg for 47 compacts and 17.5 mpg for 62 SUVs. Both accounts are
# limited to the 1999 and 2008 configurations in this table. After switching to
# midsize cars, the medians tie. An inline value updates when rendered. Review
# the words "farther" and the group label as well.
#
# For the games club, give your question and headline, statistic and rationale,
# chart with units, both group sizes and results, direction and gap, source,
# inclusion rule and one limit. Explain how you checked one result in R and
# what you changed or kept and why. Name the AI tool, purpose and result you
# verified, or write "No AI used."
#
# 12:10–12:25   Render or rerun ----
# Quarto (recommended). In detective.qmd write your own analysis, number check
# and short English report. Show your plot and at least one inline R result.
# Keep embed-resources: true under format: html as in the template. Click
# Render. Open detective.html on its own and verify the chart, numbers and words.
# Traditional (same credit). In WISE.Rproj restart R, run detective.R from
# the top and confirm the two counts, statistics and gap. Open the new chart.png
# and compare it with your one-page English story.pdf. You may use the Word
# template. Either format must reproduce the analysis from data/games_steam.csv.

# Stretch · Change only the cutoff to before 2015 versus 2015 onward. Repeat the summary
# for both outcomes. Do the directions of the median differences survive? Report both
# cutoffs even if one contradicts your first headline.

# 12:25–12:30   Check your files and review the upload steps ----
# Upload one StudentID_D6.zip by 11:59 p.m. KST on Saturday, 2 January 2027.
# Sign in with Google and open the Day 6 form.
# https://docs.google.com/forms/d/e/1FAIpQLSe_ORmTDQhQvb_tpi812ni0D2f9EveHUpX8jjSwZZmPd0d2DA/viewform
# Replace StudentID with your ID.
# Choose ONE format for the same credit. Keep the ZIP at or below 10 MB.
# Recommended Quarto: detective.qmd + detective.html (self-contained).
# Traditional: one-page story.pdf + chart.png + detective.R.
# Leave out the CSV, demo and starter files. You may submit after class.
# Attach one ZIP. Click Submit and wait for confirmation.


# Exit · An editor claims that an earlier launch causes a game to get more reviews.
# What evidence would distinguish launch timing from time available to accumulate
# reviews?
