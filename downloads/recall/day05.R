# Day 5 · Relationships and Change · Recall practice
# Work from the questions. Use the lesson if stuck.
# Files: data/travel_seoul_bikes.csv

# 09:00–09:15   Draw a forecast before seeing the data ----
# Sketch two possible curves. Label temperature in degrees Celsius across the bottom and
# rentals per hour up the side. Mark a range of temperatures that would help distinguish
# the curves. Compare your reasoning with a neighbour.



# 09:15–09:35   Learn to read a fitted line ----
# Draw your line on a sketch before running the second plot. Find a region where cars
# with similar engines have different fuel economy. Build a version using city mileage,
# `cty`, and compare the directions.



# 09:35–09:50   Put a number on direction ----
# Replace the toy rental counts with 10, 20, 30, 40 and 50. Predict and check the new r.
# Reverse just this increasing toy sequence and repeat the calculation.



# 09:50–10:10   Choose comparable operating hours ----
# Write an inclusion rule in everyday words. Check counts for the full file and for
# 14:00. Calculate how many candidate afternoons you excluded. Name one question that
# still requires keeping the closed hours.



# 10:10–10:30   Panel A. Describe the full year ----
# Write one line finding the afternoon with the most rentals. Mark that point and the
# hottest point on your sketch. Write a sentence describing both the overall direction
# and one exception.



# 10:40–11:00   Turn dates into comparable months ----
# Read the June and August rows aloud. Compute August minus June for each mean. Check
# that the sum of monthly observation counts equals the number used in Panel A.



# 11:00–11:20   Panel B. Trace the time pattern ----
# Build a separate time plot from memory for mean temperature. Compare the two peak
# months. Add one subtitle to Panel B that a reader could verify from the monthly table.



# 11:20–11:45   Panel C. Test the summer pattern independently ----
# Start with blank lines. Inspect the season labels and count the groups. Save the
# operating summer afternoons as `summer`. Report the count and r. Build `panel_c` as a
# labelled scatterplot with a fitted line. Use the same variables as Panel A. Finally,
# calculate a separate correlation for every season.



# 11:45–12:10   Challenge the explanation and assemble the storyboard ----
# Write a one-sentence caption per panel. Include the observation unit, restricted dates
# or season and one checkable number. Save each plot with a separate explicit `plot`
# argument. Arrange the three PNGs in one document or present them as an ordered
# sequence. Give one alternative explanation and describe the data needed to examine it.



# 12:10–12:30   Defend a decision under uncertainty ----
# Give a one-minute briefing to a partner. Have the listener identify the strongest and
# weakest claims. Exchange roles, revise the final sentence and rerun the script from a
# clean session. Verify the three saved figures against the source table.



# Stretch · Try only summer afternoons with zero recorded rainfall in that hour. Predict
# the change, then report how many records remain and the new r. Explain why selecting
# dry hours still leaves differences in humidity and schedules.
# Submit · Three ordered panels with captions, a source line for Seoul Bike Sharing
# Demand (UCI, December 2017 to November 2018), one alternative explanation and a
# limitation. Keep the script that rebuilds all three panels.
# Exit · At 18:00 the summer association is weakly positive. Does that prove the 14:00
# analysis is wrong? Identify the changed condition and one possible reason it matters.
