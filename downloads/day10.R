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


# Find the reader ----
# Predict · Does a row represent one trip?
library(tidyverse)
glimpse(mpg)
mpg |> slice_head(n = 3)

# Try · Inspect the column names and first three rows. Write a two-sentence reply to one
# reader. Include the evidence you would still need for the other.
# Write your attempt here.



# Read a Quarto file from the top ----
# Predict · Will a chart appear if its code is hidden?
file.exists("data/movies_ratings.csv")
films <- read_csv("data/movies_ratings.csv", show_col_types = FALSE)
films |> select(film, rt_audience_pct, rt_critic_pct) |> slice_head(n = 3)

# Try · Find the setup chunk, chart chunk and first sentence. Click Render. Identify the
# source file and its HTML result. If rendering stops, read the first error and check
# the file location before editing the analysis.
# Write your attempt here.



# Decide what counts as disagreement ----
# Predict · If one film has a gap of +12 and another −12, what happens when we average
# them?
gaps <- films |>
  transmute(film, distance = abs(rt_audience_pct - rt_critic_pct)) |>
  drop_na(distance)
gaps |> summarise(rows = n(), titles = n_distinct(film))

# Try · Calculate the signed and absolute means of those two examples by hand. Run the
# code, then write a pipeline that finds the three widest gaps and retains their titles.
# Write your attempt here.



# Connect a number to a sentence ----
# Predict · How many films would we lose by using a strict greater-than sign?
limit <- 10
large <- sum(gaps$distance >= limit)
total <- nrow(gaps)
large
total

# Try · In the script, count films exactly at the cutoff. Save your own copy of
# story.qmd. Replace 10 with 15 in the setup chunk, render and check the changed
# sentence and line. Then write an inline expression for a percentage rounded to one
# decimal.
# Write your attempt here.



# Build a team result from your approved question ----
# Predict · Which object would be missing if a classmate ran only the plotting lines?


# Try · On paper list the chain of dependencies. Create a new QMD beside data. Write the
# import, the smallest necessary transformation and a check yourself. Render before
# adding the figure.
# Write your attempt here.



# Write the page without copying the example ----
# Predict · Which number must stay synchronized with your caption?


# Try · Close the worked example. Write one chart chunk with a descriptive label and alt
# text, one computed sentence and a source line. Render. Read it at normal laptop width
# and remove anything that competes with the central comparison.
# Write your attempt here.



# Trade reports ----
# Predict · Can someone identify the comparison without reading the script?


# Try · Swap rendered pages. Write four lines for your partner. I think the claim is __.
# I found the evidence in __. I could misread __. I would change __ because __. Then
# exchange source files and check the named input.
# Write your attempt here.



# Repair and repeat ----
# Predict · Would a different filter change the denominator, the numerator or both?


# Try · Adopt one review suggestion. Change one input, render, confirm a dependent value
# changes as expected and restore it. Restart R, render again, then open the HTML from
# the Files pane. Record the difference between the two drafts.
# Write your attempt here.



# Read the final claim aloud ----
# Predict · What would a reader remember if the chart disappeared?


# Try · Read your sentence in 20 seconds. Ask a partner to repeat the unit, time and
# limitation. Save the revised page and its source together.
# Write your attempt here.



# Stretch · Use one Quarto parameter for the cutoff and compare two rendered versions.
# Explain where your audience would see a difference.
# Submit · Revised one-page data story. Include the editable QMD and rendered HTML, the
# input or its permitted retrieval instructions, the source and a brief description of
# the revision.
# Exit · Your chart updates when the data change, but the headline stays the same. What
# would you inspect first?


# Apply the method to your team project ----
# Use your approved question and data to draft a team page. In RStudio, save a copy
# of the Quarto file beside data/. Replace the example with your own import, check,
# chart, computed sentence, source and limitation. Restart R and render it. Save the
# QMD and HTML for Day 11. If approval is pending, practise with the WISE example
# only.
