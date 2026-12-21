# Day 3 · Seeing Patterns · Recall practice
# Work from the questions. Use the lesson if stuck.
# Files: data/movies_ratings.csv

# 09:00–09:15   Choose a picture before typing ----
# Draw two bars for the averages. Then draw two axes from 0 to 100, critics across and
# audiences up. Place a dot for each film. Exchange sketches. Ask a partner to recover
# both score pairs from each picture.



# 09:15–09:35   Build a plot one layer at a time ----
# Run the two plot expressions separately. Locate the first vehicle in the second
# picture. Now write a new plot from memory with fuel economy on the horizontal axis.
# Sketch where the same vehicle will move before running it.



# 09:35–09:50   Map a variable or set a constant ----
# Compare the three outputs. Make one version using a fixed colour within every panel.
# Tell a partner why writing `aes(colour = "navy")` could produce a legend even though
# every point has one colour.



# 09:50–10:10   Match two scores to one film ----
# Recalculate the first two gaps by hand. Write a filter that keeps films whose audience
# score trails the critic score by at least 40 points. Check the title and both scores
# before explaining the result.



# 10:10–10:30   Audit the club’s draft graphic ----
# Write the visible lengths by subtracting 60 from each score. Divide the longer length
# by the shorter. Ask your partner which impression the design invites and write a
# warning caption for this draft.



# 10:40–11:00   Repair the average comparison ----
# Add `labs()` to a new object named `after`. Include a finding in the title, identify
# the score and unit, and credit the film sample and year. Save the PNG with an explicit
# `plot` argument. Let a classmate recover the direction and approximate gap.



# 11:00–11:25   Show what the averages hide ----
# Mark two films on a paper copy or sketch. Then add a text annotation near the point at
# (18, 84). Write a summary that counts positive, negative and zero differences. Compare
# these counts with what the means appeared to imply.



# 11:25–11:50   Build an alternative without a template ----
# Begin with an empty editor line. In `films`, create a named group from the absolute
# gap. Count films in each group. Build two panels with the same axes and reference
# line. Choose one picture to answer the club’s screening question and justify the
# choice.



# 11:50–12:10   Run a five-second reader test ----
# Show the draft for five seconds, hide it and record the reader’s estimate of the gap.
# Repeat with the repair. Swap roles. Revise one label, caption or axis, rerun the
# script and export the revision. Explain what the paired film plot adds.



# 12:10–12:30   Defend the makeover ----
# Write three or four sentences. Include one limitation, present the revision to another
# pair, then restart R and source your script. Confirm that both PNGs were recreated and
# the file names distinguish the draft.



# Stretch · Choose a different cutoff for large disagreement before running the code.
# Report how many titles change groups. Explain why the underlying ratings do not
# change.
# Submit · Submit the original and revised PNGs, an R script that generates both, and
# your short design rationale. In the rationale, explain when you would use the paired
# film plot instead.
# Exit · A club keeps only the average audience and critic scores. Can it reconstruct
# how many titles scored higher with audiences? Give a two-film counterexample.
