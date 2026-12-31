# Day 9 | Which clock hours look alike?
# Run in WISE.Rproj. Start with the same classroom CSV used on Day 7.
# One row in bike represents one citywide date and hour.
library(tidyverse)
bike <- read_csv("data/travel_seoul_bikes.csv", show_col_types = FALSE)
operating <- bike |> filter(functioning_day)

# A. Give each clock hour two coordinates. Keep holidays on their calendar day.
profiles <- operating |>
  mutate(weekend = weekday %in% c("Saturday", "Sunday")) |>
  group_by(hour) |>
  summarise(mon_fri = mean(bike_count[!weekend]),
            sat_sun = mean(bike_count[weekend]),
            .groups = "drop") |>
  arrange(hour)
profiles |> filter(hour %in% c(8, 19)) |> print()
stopifnot(nrow(profiles) == 24, !anyNA(profiles))

# B. Use the two means as features. The clock hour identifies each point.
# Pick starting profiles explicitly so the class can reproduce the display.
x <- as.matrix(select(profiles, mon_fri, sat_sun))
starts <- match(c(4, 18, 12), profiles$hour)
fit2 <- kmeans(x, centers = x[starts[1:2], ], algorithm = "Lloyd")
fit3 <- kmeans(x, centers = x[starts, ], algorithm = "Lloyd")
groups <- profiles |>
  mutate(k2 = fit2$cluster, k3 = fit3$cluster)
groups |> filter(hour %in% c(8, 19)) |> print()
print(fit2$size)
print(fit3$size)
print(round(fit3$centers, 1))

# C. Each panel has its own group labels. Compare membership within each panel.
panel <- groups |>
  pivot_longer(c(k2, k3), names_to = "choice", values_to = "group")
chart <- ggplot(panel, aes(mon_fri, sat_sun)) +
  geom_point(aes(colour = factor(group), shape = factor(group)), size = 3) +
  geom_text(data = filter(panel, hour %in% c(8, 19)),
            aes(label = sprintf("%02d:00", hour)), nudge_y = 90) +
  facet_wrap(~choice, nrow = 1) +
  coord_equal(xlim = c(0, 1800), ylim = c(0, 1400)) +
  labs(x = "Mon–Fri mean rentals per operating hour",
       y = "Sat–Sun mean rentals per operating hour",
       colour = "Group", shape = "Group") +
  theme_minimal(base_size = 11) +
  theme(legend.position = "bottom")
print(chart)
# Which hours stay together? What can these groups tell you about trip purpose?
# No Busy/Quiet label entered the fit. There is no known group answer to score.
# Source: WISE classroom copy of Seoul Bike Sharing Demand (UCI, 10.24432/C5F62R).
