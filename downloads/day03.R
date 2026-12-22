# Day 3 · Seeing Patterns
#
# R help · https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day3/r-day3
# R for Data Science (2e)
# Map variables to a chart · https://r4ds.hadley.nz/layers.html#aesthetic-mappings
# Stack columns with pivot_longer() · https://r4ds.hadley.nz/data-tidy.html#sec-pivoting
# Choose axis scales · https://r4ds.hadley.nz/communication.html#scales
#
# Did audiences like these films more than critics did?
# A student film club wants to screen movies that critics and audiences disagreed about.
# Its designer has an alarming graph of two averages. Can you show what that picture
# exaggerates and what it hides?
# Start in the WISE project. Work through each block in order. Save your own attempts.


# 09:00–09:15   Choose a picture before typing ----
# Predict · If both groups have the same average, how many of the two films might still
# show disagreement?


# Try · Draw two bars for the averages. Then draw two axes from 0 to 100, critics across
# and audiences up. Place a dot for each film. Exchange sketches. Ask a partner to
# recover both score pairs from each picture.
# Write your attempt here.



# 09:15–09:35   Build a plot one layer at a time ----
# Predict · Which instruction produces the first visible data marks?
library(tidyverse)

mpg |>
  select(model, displ, hwy, class) |>
  slice_head(n = 3)

canvas <- ggplot(mpg, aes(x = displ, y = hwy))
canvas
canvas + geom_point()

# Try · Run the two plot expressions separately. Locate the first vehicle in the second
# picture. Now write a new plot from memory with fuel economy on the horizontal axis.
# Sketch where the same vehicle will move before running it.
# Write your attempt here.



# 09:35–09:50   Map a variable or set a constant ----
# Predict · Which expression generates a colour legend? How many panels will the last
# expression produce?
canvas + geom_point(colour = "navy")
canvas + geom_point(aes(colour = class))
mpg |> count(drv)
canvas + geom_point(alpha = 0.6) + facet_wrap(vars(drv))

# Try · Compare the three outputs. Make one version using a fixed colour within every
# panel. Tell a partner why writing `aes(colour = "navy")` could produce a legend even
# though every point has one colour.
# Write your attempt here.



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
# identify the score and unit, and credit the film sample and year. Save the PNG with an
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
# Submit · Submit the original and revised PNGs, an R script that generates both, and
# your short design rationale. In the rationale, explain when you would use the paired
# film plot instead.
# Exit · A club keeps only the average audience and critic scores. Can it reconstruct
# how many titles scored higher with audiences? Give a two-film counterexample.
