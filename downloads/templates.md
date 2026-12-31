# WISE · Working notes
Save one copy for the lesson. Use placeholders or public data in AI prompts. Keep identifying information out of shared code.

## 01 · Data selfie
Alias and recorded day / question / chart with units / two values / signed difference / one limitation / peer revision

## 02 · Quality log
Issue | Example ID | How detected | Decision | Rows affected | Check after export
---|---|---|---|---|---
 | | | | |

## 03 · Chart makeover
Original question / before and after / two design choices and their effects / what stayed constant / reader feedback

## 04 · Comparison
Unit and year / group sizes / center and spread / unusual case / result of sensitivity test / qualified conclusion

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
- My chart and units
- Number of games in each period, both results and their gap
- My reason for choosing the statistic and one limitation
- I checked ___ by ___. The result was ___. I changed or kept ___ because ___.
- AI tool and role, plus the result I verified in R, or “No AI used.”

Upload StudentID_D6.zip by 11:59 p.m. KST on Saturday, 2 January 2027 via [the Day 6 Google Form](https://docs.google.com/forms/d/e/1FAIpQLSe_ORmTDQhQvb_tpi812ni0D2f9EveHUpX8jjSwZZmPd0d2DA/viewform). Keep one ZIP at or below 10 MB. Recommended Quarto: detective.qmd and detective.html. Traditional: one-page story.pdf, chart.png and detective.R. Choose one format for the same credit. Leave out the CSV and all demo files. You may submit after class. Sign in with Google, attach one ZIP, click **Submit** and wait for confirmation.

## 07 · Model card
Intended decision / threshold and prediction time / training and test windows / features / excluded information / baseline and model with denominators / one branch / false alarms and misses / whom errors affect / limits

## 07 · Team formation

Team / audience / shared notes location / decision recorder / one idea per member

## 08 · From Patterns to Questions

Watch on WISE iCampus.

1. ML4HS Week 4 · From Patterns to Questions (46:22)
2. ML4HS Week 12 · Data Freeze and Comparison Readiness (42:27)

Individual preparation. No programming required.

My candidate question is …. My source and snapshot are …. One row represents …. This matters to … because …. Before analysis, I will check …. If the check fails, I will ….

## 09 · AI verification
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
Reader and intended action / headline in your words / numerical check / chart feedback / citation / missing limit / change after render

## 11A · Optional reference for the team canvas and prototype
Dataset with source and use terms / research question / why it matters
External data require instructor approval before analysis. Record approval here.
Audience / row unit / fields and units / exclusions / planned comparison / chart sketch / minimum deliverable / optional extension / responsibilities / date of instructor check-in / prototype

## 11B · Main studio and rehearsal
Evidence sequence / sensitivity check / reproduce from a clean session / peer objection / revision / named presenter and time for each part / likely questions

## Gallery Walk · Days 9–11

Open [WISE Team Lab](https://docs.google.com/presentation/d/1he-RRdFagKZkuLExdlOiZuao02BtHm11BKMzPVAf69c/edit) at today's divider. Keep earlier slides. Build from 11:30, post by 12:00, visit the next two team numbers for five minutes each and leave a comment on each (after 10, start at 1). Revise at 12:10 and save by 12:30.

| Day | What we show | What the reader checks | Our response |
|---|---|---|---|
| 9 | Question, source, unit and reason | Which variable supports this comparison? | Edit and approval status |
| 10 | Chart, headline, n and units | Which claim does the chart support? | Re-rendered change |
| 11 | Two estimates and a limit | Which assumption matters most? | Rehearsed answer and timing |

## 12 · Showcase
Seven-minute talk / three-minute Q&A / reproducible report / presentation / individual reflection on a decision changed by evidence

## AI disclosure, when applicable
Tool and purpose / what I shared / what I used or rejected / how I verified it / what remains uncertain
