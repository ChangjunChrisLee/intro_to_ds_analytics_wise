# WISE · Introduction to Data Science and Analytics
Prof. Changjun Lee · Sungkyunkwan University · 22 Dec 2026 – 7 Jan 2027

## Current timetable · 2026–27

Updated 31 December 2026. If you have an earlier ZIP, extract this one into a new folder and keep your own work. Open the new WISE.Rproj. Never replace a folder containing your drafts.

Syllabus.docx is the original syllabus. Follow the [course calendar](https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#home/calendar) for the revised sequence, the [Day 6 checklist](https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day6/finish6) for individual work and the [Day 12 checklist](https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day12/finish12) for the final project. In-person meetings run 09:00–12:30 KST.

| Day | Date | Activity and preparation |
|---|---|---|
| 01 | Tue 22 Dec 2026 | Data Science for Everyone · Data selfie |
| 02 | Wed 23 Dec 2026 | From Messy to Tidy · Survey and quality log |
| 03 | Thu 24 Dec 2026 | Seeing Patterns · Chart makeover |
| — | Fri 25 Dec 2026 | Holiday |
| 04 | Mon 28 Dec 2026 | Comparing People and Groups · Qualified comparison |
| 05 | Tue 29 Dec 2026 | Relationships and Change · Evidence storyboard |
| 06 | Wed 30 Dec 2026 | Data Detective Challenge · Individual Visual Data Story |
| 07 | Thu 31 Dec 2026 | Prediction Without the Hype · Team decision board, Gallery Walk and final project brief |
| 08 | Fri 1 Jan 2027 | From Patterns to Questions · Asynchronous WISE iCampus recordings and individual candidate |
| 09 | Mon 4 Jan 2027 | Checking AI Answers with Data · Seoul bike audit, K-means and team question approval |
| 10 | Tue 5 Jan 2027 | A Data Story with Quarto · Film example and team chart gallery |
| 11 | Wed 6 Jan 2027 | Choose & Build Your Data Story · Sensitivity check, gallery and rehearsal |
| 12 | Thu 7 Jan 2027 | Tell Your Data Story · Seven-minute presentation, three-minute Q&A and individual reflection |

### Days 1–7 · Keep, post or submit

- Days 1–5. Show your work in class and **keep** your code, outputs and revisions. No separate upload. On Day 4, replace each FILL before running that block. A self-check prints “Not yet” until you create the requested object.
- Day 6. Show both groups in one chart. Verify one number a second way yourself and explain a revision or the decision to keep the original. **Submit** one StudentID_D6.zip (10 MB maximum) by 2 January 2027 at 23:59 KST via the [Day 6 form and instructions](https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day6/finish6). Choose either detective.qmd + detective.html or story.pdf + chart.png + detective.R. Both formats carry the same credit.
- Day 7. In your assigned team, compare the two rules on the same 1,313 test hours. Run the error counts before setting your costs. **Post** your recommendation on the [decision board](https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day7/b7-10) from 11:35 to 12:15. Review two teams from 12:15 to 12:25. Save your decision and feedback by 12:30. No separate upload.

### Day 8 · Independent preparation

Watch both recordings on WISE iCampus. The week numbers belong to ML4HS.

1. ML4HS Week 4 · From Patterns to Questions (46:22)
2. ML4HS Week 12 · Data Freeze and Comparison Readiness (42:27)

Use day08.R as a reading guide or open notebooks/day08.ipynb. You can complete the exercise on paper. Only the final Steam sample check uses optional R code. Bring a candidate question, source and snapshot, reason it matters, unit and planned quality check to Day 9. For an external source, use only documentation and terms until your instructor approves the analysis.

### Days 9–12 · Team workflow

On Day 9, run day09.R for the simulated AI reply and the 10:40 clustering example. If you only need clustering, run day09_clusters.R instead. Do the clustering section once. Compare grouping 24 clock hours with predicting busy hours. Clustering is optional for your own project.

On Days 9–11 reserve 11:30–12:30 for [WISE Team Lab](https://docs.google.com/presentation/d/1he-RRdFagKZkuLExdlOiZuao02BtHm11BKMzPVAf69c/edit). Select your team number on the [Day 9](https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day9), [Day 10](https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day10) or [Day 11](https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day11) page. Check the day and team before editing. Keep all earlier slides intact. These are in-class posts with no separate upload. Build for 25 minutes, post for 5, visit two teams for 10, revise for 15 and save for 5. Day 9 teams request instructor approval from 11:45 and record the decision on their slide. For Day 10, save a copy of story.qmd as my-story.qmd next to WISE.Rproj, render it in RStudio and build a page for the approved project. If approval is pending, work through the supplied WISE examples only.

Day 11 has two parts in one class. Part A is an optional reference for the canvas and prototype. Use day11_choose.R, notebooks/day11_choose.ipynb or recall/day11_choose.R. Part B is the main studio. Use day11.R, notebooks/day11.ipynb or recall/day11.R with team.qmd. For the morning comparison, keep hours.qmd next to WISE.Rproj and travel_seoul_bikes.csv in data/. Rehearse at 11:45 and 12:15 for seven minutes plus three minutes of questions each time.

On 7 January, one representative submits the team package. Each student submits a separate personal reflection. Check [Day 12 → Finish](https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day12/finish12) for submission arrangements. The Day 6 form is for individual stories only.

## Start in RStudio

1. Install a recent R (4.2 or newer) and RStudio Desktop. Extract this ZIP first. Open WISE.Rproj. The project folder should contain data/ and day01.R side by side.
2. Open 00_setup.R. Run it once while online. If it reports an old package, update packages in RStudio and restart R. Look for six Class and six Free records. Check the Quarto message before rendering demo_cars.qmd.
3. For the first cloud activity upload notebooks/day01.ipynb to Google Colab. Check the runtime language is R. Run the preparation cell, then try the arithmetic. Return to RStudio for the saved script. Notebook cells write temporary data only in that runtime.
4. Use the WISE course hub for the full lessons, or read the notebook locally as JSON via a compatible notebook reader. Use day01.R for guided code. Work a complete expression at a time with Ctrl + Enter (Windows/Linux) or Cmd + Enter (Mac). Keep the project as your working directory. Never overwrite a supplied CSV.
5. Try recall/day01.R after the guided lesson. On the website, separate review downloads use the suffix _recall.R to distinguish them from guided scripts. Save your own attempt under a new name. Use reference.R for short examples. Use templates.md to plan submissions. Days 10–12 use the local RStudio Render button with Quarto, story.qmd and team.qmd. The examples/ folder contains worked HTML outputs.
6. For coding activities, begin in a new R session. Use Session → Restart R. Run from the top without loading a saved workspace. Save scripts and figures outside the raw data folder. Course and AI rules are in Syllabus.docx. Short missions are practice. Day 6 and the final team story carry the individual and team assessments.

## Find help while you code

From Day 2 through Day 12, use the inline R help in each online lesson to check what a function does and which package provides it. Start with [Day 2](https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day2/r-day2) or [search the R field guide](https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#guide/r-lookup) for a function such as `mutate()` or a package such as `dplyr`.

The guided scripts and notebooks link to selected sections of [R for Data Science, second edition](https://r4ds.hadley.nz/). Open the matching section when you want a longer example.

See DATA_SOURCES.md and data_dictionary.csv for provenance and field notes.

Optional coding checks · Open practice.R and run the setup section. Replace NULL one exercise at a time. The two textbook CSVs are already in textbook/. Use the R field guide in the course site for explanations. If your solution is equivalent but fails a naming or ordering check, discuss it with the instructor.
