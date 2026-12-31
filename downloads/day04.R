# Day 4 · Same middle. Same story?
#
# Lesson and hints · https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day4
# Open WISE.Rproj first. Run one block at a time.
# Replace every FILL before you run its block. "object 'FILL_1' not found" means that
# blank is still waiting. Hints and answers are on the lesson page.

# Self-check. It prints OK or Not yet. Nothing is recorded or sent.
check <- function(label, ok) {
  passed <- tryCatch(isTRUE(ok), error = function(e) FALSE)
  message(if (passed) "OK       " else "Not yet  ", label)
}


# 09:00–09:15   Which line would you join? ----
# Class starts in ten minutes. The last five waits at the noodle stand were 4, 5, 6,
# 7 and 8 minutes. At the sandwich stand they were 1, 2, 6, 10 and 11. Both averages
# are six minutes. Which line would you join? Explain what the average hides.

# 09:15  What if one person waits 38 minutes? ----
# Vote. Which will move, the mean or the median?
library(tidyverse)
waits <- tibble(
  original = c(4, 5, 6, 7, 8),
  delayed = c(4, 5, 6, 7, 38)
)
waits |>
  summarise(before = mean(original), after = mean(delayed),
            middle_before = median(original), middle_after = median(delayed))

# Your turn. Change 38 to 100. Say both answers aloud before you run it.


# 09:35  Mission 1 · Watch ----
library(tidyverse)
world <- read_csv("data/global_gapminder.csv", show_col_types = FALSE)
sample07 <- world |>
  filter(year == 2007, continent %in% c("Asia", "Americas"))
sample07 |> count(continent)

region07 <- sample07 |>
  group_by(continent) |>
  summarise(countries = n(),
            middle = median(life_expectancy),
            spread = IQR(life_expectancy), .groups = "drop")
region07


# Mission 1 · Fill the blanks ----
# Vote. In 1952, was the gap between the two medians smaller, the same or bigger?
sample52 <- world |>
  filter(year == FILL_1, continent %in% c("Asia", "Americas"))

region52 <- sample52 |>
  group_by(FILL_2) |>
  summarise(countries = n(),
            middle = median(FILL_3),
            spread = IQR(FILL_4), .groups = "drop")
region52

check("58 countries in sample52", nrow(sample52) == 58)
check("One row per continent", nrow(region52) == 2)
check("Median gap is about 9.9 years", round(abs(diff(region52$middle)), 1) == 9.9)


# Mission 1 · Take your own year ----
# Pick a year from 1957 to 2002, in steps of five. Copy your block, use new names
# and write your median gap on the board.



# Level up. Compare spread in region52 and region07. In which continent did the
# middle half shrink more?



# Mission 1 · Advanced 1 ----
# Can R fill in the whole board? Get the medians for all 12 years in one table
# called by_year. Draw one line per continent.


check("24 rows, two continents in 12 years", nrow(by_year) == 24)


# Mission 1 · Advanced 2 ----
# Where did countries grow further apart? Go beyond Asia and the Americas. For all
# five continents, find the IQR of life expectancy in 1952 and in 2007. In which one
# did the spread clearly grow?
# Check yourself. You should get five rows. Africa’s IQR grew from about 6.3 to 11.6
# years.



check("Five continents", nrow(spread_change) == 5)
check("Africa grew most", spread_change$continent[which.max(spread_change$change)] == "Africa")


# 10:30–10:40   Break ----

# 10:40  Mission 2 · Watch ----
# Vote. Which box will be taller?
country_plot <- ggplot(sample07, aes(x = continent, y = life_expectancy)) +
  geom_boxplot(width = 0.45, outlier.shape = NA) +
  geom_point(position = position_jitter(width = 0.12, height = 0, seed = 4),
             alpha = 0.65, colour = "steelblue") +
  labs(x = NULL, y = "Life expectancy at birth (years)")
country_plot

sample07 |>
  group_by(continent) |>
  slice_min(life_expectancy, n = 1) |>
  select(continent, country, life_expectancy)


# Mission 2 · Fill the blanks ----
# Vote. Which country was lowest in each region in 1952? This uses sample52 from
# Mission 1.
plot52 <- ggplot(FILL_1, aes(x = FILL_2, y = FILL_3)) +
  geom_boxplot(width = 0.45, outlier.shape = NA) +
  geom_point(position = position_jitter(width = 0.12, height = 0, seed = 4),
             alpha = 0.65, colour = "steelblue") +
  labs(title = "1952", x = NULL, y = "Life expectancy at birth (years)")
plot52

lowest52 <- sample52 |>
  group_by(continent) |>
  slice_min(FILL_4, n = 1) |>
  select(continent, country, life_expectancy)
lowest52

check("plot52 uses the 58 countries of 1952", nrow(plot52$data) == 58 && all(plot52$data$year == 1952))
check("Lowest countries found", setequal(lowest52$country, c("Afghanistan", "Haiti")))


# Mission 2 · Put two years side by side ----
# Make a table called both with 1952 and 2007. Copy the box plot code, use both and
# add one line that makes two panels.



# Level up. Find the two unusual countries. Why should they stay in the data?
flags07 <- sample07 |>
  group_by(continent) |>
  mutate(low = quantile(life_expectancy, 0.25) - 1.5 * IQR(life_expectancy),
         high = quantile(life_expectancy, 0.75) + 1.5 * IQR(life_expectancy),
         flagged = life_expectancy < low | life_expectancy > high) |>
  ungroup()
flags07 |> filter(flagged) |> select(country, life_expectancy, low)


# Mission 2 · Advanced 1 ----
# Which country gained the most years from 1952 to 2007? Use both. Save one row per
# country as gains, with a column called gain.


check("58 countries, one row each", nrow(gains) == 58)
check("Oman gained most, about 38.1 years", gains$country[which.max(gains$gain)] == "Oman" && round(max(gains$gain), 1) == 38.1)


# Mission 2 · Advanced 2 ----
# Did life expectancy fall anywhere? Compare 1992 with 2007 for every country in
# `world`. How many countries went down, and which one fell the most?
# Check yourself. You should find 20 countries. Swaziland fell the most, by about
# 18.9 years.



check("20 countries fell", nrow(fell) == 20)


# 11:30  Mission 3 · Write a headline you can defend ----
# Compare Africa and Europe in 2007. Write your own code under each step. A fill-in
# version is in Hint 3 on the lesson page.

# 1 Keep Africa and Europe in 2007. Save the rows as pair07.


# 2 For each continent, find countries, middle and spread. Save as region_pair.


# 3 Draw boxes with one point per country. Save as headline_plot.


# 4 Put your headline in labs(title = ...). Add the year and units.


# 5 Save the picture with ggsave().


check("82 countries in pair07", nrow(pair07) == 82)
check("Medians are 52.9 and 78.6", setequal(round(region_pair$middle, 1), c(52.9, 78.6)))
check("Your chart is saved", file.exists("day04-headline.png"))

# My headline.
# In 2007, the middle country in ___ was at ___ years, while ___.

# Level up. Repeat for 1952. Did the gap close? Did the spread inside Africa change?



# Mission 3 · Advanced 1 ----
# Which African countries were above the lowest country in Europe? Let R find the
# cut-off, save the countries as above and draw a chart that names them.


check("Five African countries found", nrow(above) == 5 && all(above$continent == "Africa"))


# Mission 3 · Advanced 2 ----
# Put all five continents in one chart, in order. Use 2007. Sort the boxes from the
# lowest median to the highest and keep one point per country. Which box should your
# reader not trust?
# Check yourself. From left to right you should see Africa, Asia, Americas, Europe
# and Oceania.



check("142 countries in 2007", nrow(world07) == 142)


# 12:10–12:30   Let a reader challenge one word ----
# Show your headline to a partner. Does it refer to countries or people? Ask your
# reader to challenge one word. Keep the revised claim, R script and
# day04-headline.png for Day 6. No separate upload.

# Optional practice after class ----
# Further study A · Histogram ----
# If you double the width of the bars, does the number of diamonds change?
nrow(diamonds)
weights <- ggplot(diamonds, aes(x = carat))
weights + geom_histogram(binwidth = 0.1, boundary = 0)
weights + geom_histogram(binwidth = 0.02, boundary = 0)
# Your turn. Use bars 0.2 carat wide. Then draw life_expectancy in sample07.



# Further study B · Weighted mean ----
# When people count instead of countries, will Asia go up or down?
sample07 |>
  group_by(continent) |>
  summarise(each_country_once = mean(life_expectancy),
            by_population = weighted.mean(life_expectancy, population))


# Optional study C · Sensitivity check ----
# Without Afghanistan and Haiti, will the median gap grow past one year? Run the
# Mission 2 Level up first.
sensitivity <- flags07 |>
  filter(!FILL_1) |>
  group_by(continent) |>
  summarise(countries = n(),
            middle = median(FILL_2), .groups = "drop")
sensitivity
