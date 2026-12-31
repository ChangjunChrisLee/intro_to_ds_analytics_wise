# Day 10 · A Data Story with Quarto
#
# R help · https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day10/r-day10
# R for Data Science (2e)
# Start a Quarto document · https://r4ds.hadley.nz/quarto.html#quarto-basics
# Run a code chunk · https://r4ds.hadley.nz/quarto.html#code-chunks
# Use a result in a sentence · https://r4ds.hadley.nz/quarto.html#inline-code
#
# Tuesday, 5 January 2027 · Work through the film example, then draft a page with
# your approved team data. Use the WISE example if approval is pending. Render
# locally in RStudio.
# Will your headline still be true after someone changes the code?
# A film club wants a one-page brief about differences between critics and audiences.
# Its definition of a large gap may change. Make the text and the chart update together,
# then apply the method to your team project.
# Start in the WISE project. Work through each block in order. Save your own attempts.
# Hints and answers are on the lesson page.

# Self-check. It prints OK or Not yet. Nothing is recorded or sent.
check <- function(label, ok) {
  passed <- tryCatch(isTRUE(ok), error = function(e) FALSE)
  message(if (passed) "OK       " else "Not yet  ", label)
}


# 09:00–09:15   Who noticed the wrong headline? ----
library(tidyverse)
glimpse(mpg)
mpg |> slice_head(n = 3)

# Your turn
# 1. Look at the car table above. A renter asks about mileage. A city planner asks
# how many of these cars drive in the city. Whose question can it answer?
# 2. Write one sentence to the person you can help.




# 09:15–09:35   Read a Quarto file from the top ----
# Open story.qmd beside data/ in RStudio. Choose Save As and name your practice copy
# my-story.qmd. Use that one copy for all film exercises. Keep the original intact.
# Vote · Will a chart appear if its code is hidden?
file.exists("data/movies_ratings.csv")
films <- read_csv("data/movies_ratings.csv", show_col_types = FALSE)
films |> select(film, rt_audience_pct, rt_critic_pct) |> slice_head(n = 3)

# Your turn
# 1. In `my-story.qmd`, find three things. The settings at the top, a grey R block
# and a normal sentence.
# 2. Click Render. Which two files do you have now?
# 3. Find the 89 in the page. Then look for 89 in the `.qmd` file. Is it there?
# Check yourself. 89 is on the page, but not in the file. The file has `` `r large`
# `` in that place.




# 09:35–10:00   Decide what counts as disagreement ----
# Vote · If one film has a gap of +12 and another −12, what happens when we average
# them?
gaps <- films |>
  transmute(film, distance = abs(rt_audience_pct - rt_critic_pct)) |>
  drop_na(distance)
gaps |> summarise(rows = n(), titles = n_distinct(film))

# Your turn
# 1. One film has a gap of +12 and another −12. Find the mean with the signs and
# without them.
# 2. Run the code. How many films have both scores?
# 3. Find the three films with the widest gaps.
# Check yourself. The means are 0 and 12. There are 146 films, and “Do You Believe?
# (2015)” is first with 66 points.



check("146 films", nrow(gaps) == 146)

# Level up. Change the title and the author at the top of your own copy, then
# render. Did you need to touch any R code?



# Advanced 1. Let the reader open the code. Your page hides the code. Change the
# settings so that a reader can click to see it.
# Check yourself. Your page shows a small “Code” button above each chart.



# Advanced 2. Who liked it more? The distance hides the direction. Count the films
# where audiences were at least 10 points higher, and the films where critics were
# at least 10 points higher. Do they add up to a number you know?
# Check yourself. Audiences were higher for 50 films and critics for 39. Together
# that makes 89.


check("Both sides add up to 89", sum(unlist(direction)) == 89)


# 10:00–10:30   Connect a number to a sentence ----
# Vote · How many films would we lose by using a strict greater-than sign?
limit <- 10
large <- sum(gaps$distance >= limit)
total <- nrow(gaps)
large
total

# Your turn
# 1. How many films are exactly at 10 points?
# 2. In my-story.qmd, change `limit` from 10 to 15 and render. What changed on the
# page?
# 3. Add a percentage to the sentence with one decimal place.
# Check yourself. Five films are exactly at 10. With 15 the page says 60 of 146, or
# 41.1%.



check("89 films at 10 points", sum(gaps$distance >= 10) == 89)
check("60 films at 15 points", sum(gaps$distance >= 15) == 60)

# Level up. What is the smallest whole-number limit that leaves fewer than half of
# the films?



# Advanced 1. Two pages from one file. Give your story a parameter, so the limit is
# set in one place at the top. Then make one page for 10 and one for 20.
# Check yourself. At 20 points the page says 45 of 146 films.



# Advanced 2. Let the word change too. Your number updates, but a word like “most”
# can still be wrong. Make R choose between “Most” and “Fewer than half”, and use it
# in your sentence. Test it with a limit of 10 and of 13.
# Check yourself. At 10 points the word is “Most”. At 13 it is “Fewer than half”.


check("The word changes", choose_word(10) == "Most" && choose_word(13) == "Fewer than half")


# 10:30–10:40   Break ----

# 10:40–11:00   Build a team result from your approved question ----
# Check the Day 9 approval and your first quality check. Start a separate team QMD
# beside data/. Keep the source file, data access steps and rendered HTML together.
# Use the WISE example if approval is pending.
# https://docs.google.com/presentation/d/1he-RRdFagKZkuLExdlOiZuao02BtHm11BKMzPVAf69c/edit#slide=id.wise9_intro
# Predict · Which object would be missing if a classmate ran only the plotting lines?


# Try · On paper list the chain of dependencies. Use your new team QMD. Write the
# import, the smallest necessary transformation and a check yourself. Render before
# adding the figure.
# Write your attempt here.



# 11:00–11:30   Write the page without copying the example ----
# Vote · Which number must stay synchronized with your caption?


# Your turn
# 1. Add one chart that answers your question.
# 2. Write one sentence with a number that comes from the code.
# 3. Add a source line and one limit.
# 4. Render, and read the page as if you had never seen it.




# Level up. Cover the chart with your hand. Does the sentence still tell the reader
# what was compared, when, and in what unit?



# Advanced 1. Let the page protect itself. Add a check that stops the render if your
# data changes in a way that would break your claim.
# Check yourself. The page renders. If you change the expected number on purpose, it
# stops.



# Advanced 2. Show the evidence under the chart. Add a small table to your page with
# the five most extreme rows in your data. Give the columns names a reader can
# understand.
# Check yourself. Your page shows five rows with readable headings, and no column
# names with underscores.

# Day 10 · Team work and Gallery Walk ----

# Day 10 · WISE Team Lab
# https://docs.google.com/presentation/d/1he-RRdFagKZkuLExdlOiZuao02BtHm11BKMzPVAf69c/edit#slide=id.wise10_intro

# 11:30–11:55 · Pick one working draft. Trace a plotted value back to the eligible
# rows, check the units and group sizes, and use inline R for the main number.
# Render your chart and sentence from the same rows.

# 11:55–12:00 · Post one slide for Day 10. Choose your team number and add members.
# Show the question and headline, a readable chart, n and units, and how you
# calculated one value. Leave space for one reader comment, one revision and one
# limit. Keep earlier slides intact.

# 12:00–12:10 · Gallery Walk. Give five minutes to each of the next two team
# numbers. After Team 10, continue with Team 1. Read without prompting from the
# writers. Tell each team what you think it found and which label or value helped or
# confused you. Leave one comment on each slide. If comments are unavailable, give
# the teams your questions directly.

# 12:10–12:25 · Choose one change. Update the chart or wording and render from a
# clean session. Check that the sentence and chart still agree. Read your claim
# aloud and ask a teammate to repeat the unit and period.

# 12:25–12:30 · Keep the revised QMD, rendered HTML, permitted data or access
# instructions and a note about the revision. Choose one assumption to test on Day
# 11. No separate upload today.

# Exit · Your chart updates when the data change, but your headline stays the same.
# What would you inspect first?
