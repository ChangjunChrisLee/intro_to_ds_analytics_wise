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


# Who noticed the wrong headline? ----
library(tidyverse)
glimpse(mpg)
mpg |> slice_head(n = 3)

# Your turn
# 1. Look at the car table above. A renter asks about mileage. A city planner asks
# how many of these cars drive in the city. Whose question can it answer?
# 2. Write one sentence to the person you can help.




# Read a Quarto file from the top ----
# Vote · Will a chart appear if its code is hidden?
file.exists("data/movies_ratings.csv")
films <- read_csv("data/movies_ratings.csv", show_col_types = FALSE)
films |> select(film, rt_audience_pct, rt_critic_pct) |> slice_head(n = 3)

# Your turn
# 1. Open `story.qmd` and find three things. The settings at the top, a grey R block
# and a normal sentence.
# 2. Click Render. Which two files do you have now?
# 3. Find the 89 in the page. Then look for 89 in the `.qmd` file. Is it there?
# Check yourself. 89 is on the page, but not in the file. The file has `` `r large`
# `` in that place.




# Decide what counts as disagreement ----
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


# Connect a number to a sentence ----
# Vote · How many films would we lose by using a strict greater-than sign?
limit <- 10
large <- sum(gaps$distance >= limit)
total <- nrow(gaps)
large
total

# Your turn
# 1. How many films are exactly at 10 points?
# 2. In your own copy, change `limit` from 10 to 15 and render. What changed on the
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


# Build a team result from your approved question ----
# Predict · Which object would be missing if a classmate ran only the plotting lines?


# Try · On paper list the chain of dependencies. Create a new QMD beside data. Write the
# import, the smallest necessary transformation and a check yourself. Render before
# adding the figure.
# Write your attempt here.



# Write the page without copying the example ----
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




# Gallery Walk · Read the chart ----
# Vote · Can someone identify the comparison without reading the script?


# Your turn
# 1. Read two teams’ chart slides. The writers stay silent for one minute.
# 2. Readers finish two sentences. “I think you found ___.” “I got lost at ___.”
# 3. Writers choose one thing to fix.




# Repair and repeat ----
# Vote · Would a different filter change the denominator, the numerator or both?


# Your turn
# 1. Fix that one thing.
# 2. Change one input on purpose. Does the sentence follow? Change it back.
# 3. Restart R and render once more.




# Read the final claim aloud ----
# Vote · What would a reader remember if the chart disappeared?


# Your turn
# 1. Read your main sentence aloud. Take twenty seconds.
# 2. Your partner repeats the number, the unit and the period. What did they miss?


# Exit · Your chart updates when the data change, but the headline stays the same. What
# would you inspect first?


# Apply the method to your team project ----
# Use your approved question and data to draft a team page. In RStudio, save a copy
# of the Quarto file beside data/. Replace the example with your own import, check,
# chart, computed sentence, source and limitation. Restart R and render it. Save the
# QMD and HTML for Day 11. If approval is pending, practise with the WISE example
# only.

# Last hour · Day 10 ----
# 11:30–11:55 · Combine your approved question, a chart and one computed claim
# in a Quarto page. Trace a number to the eligible rows. Keep the source and
# HTML together with permitted data or access instructions.
#
# 11:55–12:00 · Post one slide in the Day 10 section of WISE Team Lab. Keep
# earlier work intact.
#
# 12:00–12:10 · Gallery Walk. Visit the next two teams, wrapping from 10 to 1.
# Leave one comment on each slide. What does the chart say to you? Point to a
# value, unit or label that shaped your reading.
#
# 12:10–12:25 · Edit the wording or chart and render again from a clean
# session.
#
# 12:25–12:30 · Record what changed, save your files and agree who opens them
# next time.
