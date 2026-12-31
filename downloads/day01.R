# Day 1 · Data Science for Everyone
# What does a day of listening look like?
# A campus radio team wants to know when music fits into student life. You have one day
# of activity for each of twelve students. Build a short data selfie for one
# of them, then decide how much the records can tell the radio team. You never need to
# share your own listening history.
# Start in the WISE project. Work through each block in order. Save your own attempts.


# 09:00–09:15   Course introduction ----
# Meet your classmates and complete the team survey in the opening slides.
# Day 6 is an individual investigation. Show two groups on one chart and verify one
# number a second way. Follow the Day 6 checklist for the files and deadline.
# https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day6/finish6

# 09:15–09:22   What does a play count measure? ----
# Station A played the song 100 times in 2,000 slots. Station B played it 60 times
# in 600 slots. Which played it more often? Which had the higher share of slots?
# Predict · Which station wins under each definition? Give both denominators before
# voting.


# Try · On paper, divide the song count by all slots at that station. Tell a partner
# what each denominator includes. Then name a measurement from your major that could be
# misleading.
# Write your attempt here.



# 09:22–09:30   Read three records before opening R ----
# Each record gives an alias, day type, music minutes and video minutes.
# A01 · Class · 20 · 60
# A02 · Class · 35 · 45
# A03 · Class · 65 · 20
# Predict · Can we tell how many songs A02 played? Can we tell whether they watched
# longer than they listened?


# Try · Write one question that uses two columns. Circle a case and say its value with a
# unit. Ask your partner to rewrite an unanswerable question using what is measured.
# Write your attempt here.



# 09:30–09:50   Open a notebook and keep a script ----
# Predict · Which lines will print a number? What will survive if you close R without
# saving your script?
20 + 35 + 65
total <- 20 + 35 + 65
total
total / 3

# Try · Run the four lines in both places. Save your local script. Change 65 to 95 only
# on the assignment line. Before rerunning that line, run just the last line. Now rerun
# the assignment and last line.
# Write your attempt here.



# 09:50–10:10   From one value to a vector ----
# Predict · Say the second value, the mean and the three logical values aloud before you
# run anything.
minutes <- c(20, 35, 65)
minutes[2]
mean(minutes)
minutes > 30
sum(minutes > 30)

# Try · Write a vector named video using the same three students in order. Compare it
# with minutes using >. Count how many watched longer. Then replace > with >= on a
# vector that includes an exact tie.
# Write your attempt here.



# 10:10–10:30   Build the table you just read ----
# Predict · How many rows and columns will this table have? Which column could contain
# the text A03?
library(tidyverse)
mini <- tibble(
  alias = c("A01", "A02", "A03"),
  music_min = c(20, 35, 65),
  video_min = c(60, 45, 20)
)
mini
mini |> glimpse()
mini$music_min

# Try · Add a fourth column named day_type with three quoted values of Class. Compare
# glimpse(mini) with mini |> glimpse(). Swap two video values on paper and name one
# conclusion that changes.
# Write your attempt here.



# 10:40–10:55   Import all twelve records ----
# Predict · Do you expect one row per student-day or one row per activity? What would
# change if a second day were recorded for all twelve people?
list.files("data")
media <- read_csv("data/media_day.csv", show_col_types = FALSE)
glimpse(media)
media |> slice_head(n = 3)
media |> count(day_type)

# Try · Find A04. Explain its zero. Count the rows for each kind of day and check the
# counts add to twelve. Restart R and rebuild the table using only library and the
# import line.
# Write your attempt here.



# 10:55–11:15   Make a question into a filter ----
# Predict · After filtering to Class, how many rows survive? After selecting three
# columns, how many rows survive?
class_days <- media |>
  filter(day_type == "Class") |>
  select(alias, music_min, video_min)
class_days
class_days |> filter(music_min > 35)

# Try · Run each stage separately without a trailing pipe. Change > to >=. Write a new
# pipeline for Free days, retaining alias and music minutes only. Keep the original
# table intact.
# Write your attempt here.



# 11:15–11:35   Borrow a graph from the textbook ----
# Predict · Where would A01 sit? Which directions mean more music and more video?
ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_point()

ggplot(media, aes(x = music_min, y = video_min)) +
  geom_point(size = 3) +
  labs(x = "Music (minutes)", y = "Video (minutes)")

# Try · Sketch A01 and A03 by hand first. In R, change only x to commute_min and repair
# the label. Now change only the point size. Explain which edit changed the analytical
# question.
# Write your attempt here.



# 11:35–11:50   Choose a reference for your selfie ----
# Predict · Which Class record has the tallest music bar? Which one has no visible
# height?
ggplot(class_days, aes(x = alias, y = music_min)) +
  geom_col(fill = "steelblue") +
  labs(title = "Music time on six class days",
       x = "Student alias", y = "Music (minutes)")

# Try · Without editing the table, change the plot to show video. Change its title and y
# label. Compare A02 with A03 and calculate a signed difference by hand.
# Write your attempt here.



# 11:50–12:10   Write your own script from a blank page ----
# Predict · What object must exist before a plot can run? Write your expected number of
# bars at the top of your file.


# Try · From memory, load the package, read the CSV, keep Free days and draw a labelled
# chart. Compare two aliases in one sentence with units. Restart R and run the saved
# file top to bottom. Export the plot from Plots → Export, or use the save command in
# Setup.
# Write your attempt here.



# 12:10–12:25   Let a reader challenge your claim ----
# Predict · Can the reader tell who, when and how much from your chart?


# Try · Spend five minutes each as reader and author. Then use five minutes to revise
# your title, units or claim. Record the specific change and why it matters.
# Write your attempt here.



# 12:25–12:30   A zero and a blank ----
# Predict · Would a mean change if you quietly added an extra zero?


# Try · Show your chart and sentence to a partner. Then answer the exit question below on your
# own.
# Write your attempt here.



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
