# Day 1 · Data Science for Everyone · Recall practice
# Work from the questions. Use the lesson if stuck.
# Files: data/media_day.csv

# 09:00–09:15   Course introduction ----
# Meet your classmates and complete the team survey in the opening slides.
# Day 6 is an individual investigation. Show two groups on one chart and verify one
# number a second way. Follow the Day 6 checklist for the files and deadline.
# https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day6/finish6

# 09:15–09:22   What does a play count measure? ----
# Station A played the song 100 times in 2,000 slots. Station B played it 60 times
# in 600 slots. Which played it more often? Which had the higher share of slots?
# On paper, divide the song count by all slots at that station. Tell a partner what each
# denominator includes. Then name a measurement from your major that could be
# misleading.



# 09:22–09:30   Read three records before opening R ----
# Each record gives an alias, day type, music minutes and video minutes.
# A01 · Class · 20 · 60
# A02 · Class · 35 · 45
# A03 · Class · 65 · 20
# Write one question that uses two columns. Circle a case and say its value with a unit.
# Ask your partner to rewrite an unanswerable question using what is measured.



# 09:30–09:50   Open a notebook and keep a script ----
# Run the four lines in both places. Save your local script. Change 65 to 95 only on the
# assignment line. Before rerunning that line, run just the last line. Now rerun the
# assignment and last line.



# 09:50–10:10   From one value to a vector ----
# Write a vector named video using the same three students in order. Compare it with
# minutes using >. Count how many watched longer. Then replace > with >= on a vector
# that includes an exact tie.



# 10:10–10:30   Build the table you just read ----
# Add a fourth column named day_type with three quoted values of Class. Compare
# glimpse(mini) with mini |> glimpse(). Swap two video values on paper and name one
# conclusion that changes.



# 10:40–10:55   Import all twelve records ----
# Find A04. Explain its zero. Count the rows for each kind of day and check the counts
# add to twelve. Restart R and rebuild the table using only library and the import line.



# 10:55–11:15   Make a question into a filter ----
# Run each stage separately without a trailing pipe. Change > to >=. Write a new
# pipeline for Free days, retaining alias and music minutes only. Keep the original
# table intact.



# 11:15–11:35   Borrow a graph from the textbook ----
# Sketch A01 and A03 by hand first. In R, change only x to commute_min and repair the
# label. Now change only the point size. Explain which edit changed the analytical
# question.



# 11:35–11:50   Choose a reference for your selfie ----
# Without editing the table, change the plot to show video. Change its title and y
# label. Compare A02 with A03 and calculate a signed difference by hand.



# 11:50–12:10   Write your own script from a blank page ----
# From memory, load the package, read the CSV, keep Free days and draw a labelled chart.
# Compare two aliases in one sentence with units. Restart R and run the saved file top
# to bottom. Export the plot from Plots → Export, or use the save command in Setup.



# 12:10–12:25   Let a reader challenge your claim ----
# Spend five minutes each as reader and author. Then use five minutes to revise your
# title, units or claim. Record the specific change and why it matters.



# 12:25–12:30   A zero and a blank ----
# Show your chart and sentence to a partner. Then answer the exit question below on your own.



# Stretch · One person can listen to music while commuting. Find a row where music
# minutes exceed commute minutes. Explain why subtracting commute time from listening
# time cannot reliably measure music at home. What extra field would make that question
# easier?
# Keep · My data selfie · use one alias. Include your question, alias and
# day type, a chart with units, one comparison with numbers and one sentence about what
# the chart cannot show. Keep your own R script with the chart.
# Show your work in class and keep a local copy. No separate upload.
# Exit · A new student has 0 music minutes and a blank video field. Which value can you
# count as zero? Write a question you can still answer about this record and one you
# must postpone.
