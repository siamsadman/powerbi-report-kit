# Cards, KPI, gauge, goals

## Card (`cardVisual`)

- **Use for:** headline numbers. One card visual can hold several measures, which loads faster than separate cards.
- **Fields:** Values, Categories, Trend axis (preview). Reference labels and their details are added in the Format pane.
- **Parts of a card:** callout (the number), reference labels, image, trend chart.
- **Watch out:**
  - Numbers are shortened by default (`12K`). Set **Display units** to **None** for the full number.
  - All values in one card visual share the same trend axis. A trend chart shows about 100 points.
  - Reference labels take half the card by default. Change it with **Cards > Layout > Callout size**.
  - If every card shows the same image, change **Apply settings to** from **All** to a specific value.
  - **Fixed size** and **Fit to space** can't both be on. With Fit to space on, 4 rows at most.

## Card and multi-row card (old)

Existing ones keep working. Learn recommends the new card for new reports.

## KPI

- **Use for:** one measure against a target, with its trend behind it.
- **Fields:** Value, Trend axis, Target.
- **Watch out:**
  - It has no sort option. In Desktop, sort a chart by date first, then convert it to a KPI.
  - No trend showing? Learn says to check that the column is continuous and has no blanks.
  - Set the direction to say whether high or low is good.

## Gauge

- **Use for:** one value's progress towards a goal.
- **Fields:** Value, Minimum value, Maximum value, Target value.
- **Watch out:** by default it runs from 0 to double the value, so the value always sits halfway. Set your own maximum. The needle marks the target, not the value.

## Goals (scorecard visual)

- Shows metrics tracked in a Power BI service scorecard. You create scorecards in the service, not in PBIP files.
- Creating and sharing scorecards needs Pro, except in My Workspace. No row-level security, 1,000 goals at most, four levels of subgoals.

## Sources (read 2026-12-13)

[Card](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-card) ·
[KPI](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-kpi) ·
[Gauge](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-radial-gauge-charts) ·
[Goals](https://learn.microsoft.com/en-us/power-bi/create-reports/service-goals-introduction) ·
[Create scorecards](https://learn.microsoft.com/en-us/power-bi/create-reports/service-goals-create)
