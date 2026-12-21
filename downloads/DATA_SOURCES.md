# WISE 2026–27 — Data sources, licensing and transformations

Frozen classroom release, 2026-12-16. The following five historical packs are real observations, not synthetic data. Snapshots are historic and must not be described as present-day metrics. Every file is UTF-8 CSV with blank unknown values.

## Music: music_radio.csv (2,229 rows)
- FiveThirtyEight, Classic Rock (2014), https://github.com/fivethirtyeight/data/tree/master/classic-rock
- Full source: classic-rock-song-list.csv, Git blob 9d2c35edd0e1a3f42f1b76d2e4e14a2f696aac9d. Repository data license: https://github.com/fivethirtyeight/data/blob/master/README.md (CC BY 4.0).
- Retained song, artist, release year and play count; trimmed labels, converted release year to nullable integer, derived decade. All 2,229 rows retained; 577 unknown release years (and corresponding decades).
- Unit: song/artist entry. Radio plays in the source's observation window; not streaming popularity or a representative sample of all music.

## Travel: travel_seoul_bikes.csv (8,760 rows)
- Easwaramoorthy, S. (2020). *Seoul Bike Sharing Demand* [Dataset]. UCI Machine Learning Repository. https://doi.org/10.24432/C5F62R ; CC BY 4.0, https://archive.ics.uci.edu/dataset/560/seoul+bike+sharing+demand
- Full CSV obtained through the GitHub copy: https://github.com/Itskindastrange/Seoul-Bike-Sharing-Demand-UCI-Dataset/blob/main/SeoulBikeData.csv — Git blob 6dee5334e5492ca9befa8dad03dcc18e3c55f09c. All 8,760 rows were checked against the original UCI download. Every retained and derived value matched after applying the transformations below. Verified complete 365-day × 24-hour sequence, Dec 1, 2017–Nov 30, 2018.
- Renamed columns, parsed dates as ISO, converted holiday and functioning flags to TRUE/FALSE, derived weekday. All 8,760 rows retained; no missing cells. Each row describes one hourly aggregate, not a person. Closed hours are not comparable with operational hours.
- Primary introductory studies: Sathishkumar, V. E., Park, J., & Cho, Y. (2020). Using data mining techniques for bike sharing demand prediction in metropolitan city. *Computer Communications, 153*, 353–366. https://doi.org/10.1016/j.comcom.2020.02.007; Sathishkumar, V. E., & Cho, Y. (2020). A rule-based model for Seoul Bike sharing demand prediction using weather data. *European Journal of Remote Sensing, 53*(sup1), 166–183. https://doi.org/10.1080/22797254.2020.1725789
- Counts cannot measure unmet demand, available bicycles, route quality or safety.

## Movies: movies_ratings.csv (146 rows)
- FiveThirtyEight, Fandango (2015), https://github.com/fivethirtyeight/data/tree/master/fandango ; CC BY 4.0 as declared in the repository README above.
- Full source fandango_score_comparison.csv, Git blob 8cca4873341bb9e424da518ea2cfc3d0647aeec4. Selected scores/votes, derived critic–audience percentage-point gap and displayed–underlying star gap. All 146 rows retained.
- Unit: selected film with rating data as of Aug 24, 2015. Source selection includes a Fandango review threshold and cross-site rating availability. This is not a random film sample; score definitions and rating populations differ.

## Games: games_steam.csv (200 rows)
- Crawlora (2026). *Steam Catalog Dataset — State of Steam 2026*. https://github.com/Crawlora-org/steam-catalog-data ; provider declares CC BY 4.0.
- Full public sample data/sample.jsonl, Git blob 02783c6badda92ff44bde98c5ae24196775993eb. July 11, 2026 snapshot; selected top 200 games by estimated owners, not the full study catalogue.
- Retained app ID, title, release year, free status, storefront price and positive/negative review counts; converted cents to USD and calculated total reviews and positive percentage. No estimated ownership or third-party metacritic fields retained. One release year is unknown. Price is not a current quote; reviews are not sales or unique players. Provider's license is not an independent legal warranty about upstream platform terms.

## Global: global_gapminder.csv (1,704 rows)
- Jennifer Bryan, *gapminder: Data from Gapminder*, CC0, https://cran.r-project.org/package=gapminder ; https://doi.org/10.5281/zenodo.594018 ; original source https://www.gapminder.org/data/
- Retained the complete 142-country, 12-year teaching excerpt via Plotly Express from v1; renamed fields to snake_case. Country-year unit, historical PPP-adjusted GDP per capita, population and life expectancy; not happiness.
- The observations 1952–2007 are a teaching extract, not today's global development measures.

CC BY 4.0: https://creativecommons.org/licenses/by/4.0/ — credit the creator, link to license/source and indicate modifications. CC0: https://creativecommons.org/publicdomain/zero/1.0/. No affiliation or endorsement is implied. When sharing a chart or report, include the source, snapshot date, license and any changes you made. Review the linked provider terms before reusing the data in a different project.

## Three additional files written for the rebuilt course
media_day.csv, survey.csv and countries.csv are instructor practice fixtures created for this course. All student and survey records are invented. The country lookup contains four real labels. Use these examples for learning and disclose simulation in any report. They provide no evidence about real people or countries. Source variables in the five historical packs above are unchanged. Course examples also use mpg and diamonds from ggplot2, distributed through the R package. See help in R with ?ggplot2::mpg and ?ggplot2::diamonds.

## Textbook practice (textbook folder)
- Hadley Wickham, nycflights13 v1.0.2, US Bureau of Transportation Statistics via the package, CC0, https://cran.r-project.org/package=nycflights13. Filtered the package flights object to January 1, 2013 (842 records), retained ten fields, wrote missing values as blank. One row is a scheduled flight. year, month and day are the departure date. origin and dest are airport codes, carrier is the airline code, flight is a flight number. dep_delay and arr_delay are minutes relative to schedule (negative means early). distance is miles. This one-day excerpt cannot describe typical annual conditions.
- Allison Horst, Alison Hill and Kristen Gorman, palmerpenguins v0.1.1, CC0, https://doi.org/10.5281/zenodo.3960218. Package inst/extdata/penguins.csv preserved. 344 penguin records. species, island, sex and observation year describe the case. bill_length_mm, bill_depth_mm, flipper_length_mm are millimetres. body_mass_g is grams. NA means unknown. https://allisonhorst.github.io/palmerpenguins/
- Hadley Wickham et al., ggplot2, mpg and diamonds supplied by the installed package. https://ggplot2.tidyverse.org/reference/mpg.html and https://ggplot2.tidyverse.org/reference/diamonds.html. Exercises are original WISE practice tasks referring to the linked R4DS chapters.
