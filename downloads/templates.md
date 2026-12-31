# WISE · Working notes
Save one copy for the lesson. Use placeholders or public data in AI prompts. Keep identifying information out of shared code.

Days 1–5 are in-class practice. Show your work and keep your files. No separate upload.

## 01 · Data selfie
Alias and recorded day / question / chart with units / two values / signed difference / one limitation / peer revision

## 02 · Quality log
Issue | Example ID | How detected | Decision | Rows affected | Check after export
---|---|---|---|---|---
 | | | | |

## 03 · Chart makeover
Original question / before and after / two design choices and their effects / what stayed constant / reader feedback

## 04 · Comparison
Unit and year / group sizes / center and spread / unusual case / optional sensitivity test / qualified conclusion

## 05 · Storyboard
Panel A · pattern and units
Panel B · change over time
Panel C · conditional comparison
Alternative explanation / data source / question we cannot resolve

## 06 · Individual visual data story
Choose one format. Both receive the same credit.

- **Quarto (recommended)**. [Get the starter](https://changjunchrislee.github.io/intro_to_ds_analytics_wise/downloads/WISE_Day06_Quarto_Starter.zip). Complete your own analysis and numerical check in detective.qmd. Write a short English report, show the chart and insert at least one inline R result. Keep `embed-resources: true` in the HTML settings. Render and open detective.html by itself.
- **Traditional**. Use WISE_Day06_Story_Template.docx or the same layout. Prepare one page in English, save the plot with ggsave() and rerun the script in a fresh session.

Use these prompts for either format.

- My question and headline
- My source, snapshot date, observations kept and exclusions
- One chart comparing both groups, with units
- Number of games in each period, both results and their gap
- My reason for choosing the statistic and one limitation
- I verified the number ___ a second way by ___. The result was ___. I changed or kept ___ because ___.
- AI tool and role, plus the result I verified in R, or “No AI used.”

Upload StudentID_D6.zip by 11:59 p.m. KST on Saturday, 2 January 2027 via [the Day 6 Google Form](https://docs.google.com/forms/d/e/1FAIpQLSe_ORmTDQhQvb_tpi812ni0D2f9EveHUpX8jjSwZZmPd0d2DA/viewform). Keep one ZIP at or below 10 MB. Recommended Quarto: detective.qmd and detective.html. Traditional: one-page story.pdf, chart.png and detective.R. Choose one format for the same credit. Leave out the CSV and all demo files. You may submit after class. Sign in with Google, attach one ZIP, click **Submit** and wait for confirmation.

## 07 · Would you deploy this AI?

Use your assigned team’s [decision board](https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day7/b7-10) from 11:35 to 12:15. Post one slide. Keep this evidence with your decision. No separate model card or upload.

- What would the alert trigger? Who benefits, and who pays for a mistake?
- What counted as busy? What was known at prediction time? What did we leave out?
- On the same 1,313 hours, how many did each rule get right? Baseline 668 (50.9%), tree 904 (68.8%).
- Baseline errors were 0 false alarms and 645 misses. Tree errors were 102 false alarms and 307 misses. Our costs per mistake are ___ and ___ because ___. Our totals are ___ and ___.
- If we change one cost, our recommendation ___. We would deploy / pilot / decline because ___. One limit is ___.

At 12:15, visit the next two teams, wrapping after Team 10. Ask one question on each slide. At 12:25, keep a note of what you changed or defended and why.

## 08 · From Patterns to Questions

Watch on WISE iCampus.

1. ML4HS Week 4 · From Patterns to Questions (46:22)
2. ML4HS Week 12 · Data Freeze and Comparison Readiness (42:27)

Individual preparation. No programming required.

My candidate question is …. My source and snapshot are …. One row represents …. This matters to … because …. Before analysis, I will check …. If the check fails, I will ….

## 09 · AI verification

Keep your audit notes. Post your question and evidence during team time.

Claim | Evidence needed | R check | Independent check | Verdict | Correction
---|---|---|---|---|---
 | | | | |
Privacy risk / unsupported inference / how I checked the answer / what I disclosed

## 09 · Which clock hours look alike?

One point represents ___ . When K changes from 2 to 3, 08:00 and 19:00 ___ . What the grouping cannot show ___ .

## 09 · Team question approval

Dataset and source / proposed question / why it matters / quality check / WISE fallback / instructor decision and date / revisions requested

Check the source documentation and permissions for an external proposal. Wait for approval before any external data analysis.

## 10 · Quarto team draft and peer review
Save the film exercise as my-story.qmd and keep it separate from the team report.
Reader and intended action / headline in your words / numerical check / chart feedback / citation / missing limit / change after render

## 11A · Optional reference for the team canvas and prototype
Dataset with source and use terms / research question / why it matters
External data require instructor approval before analysis. Record approval here.
Audience / row unit / fields and units / exclusions / planned comparison / chart sketch / minimum deliverable / optional extension / responsibilities / date of instructor check-in / prototype

## 11B · Main studio and rehearsal
Prepare from 11:30 to 11:45. Rehearse from 11:45 to 11:55 and again from 12:15 to 12:25. Each run includes seven minutes of presentation and three minutes of questions.
Evidence sequence / sensitivity check / reproduce from a clean session / peer objection / revision / named presenter and time for each part / likely questions

## Gallery Walk · Days 9–11

Open [WISE Team Lab](https://docs.google.com/presentation/d/1he-RRdFagKZkuLExdlOiZuao02BtHm11BKMzPVAf69c/edit) using your team number on [Day 9](https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day9), [Day 10](https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day10) or [Day 11](https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day11). Check the day and team. Keep earlier slides. No separate uploads. Build from 11:30 to 11:55, post by 12:00, visit the next two team numbers for five minutes each and leave a comment on each (after 10, start at 1). Revise at 12:10 and save by 12:30.

| Day | What we show | What the reader checks | Our response |
|---|---|---|---|
| 9 | Question, source, unit and reason | Which variable supports this comparison? | Edit and approval status |
| 10 | Chart, headline, n and units | Which claim does the chart support? | Re-rendered change |
| 11 | Two estimates and a limit | Which assumption matters most? | Rehearsed answer and timing |

## 12 · Showcase
Present for seven minutes and take questions for three. Use the [Day 12 submission checklist](https://changjunchrislee.github.io/intro_to_ds_analytics_wise/#day12/finish12) for both hand-ins.

- Team representative ___ . Editable QMD / rendered HTML / presentation / permitted inputs or data access instructions / packages and steps / sources / contributions / AI disclosure. Fresh-session check by ___ .
- Each student separately. My initial assumption was ___ . Evidence that changed it ___ . My own contribution ___ . How I checked it, including any AI assistance ___ . One choice I would test next and why ___ .

Keep personal reflections out of the shared slide deck. The Day 6 form is only for the individual visual story.

## AI disclosure, when applicable
Tool and purpose / what I shared / what I used or rejected / how I verified it / what remains uncertain
