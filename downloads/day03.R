# Day 3 · Seeing Patterns
#
# R help · https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day3/r-day3
# R for Data Science (2e)
# Map variables to a chart · https://r4ds.hadley.nz/layers.html#aesthetic-mappings
# Stack columns with pivot_longer() · https://r4ds.hadley.nz/data-tidy.html#sec-pivoting
# Choose axis scales · https://r4ds.hadley.nz/communication.html#scales
#
# Did audiences like these films more than critics did?
# Open WISE.Rproj. Run the examples from the top, one block at a time.
# Keep your first plot as a reference. You will make your own comparison later.


# 09:00–09:15   Two films, two dots ----

# Read one row together
# Your friend loved a film that critics disliked. Look at film A below. The two
# numbers on its row belong to the same film. Each score is a percentage.
# Read across A. Critics gave it 20% and audiences gave it 80%. In B the scores
# switch places. Each column averages 50%. Two bars at 50% would hide the
# disagreement about each film. Let’s keep each pair of scores together in one dot.

# 1 · Make the table
# Select the entire block below in day03.R and press Ctrl + Enter on Windows or Cmd +
# Enter on Mac. Look in the Console for two rows. No CSV is needed.
library(tidyverse)
two_films <- tibble(
  film = c("A", "B"),
  critic = c(20, 80),
  audience = c(80, 20)
)
two_films

# `library(tidyverse)` loads our tools, including ggplot2. `tibble()` makes a table.
# Each `c()` puts two values into one column. Read the first value in each column to
# get A, 20 and 80. The quotes tell R that A and B are text.
# Read `<-` as “save this as”. We save the table as `two_films`. Typing its name on
# the last line shows us what we saved. We leave the mean out because it describes
# both rows.

# 2 · Draw the two dots
# Run all four lines together. Look in the Plots pane for two dots. A graph of paired
# numbers like this is called a scatterplot.
ggplot(two_films,
       aes(x = critic,
           y = audience)) +
  geom_point(size = 3)

# Find 20 along the bottom axis. Follow that position up to 80 on the left axis. You
# have found film A. Trace the other dot back to its row.

# Read the code from top to bottom
# `ggplot(two_films, …)` chooses the table. It supplies both rows.
# `aes()` connects columns to things you can see. `x = critic` puts the critic score
# across the page. `y = audience` puts the audience score up the page. Both names
# come straight from the table.
# Read `+` as “then add”. Leave it at the end of the line so R waits for the next
# instruction.
# `geom_point()` draws one dot per row. `size = 3` gives both dots the same size.
# Which dot is film B? Read its x and y values aloud.
# Try · Change just the 3 in `size = 3` to 6. Run the whole plot again. What got
# bigger? Did either film move?
# Edit this copy and run it again.
ggplot(two_films,
       aes(x = critic,
           y = audience)) +
  geom_point(size = 3)
# My observation.


# 09:15–09:35   Build a plot one layer at a time ----

# What if two rows land in the same place?
# Our two films made two distinct dots. To see how a dot can hide another row, we’ll
# use `mpg`, a table that comes with ggplot2. Each row describes one vehicle
# configuration. You don’t need to download anything.
# The pipe `|>` passes the table to the next function. `select()` keeps four columns
# and `slice_head(n = 3)` shows the first three rows. This preview leaves `mpg`
# intact.
library(tidyverse)
mpg |>
  select(model, displ, hwy, class) |>
  slice_head(n = 3)

# Read across row 1. Its engine size (`displ`) is 1.8 litres. Its highway fuel
# economy (`hwy`) is 29 miles per US gallon. Look at the same two columns in row 2.
# They match.

# 1 · Choose the axes
# Use the same structure as the film plot. Replace `two_films` with `mpg`, `critic`
# with `displ` and `audience` with `hwy`. This time we will pause before drawing
# points.
canvas <- ggplot(mpg, aes(x = displ, y = hwy))
canvas

# The first line saves the plot as `canvas`. The second line displays it. Blank axes
# are the expected result at this stage.

# 2 · Draw a point for every row
canvas + geom_point()

# A layer is one part of the finished chart. `geom_point()` uses the table and axes
# we saved in `canvas`. Its parentheses can stay empty. The `+` adds this layer to
# the displayed plot. We can reuse the original `canvas` in the next example.

# 3 · Compare with the axes reversed
# Here is the same plot with the two names exchanged. Follow the first row. It now
# goes 29 across and 1.8 up. The values still belong to the same car.
ggplot(mpg, aes(x = hwy, y = displ)) +
  geom_point()

# Which two rows in the preview would you mistake for one if you only counted visible
# dots?
# Try · In a copy of the swapped plot, put `displ` back on x and `hwy` back on y. Run
# both lines. Trace row 3 and tell your partner its two coordinates and units.
# Edit this copy and run it again.
ggplot(mpg, aes(x = hwy, y = displ)) +
  geom_point()
# My observation.


# 09:35–09:50   Set one colour or use a column ----
# Keep the original `canvas` with engine size across and highway fuel economy up. If
# you restarted R, run the following block to get it back.
library(tidyverse)
canvas <- ggplot(mpg, aes(x = displ, y = hwy))


# 1 · Give every dot the same colour
canvas + geom_point(colour = "navy")

# Just as `size = 3` applied to both films, `colour = "navy"` applies to every
# vehicle. We place a fixed value outside `aes()`. The quotation marks tell R that
# "navy" is the name of a colour.

# 2 · Let the vehicle type choose the colour
canvas + geom_point(aes(colour = class))

# The column `class` holds the vehicle type. Inside `aes()`, `colour = class` tells R
# to look up a value for each row. R picks colours and draws the key, also called a
# legend. We leave the column name unquoted.

# Watch together · One panel per drive system
# A panel is a separate view of one group. `count(drv)` tells us which drive systems
# occur. `facet_wrap(vars(drv))` gives each one a panel. `alpha = 0.6` makes the dots
# partly transparent, so overlaps look darker.
mpg |> count(drv)
canvas +
  geom_point(alpha = 0.6) +
  facet_wrap(vars(drv))

# The three groups contain 103, 106 and 25 rows. To give every panel navy dots, use
# `geom_point(colour = "navy", alpha = 0.6)` for the point layer and keep the last
# line.
# Which plot needs a legend to tell you what the colours mean?
# Try · Start from the single-colour line. Change "navy" to "orange", then compare it
# with the plot coloured by `class`. Name one thing you can learn only from the
# colour key.
# Edit this copy and run it again.
canvas + geom_point(colour = "navy")
# My observation.


# 09:50–10:10   Match two scores to one film ----
# Predict · If critics give 85 and audiences give 80, what sign and distance should
# appear?
movies <- read_csv("data/movies_ratings.csv", show_col_types = FALSE)
films <- movies |>
  transmute(film, critic = rt_critic_pct, audience = rt_audience_pct,
            gap = audience - critic)
films |> slice_head(n = 4)
films |> arrange(desc(abs(gap))) |> slice_head(n = 5)

# Try · Recalculate the first two gaps by hand. Write a filter that keeps films whose
# audience score trails the critic score by at least 40 points. Check the title and both
# scores before explaining the result.
# Write your attempt here.



# 10:10–10:30   Audit the club’s draft graphic ----
# Predict · Will one visible bar look twice as long as the other? What is the actual
# difference?
scores <- films |>
  summarise(Critics = mean(critic), Audiences = mean(audience)) |>
  pivot_longer(everything(), names_to = "group", values_to = "score")
scores

before <- ggplot(scores, aes(x = group, y = score)) +
  geom_col(fill = "steelblue") +
  coord_cartesian(ylim = c(60, 65), expand = FALSE) +
  labs(title = "Film scores", x = NULL, y = "Score")
before
ggsave("03-before.png", plot = before, width = 7, height = 4)

# Try · Write the visible lengths by subtracting 60 from each score. Divide the longer
# length by the shorter. Ask your partner which impression the design invites and write
# a warning caption for this draft.
# Write your attempt here.



# 10:40–11:00   Repair the average comparison ----
# Predict · What will change when the full percentage scale returns? Which numbers must
# stay identical?
repair <- ggplot(scores, aes(x = group, y = score)) +
  geom_col(fill = "steelblue") +
  geom_text(aes(label = round(score, 1)), vjust = -0.5) +
  scale_y_continuous(limits = c(0, 100))
repair

# Try · Add `labs()` to a new object named `after`. Include a finding in the title,
# identify the score and unit, and credit the film sample and year. Save 03-after.png with an
# explicit `plot` argument. Let a classmate recover the direction and approximate gap.
# Write your attempt here.



# 11:00–11:25   Show what the averages hide ----
# Predict · Which side of the diagonal contains the film with scores 18 and 84?
pairs_plot <- ggplot(films, aes(x = critic, y = audience)) +
  geom_abline(intercept = 0, slope = 1, colour = "grey50") +
  geom_point(alpha = 0.6) +
  coord_equal(xlim = c(0, 100), ylim = c(0, 100)) +
  labs(x = "Critic score (%)", y = "Audience score (%)")
pairs_plot

# Try · Mark two films on a paper copy or sketch. Then add a text annotation near the
# point at (18, 84). Write a summary that counts positive, negative and zero
# differences. Compare these counts with what the means appeared to imply.
# Write your attempt here.



# 11:25–11:50   Build an alternative without a template ----
# Predict · Will a film at −21 enter the same panel as a film at +21? What about +20?


# Try · Begin with an empty editor line. In `films`, create a named group from the
# absolute gap. Count films in each group. Build two panels with the same axes and
# reference line. Choose one picture to answer the club’s screening question and justify
# the choice.
# Write your attempt here.



# 11:50–12:10   Run a five-second reader test ----
# Predict · Which detail do you expect a reader to notice first in your repair?


# Try · Show the draft for five seconds, hide it and record the reader’s estimate of the
# gap. Repeat with the repair. Swap roles. Revise one label, caption or axis, rerun the
# script and export the revision. Explain what the paired film plot adds.
# Write your attempt here.



# 12:10–12:30   Defend the makeover ----
# Predict · If someone sees only your chart title, what might they overgeneralize?


# Try · Write three or four sentences. Include one limitation, present the revision to
# another pair, then restart R and source your script. Confirm that both PNGs were
# recreated and the file names distinguish the draft.
# Write your attempt here.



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
