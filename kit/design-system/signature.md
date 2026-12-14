# Signature pages: parts and effects to copy

Part of [building a report](../start-here.md), step 5. **Design first with [design-your-own.md](design-your-own.md).** This file shows how the effects are made, and gives working parts. It's one possible design, not the kit's style.

Offer this kind of look as one of the first designs ([how](design-your-own.md#5-make-3-or-4-different-designs)). The menu can also be a bar on top. Draw it with the user's own data and with colours that fit. Don't show the sample pictures. It comes in three colour sets. Open [signature/Signature.pbip](signature/Signature.pbip) to see it working.

| Look | | Good for |
| --- | --- | --- |
| **Midnight** | [Overview](previews/Midnight.jpg), [products](previews/Midnight-products.jpg) | Deep navy with orange and cyan |
| **Aurora** | [Overview](previews/Aurora.jpg), [products](previews/Aurora-products.jpg) | Purple with pink and blue |
| **Harbour** | [Overview](previews/Harbour.jpg), [products](previews/Harbour-products.jpg) | Light, with a navy sidebar. Good for printing |

**Tested** in Power BI Desktop 2.160 on 2026-12-13: all three looks on both pages, filtering by clicking in the ranked list, a year with no earlier year, and export to PDF (Midnight). Not tested: publishing, phone view, screen readers, and computers without the Bahnschrift font (they get Segoe UI).

Needs Deneb and HTML Content Secure. Both are free and certified, and Desktop downloads them.

## Show a concept first

How to make one: [3 or 4 different designs](design-your-own.md#5-make-3-or-4-different-designs). For yourself: [concept-example.html](signature/concept-example.html) shows this look over three pages of an online shop, with a button for each colour set. Its state map in tiles, curve of sellers and state cards haven't been built in Power BI yet.

## What makes this look work

Other designs can break these rules on purpose. [Paper](previews/Paper.jpg) has no cards, glow or gradients.

| | Do this | Not this |
| --- | --- | --- |
| **Start** | One standout card with a gradient for the most important number | Four equal white cards |
| **Colour** | A strong page colour and 2 or 3 bright chart colours that work together | White, grey and one blue |
| **Depth** | A soft glow behind the page, rounded cards a little lighter than it | Flat boxes with thin grey lines |
| **Variety** | A different shape for each job: area, donut, ring, ranked bars, bubbles, heat map | The same bar chart four times |
| **Numbers** | Large, in Bahnschrift, with a coloured pill for the change | Small numbers in the same font as the text |
| **Cards** | Each has its own small picture: line, bars or ring | Text only |
| **Words** | "Sales are up 15.1% on last year", and a box with 2 or 3 findings | "Sales overview" |
| **Fullness** | Fills the page evenly, 7 to 9 groups on an overview | Half-empty boxes |

**But the numbers stay honest.** These rules hold for every design:

- Bars and filled areas start at zero, also in tiny charts.
- Green and red only mean good and bad, with an arrow or a word.
- The same thing keeps its colour when filters change. Don't sort the colours by value (it made Juice change colour when clicked).
- A donut has 6 parts at most, with the percentages written beside it.
- A ring shows a share of 100%. Don't use one for a number that isn't a percentage.
- No 3D, and no decoration that looks like data.
- If there's nothing to compare with, say "no last year". Don't show an empty arrow.

## The parts

| Part | Made with | Where to copy it from |
| --- | --- | --- |
| Sidebar, logo, icons, glow | A page background picture (SVG) | [backdrop-template.svg](backdrop-template.svg) |
| Page buttons | Built-in page navigator, see-through, on top of the icons | [nav](signature/Signature.Report/definition/pages/overview/visuals/nav/visual.json) |
| Heading that says what happened | HTML, measure `Look Headline` | [headline](signature/Signature.Report/definition/pages/overview/visuals/headline/visual.json) |
| Four cards: gradient with line, bars, two rings | HTML, `Look KPIs` | [kpis](signature/Signature.Report/definition/pages/overview/visuals/kpis/visual.json) |
| Glowing area chart with last year | Deneb | [trend](signature/Signature.Report/definition/pages/overview/visuals/trend/visual.json) |
| Donut with names and percentages | Deneb | [mix](signature/Signature.Report/definition/pages/overview/visuals/mix/visual.json) |
| Ranked list with gradient bars, click to filter | HTML, `Look Rank` | [rank](signature/Signature.Report/definition/pages/overview/visuals/rank/visual.json) |
| Columns with a target mark | Deneb | [months](signature/Signature.Report/definition/pages/overview/visuals/months/visual.json) |
| Findings in words | HTML, `Look Story` | [story](signature/Signature.Report/definition/pages/overview/visuals/story/visual.json) |
| Box in the sidebar | HTML, `Look Side` | [side](signature/Signature.Report/definition/pages/overview/visuals/side/visual.json) |
| Tile for each item | HTML, `Look Tile` | [tiles](signature/Signature.Report/definition/pages/products/visuals/tiles/visual.json) |
| Bubbles | Deneb | [map](signature/Signature.Report/definition/pages/products/visuals/map/visual.json) |
| Heat map with rounded cells | Deneb | [heat](signature/Signature.Report/definition/pages/products/visuals/heat/visual.json) |

The `Look` measures are in [Sales.tmdl](signature/Signature.SemanticModel/definition/tables/Sales.tmdl), in the folder `Look`. `Look Css` holds the styles for all of them, so change the design there once.

**These are parts, not a fixed page.** Arrange them to suit the story. Change which card stands out, make the best chart bigger, and design new parts the same way. Two reports shouldn't look like copies of each other.

### For any subject

The sample sells food, but the parts fit other subjects too:

| The question | Part | Sales | Staff | Money | Service |
| --- | --- | --- | --- | --- | --- |
| What's the one number? | Gradient card | Revenue | Headcount | Cash left | Open tickets |
| How far are we? | Ring | Target reached | Posts filled | Budget used | Solved in time |
| Is it getting better? | Glowing area, with last year | Sales | People leaving | Profit | Waiting time |
| Who's first and last? | Ranked list | Products | Departments | Cost types | Teams |
| What's it made of? | Donut, 6 parts at most | Categories | Contract types | Where money goes | Ticket types |
| Do two things go together? | Bubbles | Size and growth | Pay and years | Cost and return | Volume and delay |
| When does it happen? | Heat map | Month by product | Absence by weekday | Spending by month | Calls by hour |
| What should I know? | Findings box | All subjects | | | |

When less is better, such as costs or waiting time, turn round the green and red in the `Look` measures.

Other charts: the [Deneb examples](../visuals/deneb-examples.md) take their colours from the theme, so they fit here too.

## Start a report from it

1. Copy the project and rename it, as for the [ready-made pages](layouts.md#start-a-new-report-from-them).
2. Put in the real tables, then the measures the `Look` measures use: revenue, last year, growth, target and so on ([common measures](../data-and-model/common-measures.md)).
3. Change the names inside the `Look` measures, and their words. [swap-fields.ps1](layouts.md#swap-the-fields) changes visuals, not measures.
4. In each Deneb spec, change the field names. They're inside the text of `jsonSpec`, where no script finds them.
5. Put a copy of [backdrop-template.svg](backdrop-template.svg) in `Outputs/_work/<report name>/look/`. Change the name, the logo, and one icon for each page. Page buttons are 40 high and 8 apart, so make `nav` 48 taller for each extra page.
6. Choose the look. This sets the theme, the background picture and the chart colours:

```powershell
& "kit/design-system/make-theme.ps1" -Style Aurora -Report "Outputs/Sales/Sales.Report"
```

It uses your own `backdrop-template.svg` if there is one in that folder. With the company's colours: add `-Brand "#00897b,#f4511e" -Name Acme`. Then the sidebar and glow follow the brand (the files were checked, but not looked at in Desktop).

7. Run the [checks](../start-here.md#6-check). Look at every page, also with one item clicked and with the oldest year chosen.

**Sizes:** pages are 1280 x 720. The sidebar is 184 wide. Content runs from x = 200 to 1256, with gaps of 16.

## How the effects are made (all Tested)

**Background picture.** In `page.json`. The file goes in `StaticResources/RegisteredResources`, and in `report.json` under `resourcePackages` with `"type": "Image"`. SVG works, with gradients, and stays sharp:

```json
"objects": { "background": [ { "properties": {
  "image": { "image": {
    "name": { "expr": { "Literal": { "Value": "'backdrop.svg'" } } },
    "url": { "expr": { "ResourcePackageItem": { "PackageName": "RegisteredResources", "PackageType": 1, "ItemName": "backdrop.svg" } } },
    "scaling": { "expr": { "Literal": { "Value": "'Fill'" } } }
  } },
  "transparency": { "expr": { "Literal": { "Value": "0D" } } }
} } ] }
```

**Gradient that follows the theme, in Deneb.** Put the whole gradient in an expression. The two digits after the colour set how see-through it is (`00` to `ff`):

```json
"fill": { "expr": "{gradient:'linear',x1:0,y1:1,x2:0,y2:0,stops:[{offset:0,color:toString(pbiColor(0))+'08'},{offset:1,color:toString(pbiColor(0))+'a6'}]}" }
```

**Glowing line, in Deneb.** Draw the line twice: first 9 wide with `opacity` 0.18, then 3 wide.

**Gradient and soft colours, in HTML Content.** `color-mix()` makes shades of the theme's colours:

```css
background: linear-gradient(115deg, color-mix(in srgb, var(--pbi-theme-color-1) 62%, #5a0a2a), color-mix(in srgb, var(--pbi-theme-color-3) 62%, #1b1060));
```

**Ring.** Two SVG circles with a radius of 31. The second has `stroke-dasharray='<194.8 x share> 194.8'`, and `filter: drop-shadow(0 0 5px ...)` for the glow.

**No edge around HTML Content.** Set `padding` to `0D` on all four sides in `visualContainerObjects`. Without it, cards are smaller than planned and get scrollbars. Also use `html,body{overflow:hidden;margin:0}`.

**See-through page buttons over icons.** In `nav`, `fill` is white with `transparency` 82 when selected and 100 otherwise, with a left margin of 40 for the icon.

## When the user can't use downloaded visuals

See [a rich page without downloads](orchard.md): the same kind of page with built-in visuals only, and what to use when only one of the two is allowed.
