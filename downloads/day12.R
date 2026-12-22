# Day 12 · Tell Your Data Story
#
# R help · https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day12/r-day12
# R for Data Science (2e)
# Check a percentage · https://r4ds.hadley.nz/logicals.html#sec-numeric-summaries-of-logicals
# Add context to a chart · https://r4ds.hadley.nz/communication.html#annotations
# Rebuild the report · https://r4ds.hadley.nz/quarto.html#workflow
#
# What should someone outside your field believe after seven minutes?
# Tell Your Data Story is a public explanation to classmates with different backgrounds.
# Present one defensible answer. Listen for a decision your evidence can support and one
# claim it cannot support.
# Start in the WISE project. Work through each block in order. Save your own attempts.


# 09:00–09:15   Open the version you will present ----
# Predict · What number must you be able to find within ten seconds?
library(tidyverse)
games <- read_csv("data/games_steam.csv", show_col_types = FALSE)
games |>
  summarise(titles = n(), free = sum(is_free),
            free_pct = 100 * mean(is_free))

# Try · Check one claim against the original input. Try the example, then write a fresh
# three-line check for your own project. Open the main visual at presentation size and
# read it from the back of the room.
# Write your attempt here.



# 09:15–09:30   Calibrate the audience ----
# Predict · Which two words in that headline overreach?


# Try · Rewrite the claim. Then compose one question that asks about an analysis
# decision and one that asks about a missing measurement. Practise a 20-second answer
# with a partner.
# Write your attempt here.



# 09:30–10:30   Showcase · First group ----
# Predict · Which sentence would you repeat to a friend outside this course?


# Try · Present when called. As a listener, record one exact number and its denominator.
# Use any open slots to exchange a focused review with one team or recover an
# unexplained statistic from their report.
# Write your attempt here.



# 10:40–11:30   Showcase · Second group ----
# Predict · Which sentence would you repeat to a friend outside this course?


# Try · Present when called. As a listener, propose one alternative explanation or test.
# Use any open slots to trace a comparison from source to chart with another team.
# Write your attempt here.



# 11:30–11:45   Answer a difficult question ----
# Predict · What would you say if someone asked whether your result still holds today?


# Try · Choose one question from the audience. Write the reply you gave, then revise it
# using the exact time period, source and limitation. Share it with the person who
# asked.
# Write your attempt here.



# 11:45–12:05   Deliver a package another reader can use ----
# Predict · What will fail if someone receives only the rendered HTML?


# Try · Trade folders with a teammate. Open the QMD and follow the documented steps.
# Render from the top, verify a number and confirm the submitted presentation agrees. If
# input sharing is restricted, supply permitted retrieval instructions.
# Write your attempt here.



# 12:05–12:20   Write an individual reflection ----
# Predict · Which of your choices had the biggest effect on the final claim?


# Try · Write independently. I initially expected __. The evidence that changed my mind
# was __. I contributed __. One choice I would test next is __. If I used AI, I checked
# __ by __. If I did not, I verified __ independently.
# Write your attempt here.



# 12:20–12:30   Return to the first question ----
# Predict · What evidence would make you change your recommendation?


# Try · Share one defensible claim and one unanswered question. Confirm the final team
# files and individual reflection are ready for the course submission channel.
# Write your attempt here.



# Stretch · Write an alternative 30-second explanation for a skeptical expert. Keep the
# numerical result identical and change only the context and terminology.
# Submit · Final reproducible data story, presentation and individual reflection.
# Include the editable analysis and rendered report with permitted data access
# instructions, sources, contributions and AI disclosure.
# Exit · Which claim can you defend today, and which one would require a new dataset?
