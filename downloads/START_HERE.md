# WISE · Introduction to Data Science and Analytics
Prof. Changjun Lee · Sungkyunkwan University · 22 Dec 2026 – 7 Jan 2027

## Current timetable · 2026–27

Follow this updated timetable for class activities. Syllabus.docx is the original syllabus. Its earlier sequence for Days 7–11 has been revised. In-person meetings run 09:00–12:30 KST.

| Day | Date | Activity and preparation |
|---|---|---|
| 01 | Tue 22 Dec 2026 | Data Science for Everyone · Data selfie |
| 02 | Wed 23 Dec 2026 | From Messy to Tidy · Survey and quality log |
| 03 | Thu 24 Dec 2026 | Seeing Patterns · Chart makeover |
| — | Fri 25 Dec 2026 | Holiday |
| 04 | Mon 28 Dec 2026 | Comparing People and Groups · Qualified comparison |
| 05 | Tue 29 Dec 2026 | Relationships and Change · Evidence storyboard |
| 06 | Wed 30 Dec 2026 | Data Detective Challenge · Individual Visual Data Story |
| 07 | Thu 31 Dec 2026 | Prediction Without the Hype · Model card, team formation and final project brief |
| 08 | Fri 1 Jan 2027 | From Patterns to Questions · Asynchronous WISE iCampus recordings and individual candidate |
| 09 | Mon 4 Jan 2027 | AI-Assisted and Responsible Data Analysis · Seoul bike audit, K-means and team question approval |
| 10 | Tue 5 Jan 2027 | A Data Story with Quarto · Film example and team chart gallery |
| 11 | Wed 6 Jan 2027 | Choose & Build Your Data Story · Sensitivity check, gallery and rehearsal |
| 12 | Thu 7 Jan 2027 | Tell Your Data Story · Seven-minute presentation, three-minute Q&A and individual reflection |

### Day 8 · Independent preparation

Watch both recordings on WISE iCampus. The week numbers belong to ML4HS.

1. ML4HS Week 4 · From Patterns to Questions (46:22)
2. ML4HS Week 12 · Data Freeze and Comparison Readiness (42:27)

Use day08.R as a reading guide or open notebooks/day08.ipynb. You can complete the exercise on paper. Only the final Steam sample check uses optional R code. Bring a candidate question, source and snapshot, reason it matters, unit and planned quality check to Day 9. For an external source, use only documentation and terms until your instructor approves the analysis.

### Days 9–12 · Team workflow

On Day 9, audit the simulated reply in day09.R, then open day09_clusters.R. See how grouping 24 hours differs from predicting busy hours. You can try the same comparison in hours.qmd. Clustering is optional for your own project.

On Days 9–11 reserve 11:30–12:30 for [WISE Team Lab](https://docs.google.com/presentation/d/1he-RRdFagKZkuLExdlOiZuao02BtHm11BKMzPVAf69c/edit). Use the divider for the day. Build for 25 minutes, post for 5, visit two teams for 10, revise for 15 and save for 5. Day 9 teams request instructor approval from 11:45 and record the decision on their slide. For Day 10, render story.qmd in local RStudio, then build a page for the approved project. If approval is pending, work through the supplied WISE examples only.

Day 11 has two parts in one class. Part A is an optional reference for the canvas and prototype. Use day11_choose.R, notebooks/day11_choose.ipynb or recall/day11_choose.R. Part B is the main studio. Use day11.R, notebooks/day11.ipynb or recall/day11.R with team.qmd. Save a reproducible draft and rehearse before the Day 12 showcase.

## Start in RStudio

1. Install a recent R (4.2 or newer) and RStudio Desktop. Extract this ZIP first. Open WISE.Rproj. The project folder should contain data/ and day01.R side by side.
2. Open 00_setup.R. Run it once while online. If it reports an old package, update packages in RStudio and restart R. Look for six Class and six Free records.
3. For the first cloud activity upload notebooks/day01.ipynb to Google Colab. Check the runtime language is R. Run the preparation cell, then try the arithmetic. Return to RStudio for the saved script. Notebook cells write temporary data only in that runtime.
4. Use the WISE course hub for the full lessons, or read the notebook locally as JSON via a compatible notebook reader. Use day01.R for guided code. Work a complete expression at a time with Ctrl + Enter (Windows/Linux) or Cmd + Enter (Mac). Keep the project as your working directory. Never overwrite a supplied CSV.
5. Try recall/day01.R with no demonstration code after the guided lesson. Save your own attempt under a new name. Use reference.R for short examples. Use templates.md to plan submissions. Days 10–12 use the local RStudio Render button with Quarto, story.qmd and team.qmd. The examples/ folder contains worked HTML outputs.
6. For coding activities, begin in a new R session. Use Session → Restart R. Run from the top without loading a saved workspace. Save scripts and figures outside the raw data folder. Course and AI rules are in Syllabus.docx. Short missions are practice. Day 6 and the final team story carry the individual and team assessments.

## Find help while you code

From Day 2 through Day 12, use the inline R help in each online lesson to check what a function does and which package provides it. Start with [Day 2](https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day2/r-day2) or [search the R field guide](https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#guide/r-lookup) for a function such as `mutate()` or a package such as `dplyr`.

The guided scripts and notebooks link to selected sections of [R for Data Science, second edition](https://r4ds.hadley.nz/). Open the matching section when you want a longer example.

See DATA_SOURCES.md and data_dictionary.csv for provenance and field notes.

Optional coding checks · Open practice.R and run the setup section. Replace NULL one exercise at a time. The two textbook CSVs are already in textbook/. Use the R field guide in the course site for explanations. If your solution is equivalent but fails a naming or ordering check, discuss it with the instructor.
