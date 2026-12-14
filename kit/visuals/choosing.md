# Choosing a visual, and what applies to all of them

## Which visual?

| I want to… | Use | Notes in |
| --- | --- | --- |
| Compare categories | Bar (long names) or column | [charts](charts.md) |
| Show a trend | Line; area to stress volume | [charts](charts.md) |
| Compare two measures with different scales | Combo, or line with a secondary axis | [charts](charts.md) |
| Show rank changing over time | Ribbon | [charts](charts.md) |
| Explain how a total was reached | Waterfall | [charts](charts.md) |
| Show parts of a whole | Pie or donut (few slices), treemap (many) | [charts](charts.md) |
| Show stages of a process | Funnel | [charts](charts.md) |
| Show how two numbers relate | Scatter; bubble for a third number | [charts](charts.md) |
| Show a schedule | Gantt (preview) | [charts](charts.md) |
| Show exact values | Table; matrix to pivot | [tables](tables.md) |
| Show a headline number | Card | [cards](cards-kpi.md) |
| Show progress to a target | KPI (with trend) or gauge | [cards](cards-kpi.md) |
| Show places | Azure Maps, shape map | [maps](maps.md) |
| Let readers filter | One of the four slicers | [slicers](slicers.md) |
| Find out why a number moved | Decomposition tree, key influencers | [AI](ai-scripts.md) |
| Add text, images, buttons, apps | Text box, image, button and others | [other](other.md) |

## Avoid in new reports

| Visual | Why (per Learn) |
| --- | --- |
| R and Python visuals | Retire May 2027; published ones stop working too |
| Q&A visual | Going away. Learn's pages disagree on when: December 2026 or February 2027 |
| Map and filled map (Bing) | Will be deprecated, no date yet. Use Azure Maps where it's available |
| Old card and multi-row card | Replaced by the new card in November 2025 |

## Internal names (`visualType` in `visual.json`)

All listed, with their fields and settings, in [visual-reference/](../visual-reference/index.md). Don't guess a name.

Formatting names match between `visual.json` and theme files.

## Data limits

| Visual | Limit |
| --- | --- |
| Bar, column, ribbon | Categorical axis: loads 500 categories at a time, top 60 series. Continuous axis: 10,000 points, top 20 series |
| Pie, donut | 3,500 points; top 1,000 legend items (500 legend × 20 details if both are used) |
| Treemap | 3,500 points; top 500 groups, top 20 details |
| Funnel, KPI | 3,500 |
| Waterfall | 3,500 categories; with a breakdown, 30 categories at a time and top 200 breakdowns |
| Scatter | 3,500 by default, up to 10,000 |
| Table | Loads 500 rows at a time, 150 columns |
| Matrix | Loads 500 rows at a time, 100 columns |
| Slicer | Loads 200 values at a time |
| Map (Bing), filled map | 3,500 |
| Azure Maps | 30,000 |
| Shape map | 1,500 |
| R, Python | 150,000 rows |

## Analytics pane

| Feature | Works on |
| --- | --- |
| Trend line | Area, clustered column, line, line and clustered column (needs time data) |
| Min, max, average, median, percentile lines | Area, clustered bar and column, line, scatter |
| Error bars | Clustered bar and column, line, line and clustered column |
| Forecast, anomalies | Line only |
| Symmetry shading | Scatter only |

## Small multiples

- Bar, column, line and area charts only, up to a 6 × 6 grid.
- Turned off inside small multiples: zoom sliders, trend lines, forecasting, total labels on stacked charts, hierarchical axis labels.

## Themes and defaults

- New reports use the **Fluent 2** base theme: 1920 × 1080 pages, titles on, axis titles off. Also available: Classic 2026 and Classic 2018.
- Priority: formatting on the visual, then the custom theme, then the base theme.
- Full guide: [themes/theme-files.md](../themes/theme-files.md).
- Theme structure: `visualStyles` > visual name > preset name (`*` = default) > card name (`*` = all) > `[{ property: value }]`.

## Sources (read 2026-12-13)

- [Visualizations overview](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualizations-overview)
- [Data point limits](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-data-points)
- [Analytics pane](https://learn.microsoft.com/en-us/power-bi/transform-model/desktop-analytics-pane)
- [Small multiples](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-small-multiples)
- [Visual defaults](https://learn.microsoft.com/en-us/power-bi/create-reports/power-bi-reports-visual-defaults)
- [Custom themes](https://learn.microsoft.com/en-us/power-bi/create-reports/report-themes-create-custom)
- [Script visuals and retirement](https://learn.microsoft.com/en-us/power-bi/create-reports/script-visuals-overview)
- [Q&A visual](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-q-and-a)
