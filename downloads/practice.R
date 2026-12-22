# WISE · Optional R4DS practice
# Open WISE.Rproj. Run the setup block first. Choose ONE exercise.
# Run the input line in your exercise. Replace NULL with your own code,
# then run that assignment and the check below it.
# If you downloaded only this script, put practice.R in WISE/ and the two
# CSV files (flights_jan1.csv and penguins.csv) in WISE/textbook/ next to it.
# The full project ZIP already includes both files.
# Source runs the untouched template safely but will not solve the exercises.
# Checks verify selected features, not every possible valid approach.

# Setup ----
library(tidyverse)
check <- function(x, ok, tip) {
  if (is.null(x)) message("Replace NULL with your attempt.")
  else if (isTRUE(tryCatch(ok, error = function(e) FALSE))) message("Check passed. Explain why.")
  else message("Try again. ", tip)
}

# 01 · Read a logical comparison ----
# Give the number of values at least 35. Store one number.
# Hint: sum(___ >= ___)
minutes <- c(20, 35, 65)
x <- NULL
check(x, is.numeric(x) && length(x)==1 && x==2,
      "The boundary itself counts. A logical vector is an intermediate step.")
# Would the answer change with a strict inequality?

# 02 · The car table · mpg ----
# Return one row for each SUV with just model and hwy, in that order.
# Hint: mpg |> filter(___) |> select(___)
mpg <- ggplot2::mpg
x <- NULL
check(x, is.data.frame(x) && identical(names(x),c("model","hwy")) && nrow(x)==62 && identical(x$model,mpg$model[mpg$class=="suv"]) && identical(x$hwy,mpg$hwy[mpg$class=="suv"]),
      "Keep the original order, use lowercase suv and distinguish a row condition from a column name.")
# Which records could share a model name? Why would distinct(model) change the question?

# 03 · Flights · late departures ----
# A row is a scheduled flight on January 1, 2013. dep_delay measures minutes relative to schedule. Keep all original columns for departures delayed at least one hour.
# Hint: flights |> filter(___)
flights <- read_csv("textbook/flights_jan1.csv", show_col_types = FALSE)
x <- NULL
check(x, is.data.frame(x) && identical(names(x),names(flights)) && nrow(x)==51 && all(x$dep_delay>=60) && identical(x$flight,flights$flight[which(flights$dep_delay>=60)]),
      "Use departure delay in minutes. A missing departure time cannot establish a delay.")
# Does a blank departure delay prove that the flight was on time?

# 04 · Flights · origin counts ----
# Count departures delayed by at least 60 minutes (dep_delay) by origin. Return origin and n in alphabetical order.
# Hint: flights |> filter(___) |> count(___) |> arrange(___)
flights <- read_csv("textbook/flights_jan1.csv", show_col_types = FALSE)
x <- NULL
check(x, is.data.frame(x) && identical(names(x),c("origin","n")) && identical(x$origin,c("EWR","JFK","LGA")) && all(x$n==c(25,16,10)),
      "Count qualifying rows separately for each departure airport. Sort by code.")
# Would a larger count imply a higher rate? What denominator is missing?

# 05 · Penguins · paired observations ----
# A row describes a penguin. Keep rows with observed flipper length and body mass. A missing sex value alone should not exclude a row. Keep all eight columns.
# Hint: birds |> drop_na(___, ___)
birds <- read_csv("textbook/penguins.csv", show_col_types = FALSE)
x <- NULL
check(x, is.data.frame(x) && nrow(x)==342 && identical(names(x),names(birds)) && !anyNA(x$body_mass_g) && !anyNA(x$flipper_length_mm),
      "List the measurements used by the graph inside drop_na.")
# What would happen if you required every column to be complete?

# 06 · Penguins · build a graph ----
# Put flipper length in mm on the horizontal axis and body mass in g on the vertical axis. Map colour to species, use the complete measurement pairs, and draw points.
# Hint: ggplot(___, aes(___)) + ___
birds <- read_csv("textbook/penguins.csv", show_col_types = FALSE)
x <- NULL
check(x, inherits(x,"ggplot") && nrow(x$data)==342 && !anyNA(x$data$body_mass_g) && !anyNA(x$data$flipper_length_mm) && identical(rlang::as_label(x$mapping$x),"flipper_length_mm") && identical(rlang::as_label(x$mapping$y),"body_mass_g") && identical(rlang::as_label(x$mapping$colour),"species") && any(vapply(x$layers,function(z) inherits(z$geom,"GeomPoint"),logical(1))),
      "Use global mappings inside ggplot and add the point layer with +.")
# Print the result. Add axis labels. Compare the overall pattern with patterns within species.

# 07 · Diamonds · unequal group sizes ----
# Create one row per cut with columns cut and stones. Count stones in each group.
# Hint: diamonds |> count(___, name = "stones")
diamonds <- ggplot2::diamonds
x <- NULL
check(x, is.data.frame(x) && identical(names(x),c("cut","stones")) && nrow(x)==5 && all(x$stones[order(as.character(x$cut))]==c(1610,4906,21551,13791,12082)),
      "Use the cut category. Your counts should account for all 53,940 records.")
# Would raw counts alone show which cut is more expensive?

# 08 · Flights · a typical delay ----
# For each airport calculate median departure delay among observed delays, including early flights. Return origin and middle sorted by origin.
# Hint: flights |> group_by(___) |> summarise(middle = ___) |> arrange(___)
flights <- read_csv("textbook/flights_jan1.csv", show_col_types = FALSE)
x <- NULL
check(x, is.data.frame(x) && identical(names(x),c("origin","middle")) && identical(x$origin,c("EWR","JFK","LGA")) && all(x$middle==c(2,-1,-2)),
      "Remove missing observations only in the calculation. Early departures have negative values.")
# What would you want to know about the four missing values before ranking airports?
