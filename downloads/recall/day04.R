# Day 4 · Comparing People and Groups · Recall practice
# Work from the questions. Use the lesson if stuck.
# Files: data/global_gapminder.csv

# 09:00–09:15   Two queues at lunch ----
# Draw a number line from 0 to 12 and place five marks for each queue on separate rows.
# Calculate both means, both medians and both ranges. Pick a stand and defend your
# decision.



# 09:15–09:35   Watch an extreme observation move the mean ----
# Explain each column in the result. Now add `sandwich` as a column with the other five
# waits. Compute its mean, median and width in one row. Decide which number helps
# someone who cannot risk a long delay.



# 09:35–09:55   Learn to read a histogram ----
# Draw a third version with a bin width of 0.2. Find a concentration that survives all
# three choices and one fine detail that becomes hard to see. Tell a partner what a tall
# bar represents.



# 09:55–10:10   Define who enters the comparison ----
# Write a sentence defining one row before and after the filter. Rerun just the count
# after changing 2007 to 1952 in a separate pipeline. Keep `sample07` unchanged.



# 10:10–10:30   Calculate the middle half ----
# Calculate Q3 minus Q1 for each group on paper and verify the result against `spread`.
# Report the median difference and the mean difference in the same direction. Keep full
# precision until the last step.



# 10:40–11:05   Read a boxplot from the inside out ----
# Sketch the expected two boxes from your table before running the code. Identify the
# median, quartiles and one low observation. Draw a version with the boxplot alone.
# Explain what a reader loses when the points disappear.



# 11:05–11:25   Investigate a flagged country ----
# Compute the lower fence for one region by hand. Write a note explaining how you would
# check a flagged value against its source. Preserve the country rows in the main
# analysis.



# 11:25–11:45   Test how much your claim depends on two rows ----
# From a blank line, filter `checked` to unflagged rows, group by continent and compute
# the count, median and mean. Compare both gaps with the full sample. Identify a reason
# the 2007 estimates may poorly describe current conditions.



# 11:45–12:10   Choose a headline for the full sample ----
# Build your own chart from `sample07`. Show the spread and the centre, give the year
# and group sizes and write a claim in the title. Include the source. Save a PNG. Have
# another student check your label against the summary table without seeing your written
# conclusion.



# 12:10–12:30   Revisit the editor’s headline ----
# Read your claim aloud to a partner. Have the partner challenge one word and propose an
# alternative explanation. Rewrite the claim with the comparison and its scope. Restart
# R and reproduce the final chart before handing it in.



# Stretch · Compare `weighted.mean(life_expectancy, population)` with the ordinary mean
# within each region. Explain why an average of national life expectancies weighted by
# population should not be presented as a pooled life table.
# Submit · One comparison chart, one numerical comparison and one carefully qualified
# conclusion. Keep the R script and a short record of the sensitivity check so a partner
# can reproduce the figures.
# Exit · Two groups have identical medians and IQRs. Must they have the same minimum?
# Explain using two five-value lists.
