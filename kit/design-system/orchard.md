# A rich page without downloads

Part of [building a report](../start-here.md), step 5. For when the user said no to HTML Content, to Deneb, or to both. A "no" costs some freedom, not the look: [this page](previews/Orchard.jpg) uses only built-in visuals.

Like the other samples it shows what's possible. It isn't a template: [design for the subject](design-your-own.md), and copy the parts. Never show the picture to the user to choose from.

**Project:** [orchard/Orchard.pbip](orchard/Orchard.pbip), with its [look.json](orchard/look.json) and [background picture](orchard/backdrop-template.svg).

## What to build with what

| User said yes to | Cards and findings | Ranked list | Charts |
| --- | --- | --- | --- |
| **Both** | HTML Content | HTML Content | Deneb ([parts](signature.md#the-parts)) |
| **Only HTML Content** | HTML Content | HTML Content | Built-in, as on this page |
| **Only Deneb** | SVG pictures and native cards, as on this page | Table with SVG columns, or a Deneb bar chart | Deneb |
| **Neither** | SVG pictures and native cards | Table with SVG columns | Built-in |

For the two in the middle, every part works on its own, but no whole page was built yet. Use the same corners, colours and fonts in both kinds, or you see where one ends.

## The parts

| Part | Made with | Copy from |
| --- | --- | --- |
| Coloured band with glow, logo | Background picture | [backdrop-template.svg](orchard/backdrop-template.svg) |
| Title and subtitle from measures | Native card, see-through | [title](orchard/Orchard.Report/definition/pages/overview/visuals/title/visual.json), `Page Title`, `Page Subtitle` |
| Gradient card with a line | Image visual with an SVG measure | [kpi1](orchard/Orchard.Report/definition/pages/overview/visuals/kpi1/visual.json), `Card Revenue` |
| Card with bars, ring, or bar with a target mark | The same | `Card Profit`, `Card Margin`, `Card Target` |
| Area with last year as a dashed line | Area chart, smooth | [trend](orchard/Orchard.Report/definition/pages/overview/visuals/trend/visual.json) |
| Ring with the total inside, fixed colour for each product | Donut chart | [mix](orchard/Orchard.Report/definition/pages/overview/visuals/mix/visual.json) |
| Ranked list: bar, line, coloured label. Click to filter | Table with three SVG measures | [rank](orchard/Orchard.Report/definition/pages/overview/visuals/rank/visual.json), `Row Bar`, `Row Line`, `Row Change` |
| Columns with a stepped target line | Combo chart, line type `step` | [months](orchard/Orchard.Report/definition/pages/overview/visuals/months/visual.json) |
| Findings in words, each with a coloured edge | One native card with three measures | [story](orchard/Orchard.Report/definition/pages/overview/visuals/story/visual.json), `Finding 1` to `3` |

The measures are in [Sales.tmdl](orchard/Orchard.SemanticModel/definition/tables/Sales.tmdl), in the folder `Look`. **SVG doesn't follow the theme**, so all its colours are in one place: the measures `Colour …`. When you change `look.json`, change those too.

## Rules that made it work

- **Draw only the KPI cards and tiny charts as pictures.** Keep everything else native, so it has tooltips, sorting and clicking. Numbers in a picture can't be copied or exported.
- **Draw at the real size.** A visual of 296 x 124 gets `viewBox='0 0 296 124'`, so 12 in the drawing is 12 on the page. Image visual: `fit` is `'Fit'` and `padding` is 0 on all sides.
- **Alt text from a measure** that says the numbers (`Card Words`), because a screen reader can't read a picture.
- **Text in a picture doesn't wrap.** Put only short, known texts there. Sentences and names of any length go in a native card or table.
- **Keep the small line away from the words.** In the first try it ran through them. It has its own part of the card, at the right.
- **Findings under each other:** put `orientation` 1, `columnCount` 1 and `rowCount` 3 in the `layout` entry **without** a selector. In the `default` entry nothing happens.
- **Two lines in a small card** need about 56 px for each card at size 10, with `cardCalloutArea` > `paddingUniform` at 0. With less room the text is cut off with dots, also with `textWrap` on.
- **Fixed colours in a donut:** one `dataPoint` entry for each product, with a `scopeId` selector ([mix](orchard/Orchard.Report/definition/pages/overview/visuals/mix/visual.json)). Without them, Juice went from purple to orange when somebody chose Drinks.
- **Colour of columns in a combo chart:** set both `defaultColor` and `fill`. With only `fill`, the legend changed and the columns didn't.
- **Set what a click does.** By default the donut then says "Bread 0%", and full columns stand next to the target of one product. Use `NoFilter` for the donut and `DataFilter` for the combo chart, in [page.json](orchard/Orchard.Report/definition/pages/overview/page.json).
- **Table height:** six rows with pictures of 18 px need a visual of 240 px. If it's too low, two scroll bars appear.

## What was tested

**Tested** in Power BI Desktop 2.160 on 2026-12-14: both years, no year chosen, one category, clicking a product (the drawn cards follow it), and every sentence for each product, two products and nothing. Totals are the same as in the Midnight sample, which has the same data.

Not tested: publishing, PDF export, phone view, screen readers, other zoom levels, and more than one page. For a menu, use the [tabs or sidebar](parts-list.md#filters-menu-and-page).
