# AI visuals, Q&A, R and Python

## Decomposition tree

- **Use for:** breaking a number down by any field, in any order.
- **Fields:** Analyze (a measure or aggregate), Explain by.
- AI splits pick the next field with the highest or lowest value. Authors can lock levels.
- **Watch out:** 50 levels, 5,000 points, top 10 per level. Not on on-premises Analysis Services.

## Key influencers

- **Use for:** what drives a result up or down.
- **Fields:** Analyze, Explain by, Expand by (sets the level of detail when analysing a measure).
- **Watch out:**
  - No DirectQuery, and no live connection to Analysis Services.
  - Aim for 100+ rows of the result you're studying and 10+ to compare with.
  - Explain by fields must have one value per row of the analysed table. Count or pivot anything more detailed.
  - It finds patterns, not proof of cause. It runs on a sample of 10,000 points.

## Narrative (smart narrative)

- **Use for:** a written summary of a page or visual.
- **Custom mode:** editable text with live values. Updates as readers filter. Up to 4 summaries per visual and 16 per page. Can't summarise tables, matrices or custom visuals.
- **Copilot mode:** needs Copilot on a paid Fabric capacity. Readers must press refresh after filtering, and you change the text with prompts only.

## Anomaly detection

- A line chart feature, not a visual of its own. Flags unexpected points and suggests reasons.
- **Watch out:** one series over time, no Legend or secondary axis, at least four points.

## Q&A (going away)

Readers type a question and get a chart. Don't add it to new reports; Learn suggests Copilot instead. Dates are in [visuals/choosing.md](choosing.md).

## R (`scriptVisual`) and Python (`pythonVisual`): retiring May 2027

- After retirement they stop working in published reports, including older ones. Python in Power Query isn't affected.
- **Fields:** Values. The script gets them as a table named `dataset`, with duplicate rows removed. Add an index column to keep every row.
- The result is a still image: no tooltips, and it can't filter other visuals.
- Limits: 150,000 rows, 72 DPI, five minutes in Desktop. R in the service stops after 60 seconds.

## Sources (read 2026-12-13)

[Decomposition tree](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-decomposition-tree) ·
[Key influencers](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-influencers) ·
[Smart narrative](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-smart-narrative) ·
[Copilot narrative](https://learn.microsoft.com/en-us/power-bi/create-reports/copilot-create-narrative) ·
[Anomaly detection](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-anomaly-detection) ·
[Q&A](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-q-and-a) ·
[Script visuals](https://learn.microsoft.com/en-us/power-bi/create-reports/script-visuals-overview) ·
[R in Desktop](https://learn.microsoft.com/en-us/power-bi/create-reports/desktop-r-visuals) ·
[R in the service](https://learn.microsoft.com/en-us/power-bi/visuals/service-r-visuals) ·
[Python](https://learn.microsoft.com/en-us/power-bi/connect-data/desktop-python-visuals)
