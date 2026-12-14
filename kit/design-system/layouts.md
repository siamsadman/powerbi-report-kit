# Ready-made pages

Part of [building a report](../start-here.md), step 5.

Four plain pages to copy into a new report. **For a designed dashboard, start from [design-your-own.md](design-your-own.md) instead.** Use these when the user wants something simple, or can't use downloaded visuals.

Open [layouts/Layouts.pbip](layouts/Layouts.pbip) to see them working.

**Tested** in Power BI Desktop 2.160 on 2026-12-13, in all four [styles](design-system.md#pick-a-style): data, colours, linked slicers, drill-through and the Back button. Not tested: publishing, exporting, phone view and a screen reader.

They use only built-in visuals, so nothing is downloaded.

| Page | Answers | Use it for |
| --- | --- | --- |
| [summary](layouts/Layouts.Report/definition/pages/summary/page.json) ([picture](previews/layout-summary.jpg)) | How are we doing? | The first page of almost any report |
| [analysis](layouts/Layouts.Report/definition/pages/analysis/page.json) ([picture](previews/layout-analysis.jpg)) | Why? Where? | People who want to filter and compare |
| [targets](layouts/Layouts.Report/definition/pages/targets/page.json) ([picture](previews/layout-targets.jpg)) | Are we on target? | Budgets, goals, service levels |
| [detail](layouts/Layouts.Report/definition/pages/detail/page.json) ([picture](previews/layout-detail.jpg)) | What about this one? | One product, customer or shop, opened by drill-through |

Most reports need two to four pages: `summary`, then one or both of `analysis` and `targets`, then `detail`.

## Start a new report from them

1. Copy the folders `Layouts.Report` and `Layouts.SemanticModel` and the file `Layouts.pbip`. Don't change the originals.
2. Rename all three. Update the two places that hold the old name: `path` in the `.pbip`, and `path` in `definition.pbir`.
3. In both `.platform` files, change `displayName` and give `logicalId` a new GUID.
4. Replace the sample tables with the real ones ([data](../data-and-model/data-and-refresh.md), [star schema](../data-and-model/star-schema.md)).
5. Swap the fields on each visual, as below.
6. Choose the look: `make-theme.ps1 -Style ... -Report "<Name>.Report"` ([how](design-system.md#put-it-on-a-report)).
7. Delete pages and visuals you don't need. Don't keep a chart only because it was there.

**To add one page to a report that already exists:** copy its folder from `definition/pages/` and add its name to `pageOrder` in `pages.json`. The theme must come from this design system.

**Change the titles too:** the subtitles here don't name the period, and Product detail has no subtitle. Your report needs [both](review.md#the-three-lines-every-page-needs). Product detail opened without a year also compares two years with one, so `vs last year` shows +115%. Open it by drillthrough from a page with a year chosen, or add a year filter.

## Swap the fields

A field's name is kept in several places. This changes all of them at once (Tested in PowerShell 7 and 5.1):

```powershell
& "kit/tools/swap-fields.ps1" "Outputs/Sales/Sales.Report" "Sales.Profit=Sales.Orders,Product.Product=Store.Store"
```

Give one page's or one visual's folder to change only that. To see what's left, check the fields against the model:

```powershell
& "kit/tools/check-model.ps1" "Outputs/Sales/Sales.SemanticModel" -Report "Outputs/Sales/Sales.Report"
```

Do these by hand: titles, `altText`, `displayName`, the chosen value in a slicer, `expansionStates` and hierarchies, page names, and a column that becomes a measure.

**Every place a field can be**, if you change it by hand:

| Where | What |
| --- | --- |
| `query` > `projections` | `Entity`, `Property`, `queryRef`, `nativeQueryRef`, and `displayName` if there is one |
| `query` > `sortDefinition` | The sort field |
| `objects` > `selector` > `metadata` | The same text as `queryRef`. A wrong one gives no error; the formatting just disappears |
| `objects` > colours and card comparisons | Measures such as `Revenue Growth` and `Revenue Colour` |
| Slicer > `general` > `filter` | The chosen value. The sample picks 2025 |
| `visualContainerObjects` | Title and `altText` |
| `detail/page.json` | The drill-through field, in `filterConfig` and in `pageBinding` |
| `analysis` > `matrix` | The hierarchy, also in `expansionStates` |

Then run `validate`, and search the titles and alt text for words from the sample, such as "product" or "profit".

## Where things sit

1280 x 720, 24 at the edges, 16 between visuals. As x, y, width, height:

| Part | summary and targets | analysis | detail |
| --- | --- | --- | --- |
| Page buttons | 24, 16, 480, 32 | same | Back button: 24, 24, 96, 32 |
| Title | 24, 52, 760, 60 | same | 24, 60, 760, 52 |
| Slicers | 856 and 1064, 24, 192, 80 | Left: x 24, width 192, y 120, 216, 312 | none; the filter comes along |
| Cards | 24, 120, 1232, 120 | none | 24, 120, 1232, 120 |
| Main chart | 24, 264, 808, 216 | 240, 120, 1016, 248 | 24, 264, 808, 216 |
| Second chart | 848, 264, 408, 216 | 240, 384, 408, 312 | 848, 264, 408, 216 |
| Table or matrix | 24, 496, 1232, 200 | 664, 384, 592, 312 | 24, 496, 1232, 200 |

Dropdown slicers need a height of at least 76, or `validate` warns that the header may be cut off.

## Measures they need

All in [Sales.tmdl](layouts/Layouts.SemanticModel/definition/tables/Sales.tmdl).

| Measure | Used for |
| --- | --- |
| `Revenue LY`, `Revenue Growth`, `Profit Growth`, `Margin Change`, `Units Growth` | "vs last year" on the cards. Need a [date table](../data-and-model/star-schema.md). They compare the same days, so an unfinished year is fair ([why](../data-and-model/common-measures.md#compared-with-last-year)) |
| `Last Data Date` | Used by those. Points at the date column of the sales table |
| `Revenue Target`, `Target Reached`, `Target Gap`, `Products on Target` | The targets page. The sample target is last year plus 10%; use the real one |
| `Target Status` | A word and a sign, so colour is never the only clue |
| `Revenue Colour`, `Target Colour` and others | Return `"good"` or `"bad"`, which the theme turns into its own green and red |
| `Data Until` | The small line that says how fresh the data is |
| `Product Title` | The heading of the detail page |

If less is better (costs, complaints, waiting time), turn the colour measure around: `IF([Cost Growth] <= 0, "good", "bad")`.

## Good to know

- **The comparison needs one year chosen.** With both years, "last year" covers only part of the total, and growth showed +115%. That's why Year starts at 2025 and allows one choice.
- **Year and Category are linked** across pages by `syncGroup`. `detail` gets them through drill-through. Opened directly, it shows all products and all years.
- **Keep the page buttons short.** `detail` is hidden, so it has no button.
- **The sample data is made up.** It's only there so that the pages show something.
- How the parts work: [card with a comparison](../report/writing-visuals.md#card-with-a-comparison-tested), [drill-through](../report/page-features.md), [colour from a measure](../themes/theme-files.md).
