# Charts

Field names are the ones shown in Desktop's **Build visual** pane. Data limits are in [visuals/choosing.md](choosing.md).

## Bar and column (stacked, clustered, 100% stacked)

- **Use for:** comparing categories. Columns for time, bars for long names.
- **Fields:** X-axis, Y-axis, Legend, Small multiples.
- **Watch out:**
  - Several measures on the Y-axis means no Legend.
  - The zoom slider needs a **Continuous** axis in Learn's walkthrough.
  - You can't set axis intervals by hand or where a categorical axis starts scrolling. Use a continuous axis for dates.
  - Colour can follow a gradient, rules, or a measure that returns a hex code.

## Line

- **Use for:** trends over continuous data.
- **Fields:** X-axis, Y-axis, Secondary Y-axis, Legend, Small multiples.
- **Watch out:**
  - Several measures on the Y-axis means no Legend.
  - Anomaly detection and forecasting need one series and a continuous axis.
  - Continuous axes join across missing points. Categorical axes can show gaps.
  - Series labels at the end of lines often read better than a legend.

## Area (basic, stacked, 100% stacked)

- **Use for:** the size of change over time.
- **Fields:** same as line.
- **Watch out:** selecting an area doesn't cross-filter other visuals, though other visuals can filter it.

## Combo (line and column)

- **Use for:** two measures with different scales, or actual against target.
- **Fields:** X-axis, Column y-axis, Line y-axis.
- **Watch out:** the secondary axis shows or hides itself depending on the data ranges. Set the **Secondary y-axis** toggle to fix it either way.

## Ribbon

- **Use for:** rank over time; the highest value is always on top.
- **Fields:** X-axis, Y-axis, Legend.
- **Watch out:** it has no Y-axis labels, so turn on data labels.

## Waterfall

- **Use for:** how ups and downs lead from a starting value to a final one.
- **Fields:** Category, Breakdown, Y-axis.
- **Watch out:** **Maximum breakdowns** sets how many contributors show; the rest become "Other".

## Pie and donut

- **Use for:** parts of a whole with few slices.
- **Fields:** Legend, Values, Details.
- **Watch out:**
  - Only donuts can show a value in the centre, and it hides if there's too little room.
  - Conditional formatting isn't officially supported.

## Treemap

- **Use for:** many parts of a whole, or a hierarchy.
- **Fields:** Category, Details, Values.
- **Watch out:** colour saturation and Details can't be used together.

## Funnel

- **Use for:** a process with at least four stages that usually shrinks at each step.
- **Fields:** Category (stage), Values.
- **Good to know:** tooltips show the share of the first stage and of the previous stage.

## Scatter, bubble and dot plot

- **Use for:** how two numbers relate. Adding Size makes a bubble chart; a category on the X-axis makes a dot plot.
- **Fields:** X Axis, Y Axis, Size, Legend, Values (one point per value).
- **Watch out:**
  - If you only see one point, add a unique field, such as an index column, to Values.
  - **Auto-fit markers** stops bubbles being cut off at the edges.

## Gantt (preview)

- **Use for:** task schedules, progress and milestones.
- **Fields:** task label (the only required one), Start, End, a progress measure, up to three category levels, extra columns, tooltips. Exact names and tested JSON: [ganttChart](../visual-reference/ganttChart.md).
- **Watch out:**
  - Use **measures** for Start and End, such as `MIN(Tasks[Start])`. Plain date columns drew a list of dates and no bars.
  - A blank **End** draws a milestone.
  - 1,000 rows at most, and the axis goes no finer than days.

## Sources (read 2026-12-13)

[Column and bar](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-column-charts) ·
[Line](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-line-chart) ·
[Area](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-basic-area-chart) ·
[Combo](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-combo-chart) ·
[Ribbon](https://learn.microsoft.com/en-us/power-bi/visuals/desktop-ribbon-charts) ·
[Waterfall](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-waterfall-charts) ·
[Pie and donut](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-pie-donut-chart) ·
[Treemap](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-treemaps) ·
[Funnel](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-funnel-charts) ·
[Scatter](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-scatter) ·
[Gantt](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-gantt) ·
[Create a Gantt](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-gantt-create)
