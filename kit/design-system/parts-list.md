# Parts that can be built, and with what

For the [pool of charts and KPIs](design-your-own.md#1-make-a-pool-from-the-data). Every part in a wireframe or design must be on this list, or marked **New** and tried in Power BI first.

**Proof** says how sure we are:

| | Means |
| --- | --- |
| **Ready** | A working one is in this kit. Copy it and change the fields |
| **Known** | The visual is in the [example](../example/Example.pbip) or the notes, but not in this exact form. Little risk |
| **New** | Never built here. Build it alone in Power BI, with data, before it goes into a design |

## Numbers and text

| Part | Built-in | HTML Content | Deneb |
| --- | --- | --- | --- |
| KPI with change on last year | **Ready** ([cards](layouts.md)) | **Ready** ([KPI cards](signature.md#the-parts)) | **Ready** ([big number](../visuals/deneb-examples.md#big-number-with-a-trend)) |
| KPI with a tiny line or bars | **Ready** ([drawn card](orchard.md#the-parts)) | **Ready** (`Look KPIs`) | **Ready** |
| Share of 100% | **Ready** ([drawn ring](orchard.md#the-parts)) | **Ready** (ring) | Known |
| Huge number, story column | Known (text box and card) | **Ready** ([Paper's column](paper/Paper.Report/definition/pages/review/visuals/rail/visual.json)) | |
| Heading that says what happened | **Ready** ([card](orchard/Orchard.Report/definition/pages/overview/visuals/title/visual.json)) | **Ready** (`Look Headline`) | |
| Findings in words, what to do next | **Ready** ([card with three measures](orchard/Orchard.Report/definition/pages/overview/visuals/story/visual.json)) | **Ready** (`Look Story`) | |
| State label with a word and colour | **Ready** ([table with SVG](orchard/Orchard.Report/definition/pages/overview/visuals/rank/visual.json)) | **Ready** ([Paper's table](paper/Paper.Report/definition/pages/review/visuals/table/visual.json)) | |

## Charts

| Part | Built-in | HTML Content | Deneb |
| --- | --- | --- | --- |
| Ranked bars | **Ready** | **Ready** (`Look Rank`, [rows with bars](../visuals/html-content.md#rows-with-bars-tested)) | **Ready** ([bar](../visuals/deneb-examples.md#bar-with-labels)) |
| Trend, with last year | **Ready** (line, area) | Tiny lines only | **Ready** ([area](../visuals/deneb-examples.md#area-with-the-last-value), [glowing area](signature.md#the-parts)) |
| Columns against a target | **Ready** (combo) | | **Ready** ([months](signature.md#the-parts), [bullet](../visuals/deneb-examples.md#bullet-value-and-target)) |
| Bridge (what added, what took away) | Known (waterfall) | | **Ready** ([Paper's bridge](paper/Paper.Report/definition/pages/review/visuals/bridge/visual.json)) |
| Above or below average or target | Known | | **Ready** ([average of all as a line](../visuals/deneb-examples.md#bars-against-the-average), [one](../visuals/deneb-examples.md#above-or-below-a-target), [months](paper/Paper.Report/definition/pages/review/visuals/months/visual.json)) |
| Before and after | Known | New | **Ready** ([dumbbell](../visuals/deneb-examples.md#dumbbell-before-and-after)). Slope lines: New |
| Donut | **Ready** ([total inside](orchard/Orchard.Report/definition/pages/overview/visuals/mix/visual.json)) | New | **Ready** ([donut](../visuals/deneb-examples.md#donut-with-the-total), [with names](signature.md#the-parts)) |
| One long split bar | Known (100% bar) | New | New |
| Treemap | Known | | |
| Heat map | Known (coloured matrix) | New | **Ready** ([heat map](../visuals/deneb-examples.md#heat-map)) |
| Bubbles, scatter | Known | | **Ready** ([bubbles](signature.md#the-parts), [average lines](../visuals/deneb-examples.md#scatter-with-average-lines)) |
| Small copies of one chart | Known | | **Ready** ([small multiples](../visuals/deneb-examples.md#small-multiples)) |
| Forecast, striped | Known (line chart's forecast) | | **Ready** ([striped bars](../visuals/deneb-examples.md#striped-bars)). Range around a line: New |
| Funnel | Known | New | New |
| Day curve with a limit | | | **Ready** ([day curve](../visuals/deneb-examples.md#day-curve-with-a-limit)) |
| Three values in order for each row | | | **Ready** ([dots](../visuals/deneb-examples.md#dots-from-young-to-old)) |
| Calendar, months down and days across | Known (coloured matrix) | New | Known. Worked once with test data, as a [heat map](../visuals/deneb-examples.md#heat-map) with a colour scale that breaks at the limit |
| Cohorts, timeline with events, 100 little people | Cohorts: Known (coloured matrix) | New | New |

## Lists, tables, places

| Part | Built-in | HTML Content | Deneb |
| --- | --- | --- | --- |
| Tile for each item, click to filter | Known (card with many values) | **Ready** (`Look Tile`). Only the first 8: [how](design-your-own.md#what-went-wrong-in-the-full-test) | |
| Table with tiny lines and labels | **Ready** ([ranked table](orchard/Orchard.Report/definition/pages/overview/visuals/rank/visual.json)) | **Ready** (Paper's table). Not for hundreds of rows | |
| Long table, or with opening groups | **Ready** (table, matrix) | Don't | Don't |
| Map | Known ([maps](../visuals/maps.md)). Some need to be allowed by the organisation | | New |
| Map in tiles | | New | New |

## Filters, menu and page

| Part | Made with | Proof |
| --- | --- | --- |
| Drop-down, buttons, date range, search | Built-in slicers only | **Ready** (drop-down), Known (others). They keep their own look, so draw them plainly |
| Menu: sidebar or tabs | Page navigator | **Ready** ([sidebar](signature/Signature.Report/definition/pages/overview/visuals/nav/visual.json), [tabs](layouts.md)) |
| Colour blocks, lines, icons, logo, glow, sky | Background picture, the same or another for each page | **Ready** |
| Open a page for one item, Back button | Drill-through | **Ready** ([how](../report/page-features.md#drill-through-page)) |
| Extra information when pointing | Tooltip page | **Ready** ([how](../report/page-features.md#tooltip-page)) |
| Clicking one part filters the others | All three | **Ready** |

## Never draw these

- Buttons or filters made in HTML. Secure removes everything that runs on a click. Clicking a row to filter does work.
- Text boxes to type in, menus that fold out, pop-ups, pages that scroll, or parts that move by themselves.
- Pictures from a website in HTML Content. Pictures inside the file work.
- One chart drawn on top of another visual. Put both in one Deneb chart.
- Text that flows around a chart, or cards whose size depends on their content. Every visual has a fixed box.

**When a New part works**, add it to this list in the report's copy of the kit, with a link.
