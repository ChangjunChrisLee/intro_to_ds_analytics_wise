# Day 3 · Seeing Patterns · Recall after the guided examples
# Start with day03.R in class. Return here after you have drawn the first graph.
# The examples below are starting points. Make your changes in a copy.
# From 09:50 use data/movies_ratings.csv.


# 09:00–09:15   Two films, two dots ----
library(tidyverse)
two_films <- tibble(
  film = c("A", "B"),
  critic = c(20, 80),
  audience = c(80, 20)
)
two_films
# Which dot is film B? Read its x and y values aloud.
# Change just the 3 in `size = 3` to 6. Run the whole plot again. What got bigger?
# Did either film move?
ggplot(two_films,
       aes(x = critic,
           y = audience)) +
  geom_point(size = 3)
# My observation.


# 09:15–09:35   Build a plot one layer at a time ----
library(tidyverse)
mpg |>
  select(model, displ, hwy, class) |>
  slice_head(n = 3)
# Which two rows in the preview would you mistake for one if you only counted visible
# dots?
# In a copy of the swapped plot, put `displ` back on x and `hwy` back on y. Run both
# lines. Trace row 3 and tell your partner its two coordinates and units.
ggplot(mpg, aes(x = hwy, y = displ)) +
  geom_point()
# My observation.


# 09:35–09:50   Set one colour or use a column ----
library(tidyverse)
canvas <- ggplot(mpg, aes(x = displ, y = hwy))
canvas + geom_point(aes(colour = class))
# Which plot needs a legend to tell you what the colours mean?
# Start from the single-colour line. Change "navy" to "orange", then compare it with
# the plot coloured by `class`. Name one thing you can learn only from the colour
# key.
canvas + geom_point(colour = "navy")
# My observation.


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
# the score and unit, and credit the film sample and year. Save 03-after.png with an explicit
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
# Keep · Save 03-before.png and 03-after.png, an R script that generates both, and
# your short design rationale. In the rationale, explain when you would use the paired
# film plot instead.
# 03-before.png is the draft. After you create the revised plot named after, use
# ggsave("03-after.png", plot = after, width = 7, height = 4)
# Show your work in class and keep a local copy. No separate upload.
# Exit · A club keeps only the average audience and critic scores. Can it reconstruct
# how many titles scored higher with audiences? Give a two-film counterexample.
