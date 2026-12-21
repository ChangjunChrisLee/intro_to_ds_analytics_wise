library(tidyverse)
# Run a line and read the Console ----
15 + 25
total_minutes <- 15 + 25
total_minutes
# Change 15 to 20 on the assignment line. Run only the last line, then run the
# assignment and the last line together. Which result changes?

# Find a file from a fresh project ----
getwd()
list.files()
file.exists("data/survey.csv")
# Suppose the last command prints FALSE. Where would you look before changing the path?

# Read a function call and a vector ----
minutes <- c(10, 20, 60)
minutes[2]
mean(minutes)
minutes / 60  # hours
is.numeric(minutes)
# Predict the result of is.numeric(c(10, "20", 60)). Now change 60 to 90 in the original
# vector and calculate its new average on paper.

# Distinguish an unknown value from zero ----
views <- c(0, 10, NA, 50)
is.na(views)
sum(is.na(views))
mean(views)
mean(views, na.rm = TRUE)
sum(!is.na(views))
# Calculate the average if you treat the blank as a zero. What assumption did you just
# make?

# Inspect a tibble before analysing it ----
dim(mpg)
names(mpg)
glimpse(mpg)
head(mpg, 2)
head(mpg$hwy, 2)
# Which details distinguish the first two rows? Why would simply keeping one row per
# model discard information?

# Read a CSV and protect identifiers ----
csv_text <- "id,minutes\n007,0\n008,unknown\n009,45"
watch <- read_csv(
  I(csv_text),
  na = "unknown",
  col_types = cols(id = col_character(), minutes = col_double())
)
watch
problems(watch)
# Keep the code 007 as text. Change the last duration from 45 to 45.5 and rerun the
# block. Which type choices made that possible?

# Follow a pipe one step at a time ----
head(mpg, 3)
first_three <- mpg |>
  head(3)
first_three
first_three |>
  nrow()
# Rewrite the last two steps as one expression starting from mpg. Change 3 to 5 and
# predict the dimensions of mpg afterward.

# Keep rows that answer your question ----
audi_2008 <- mpg |>
  filter(manufacturer == "audi", year == 2008)
nrow(audi_2008)
audi_2008 |>
  filter(hwy >= 30)
# Start from the full table. Find every 2008 configuration with at least 30 highway
# miles per gallon. Predict whether you will keep more rows than in the final example.

# Choose columns and sort the result ----
mpg |>
  filter(manufacturer == "audi", year == 2008) |>
  select(model, trans, highway_mpg = hwy) |>
  arrange(desc(highway_mpg), model) |>
  slice_head(n = 2)
# Change the code to return the two lowest values. Explain what would happen if you
# moved the selection before the filter.

# Add a measurement with mutate() ----
gaps <- mpg |>
  mutate(
    gap = hwy - cty,
    gain_pct = 100 * gap / cty
  )
gaps |>
  select(cty, hwy, gap, gain_pct) |>
  slice_head(n = 3)
# Check the first row by hand. Do the first two vehicles have the same highway mileage
# and the same gap?

# Describe each group and count its rows ----
by_drive <- mpg |>
  group_by(drv) |>
  summarise(
    records = n(),
    known = sum(!is.na(hwy)),
    middle_mpg = median(hwy, na.rm = TRUE),
    .groups = "drop"
  )
by_drive
sum(by_drive$records)
# Change the grouping variable to year. How many result rows should you see? Which year
# has the higher median highway mileage in this table?

# Join a lookup table without losing records ----
lookup <- tibble(
  drv = c("4", "f"),
  label = c("Four-wheel", "Front-wheel")
)
totals <- mpg |> count(drv)
lookup |> count(drv)
totals |> left_join(lookup, by = "drv")
totals |> anti_join(lookup, by = "drv")
# Which code needs a label? Add it to the lookup and check both the unmatched rows and
# the number of joined rows.

# Make repeated measurements tidy ----
mpg |>
  slice_head(n = 3) |>
  mutate(record = row_number()) |>
  select(record, cty, hwy) |>
  pivot_longer(
    cols = c(cty, hwy),
    names_to = "context",
    values_to = "miles_per_gallon"
  )
# Predict the row count before running. Now start from five configurations. How many
# vehicles would a reader count by mistake if they counted every resulting row as a
# separate vehicle?

# Build a chart in layers ----
fuel_plot <- ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_point(colour = "steelblue", alpha = 0.6) +
  labs(
    x = "Engine size (litres)",
    y = "Highway fuel economy (miles per gallon)"
  )
print(fuel_plot)
# Replace the point layer with `geom_point(aes(colour = drv), alpha = 0.6)`. What does
# the legend mean now?

# Use the right bar height and compare panels ----
counts <- mpg |> count(year, drv)
counts
ggplot(counts, aes(x = drv, y = n)) +
  geom_col(fill = "steelblue") +
  facet_wrap(vars(year)) +
  labs(x = "Drive code", y = "Vehicle configurations")
# How many front-wheel drive configurations are in each year? Recreate the same display
# from the original table with geom_bar().

# Build a small analysis from a blank script ----
mpg |> count(year)
mpg |> distinct(drv)
# Without copying an earlier block, write the summary, draw the chart and add a one-
# sentence limitation. Try the same analysis for 1999 before looking at the answer.