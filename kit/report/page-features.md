# Tooltip pages, drill-through, phone layout and interactions

How to add these by editing the files. Everything marked **Tested** worked in Power BI Desktop in December 2026, using the [example](../example/) model.

| I want to | Go to |
| --- | --- |
| Put a picture, sidebar or glow behind a page | [Signature pages](../design-system/signature.md#how-the-effects-are-made-all-tested) |
| Show a small page when someone points at a bar | [Tooltip page](#tooltip-page) |
| Let people open a detail page for one item | [Drill-through page](#drill-through-page) |
| Choose which visuals filter each other | [Interactions](#which-visuals-filter-each-other) |
| Arrange a page for phones | [Phone layout](#phone-layout) |
| Use one slicer on several pages | [Synced slicers](#synced-slicers) |
| Show only the top items, or recent dates | [Top N and relative dates](#top-n-and-relative-dates) |
| Let people pick the field a chart shows | [Field picker](#field-picker) |
| Add a running total to one table | [Visual calculations](#visual-calculations) |

## Tooltip page

**Tested.** A small page that appears when someone points at a visual, filtered to that item.

`page.json`:

```json
{
  "$schema": "https://developer.microsoft.com/json-schemas/fabric/item/report/definition/page/2.1.0/schema.json",
  "name": "tip",
  "displayName": "Tooltip",
  "displayOption": "FitToPage",
  "height": 240,
  "width": 320,
  "type": "Tooltip",
  "visibility": "HiddenInViewMode",
  "filterConfig": { "filters": [ {
    "name": "FilterTipProduct",
    "field": { "Column": { "Expression": { "SourceRef": { "Entity": "Product" } }, "Property": "Product" } },
    "type": "Categorical",
    "howCreated": "Drillthrough"
  } ] },
  "pageBinding": {
    "name": "TipPod",
    "type": "Tooltip",
    "parameters": [ {
      "name": "Param_FilterTipProduct",
      "boundFilter": "FilterTipProduct",
      "fieldExpr": { "Column": { "Expression": { "SourceRef": { "Entity": "Product" } }, "Property": "Product" } }
    } ]
  }
}
```

- **Automatic:** every visual that uses `Product[Product]` now shows this page. Nothing else is needed.
- **For one visual only:** set it in that visual's `visualContainerObjects`. `section` is the page's `name`.

```json
"visualTooltip": [ { "properties": {
  "show": { "expr": { "Literal": { "Value": "true" } } },
  "type": { "expr": { "Literal": { "Value": "'Canvas'" } } },
  "section": { "expr": { "Literal": { "Value": "'tip'" } } }
} } ]
```

**Don't leave out `"howCreated": "Drillthrough"`.** Without it, the tooltip showed the grand total instead of the item, with no error, until someone used a slicer. The validator warns `PBIR_DRILLTHROUGH_PAGE_BINDING_INVALID` about this line; ignore that for tooltip pages.

**Simpler, if you only set it per visual:** leave out `filterConfig` and `parameters`. The item is still passed, and there's no warning.

**Good to know**

- Keep it small: 320 x 240 is the standard size. People can't click or scroll in it, so everything must fit.
- A table needs about 100 px of height. At 72 px, the row for the item was hidden and only the total showed.
- A card or a chart works better than a table here.

## Drill-through page

**Tested**, with the button. The right-click menu listed the page too. A detail page for one item. People right-click a bar and choose **Drill through**, or use a button.

1. Make the page. It's like the tooltip page, with these differences:

```json
"type": "Drillthrough",
"visibility": "HiddenInViewMode",
"filterConfig": { "filters": [ {
  "name": "FilterDrillProduct",
  "field": { "Column": { "Expression": { "SourceRef": { "Entity": "Product" } }, "Property": "Product" } },
  "type": "Categorical",
  "howCreated": "Drillthrough"
} ] },
"pageBinding": {
  "name": "Pod",
  "type": "Drillthrough",
  "parameters": [ {
    "name": "Param_FilterDrillProduct",
    "boundFilter": "FilterDrillProduct",
    "fieldExpr": { "Column": { "Expression": { "SourceRef": { "Entity": "Product" } }, "Property": "Product" } }
  } ]
}
```

2. Add a Back button to that page. Desktop only adds one for you when you build the page by hand. Use an `actionButton` with this in `visualContainerObjects`:

```json
"visualLink": [ { "properties": {
  "show": { "expr": { "Literal": { "Value": "true" } } },
  "type": { "expr": { "Literal": { "Value": "'Back'" } } }
} } ]
```

3. If you want, add a button on the first page. It stays grey until someone picks one item:

```json
"visualLink": [ { "properties": {
  "show": { "expr": { "Literal": { "Value": "true" } } },
  "type": { "expr": { "Literal": { "Value": "'Drillthrough'" } } },
  "drillthroughSection": { "expr": { "Literal": { "Value": "'detail'" } } }
} } ]
```

For the rest of the button, copy [goCharts](../example/Example.Report/definition/pages/filters/visuals/goCharts/visual.json).

**Good to know**

- The other filters come along too. With 2025 chosen, the detail page showed Cheese for 2025 only. To pass only the item, add `"acceptsFilterContext": "None"` to `pageBinding` (Tested).
- The first visual must show the same field, and not as a sum or count.
- `pageBinding.name` must be different on every page.
- In Desktop, hold **Ctrl** and click to use a button.
- Drill-through between reports wasn't tested. It only works in the Power BI service, with both in one workspace.

## Which visuals filter each other

**Tested.** By default, clicking one visual affects all the others. Add exceptions to `page.json`, using each visual's `name`:

```json
"visualInteractions": [
  { "source": "products", "target": "trend", "type": "NoFilter" },
  { "source": "products", "target": "table", "type": "DataFilter" },
  { "source": "products", "target": "months", "type": "HighlightFilter" }
]
```

| `type` | When someone clicks the source |
| --- | --- |
| `NoFilter` | The target doesn't change |
| `DataFilter` | The target shows only the matching data |
| `HighlightFilter` | The target fades everything else |
| `Default` | The target decides |

It works one way. For both directions, add a second entry with source and target swapped. Line charts, scatter charts and maps can only filter, not highlight.

## Phone layout

**Tested** in Desktop's phone view, not on a phone. Put a `mobile.json` next to the `visual.json` of each visual you want on phones. Leave it out to hide that visual there.

```json
{
  "$schema": "https://developer.microsoft.com/json-schemas/fabric/item/report/definition/visualContainerMobileState/2.3.0/schema.json",
  "position": { "x": 8, "y": 96, "z": 2000, "height": 240, "width": 304, "tabOrder": 2000 }
}
```

- A width of 304 starting at x = 8 fitted across the phone screen. The page scrolls down.
- Order: key cards, slicer, main chart. Leave out wide tables.
- It only shows in the Power BI phone app held upright. A phone's web browser shows the normal page.

## Synced slicers

**Tested.** Put a slicer on each page, and give them the same group inside `visual`:

```json
"syncGroup": { "groupName": "Year", "fieldChanges": true, "filterChanges": true }
```

Choosing 2025 on one page changed the others. The slicers must use the same field and the same type.

## Top N and relative dates

**Tested.** These go in a visual's `filterConfig.filters`, next to `visual`.

**Top 3 products by revenue:**

```json
{
  "name": "TopProducts",
  "field": { "Column": { "Expression": { "SourceRef": { "Entity": "Product" } }, "Property": "Product" } },
  "type": "TopN",
  "filter": {
    "Version": 2,
    "From": [
      { "Name": "subquery", "Type": 2, "Expression": { "Subquery": { "Query": {
        "Version": 2,
        "From": [ { "Name": "p", "Entity": "Product", "Type": 0 }, { "Name": "s", "Entity": "Sales", "Type": 0 } ],
        "Select": [ { "Column": { "Expression": { "SourceRef": { "Source": "p" } }, "Property": "Product" }, "Name": "field" } ],
        "OrderBy": [ { "Direction": 2, "Expression": { "Measure": { "Expression": { "SourceRef": { "Source": "s" } }, "Property": "Revenue" } } } ],
        "Top": 3
      } } } },
      { "Name": "p", "Entity": "Product", "Type": 0 }
    ],
    "Where": [ { "Condition": { "In": {
      "Expressions": [ { "Column": { "Expression": { "SourceRef": { "Source": "p" } }, "Property": "Product" } } ],
      "Table": { "SourceRef": { "Source": "subquery" } }
    } } } ]
  },
  "howCreated": "User"
}
```

- `Direction`: 2 is top, 1 is bottom.
- It only works on a visual, not a whole page.
- Microsoft's authoring guidance says ordering by a measure fails and to use a column sum. Both worked in Desktop here.

**Last 2 years, counted from today:**

```json
{
  "name": "LastTwoYears",
  "field": { "Column": { "Expression": { "SourceRef": { "Entity": "Calendar" } }, "Property": "Date" } },
  "type": "RelativeDate",
  "filter": {
    "Version": 2,
    "From": [ { "Name": "c", "Entity": "Calendar", "Type": 0 } ],
    "Where": [ { "Condition": { "Between": {
      "Expression": { "Column": { "Expression": { "SourceRef": { "Source": "c" } }, "Property": "Date" } },
      "LowerBound": { "DateSpan": { "TimeUnit": 0, "Expression": { "DateAdd": { "Amount": -2, "TimeUnit": 3,
        "Expression": { "DateAdd": { "Amount": 1, "TimeUnit": 0, "Expression": { "Now": {} } } } } } } },
      "UpperBound": { "DateSpan": { "TimeUnit": 0, "Expression": { "Now": {} } } }
    } } } ]
  },
  "howCreated": "User"
}
```

- `TimeUnit`: 0 day, 1 week, 2 month, 3 year. Change `Amount` and the outer `TimeUnit` for another range.
- The range moves every day. If the data stops, the chart slowly empties.

## Field picker

**Tested.** Let people switch a chart between fields, such as product and category. It needs the `Show by` table from [modeling-and-dax.md](../data-and-model/modeling-and-dax.md#other-objects).

1. Add a `slicer` on `Show by[Show by]`, with `selection` > `singleSelect` true.
2. In the chart, list every field the picker offers, in the same order, and add `fieldParameters` beside `projections`:

```json
"Category": {
  "projections": [
    { "field": { "Column": { "Expression": { "SourceRef": { "Entity": "Product" } }, "Property": "Product" } }, "queryRef": "Product.Product", "nativeQueryRef": "Product", "active": true },
    { "field": { "Column": { "Expression": { "SourceRef": { "Entity": "Product" } }, "Property": "Category" } }, "queryRef": "Product.Category", "nativeQueryRef": "Category" }
  ],
  "fieldParameters": [
    { "parameterExpr": { "Column": { "Expression": { "SourceRef": { "Entity": "Show by" } }, "Property": "Show by" } }, "index": 0, "length": 2 }
  ]
}
```

`index` is where the fields start in the list, and `length` is how many there are.

## Visual calculations

**Tested.** A formula that lives in one visual and uses the numbers it shows. Add it to the same list as the other values:

```json
{
  "field": { "NativeVisualCalculation": { "Language": "dax", "Expression": "RUNNINGSUM([Revenue])", "Name": "Running total" } },
  "queryRef": "select",
  "nativeQueryRef": "Running total"
}
```

- For a second one, use `"queryRef": "select1"`. `[Revenue] - PREVIOUS([Revenue])` worked too.
- They don't copy the number format. `$94,694` became `94,693.50`.
- They follow the order the visual is sorted in.
- All functions: [visual-calculation-functions.md](../dax/visual-calculation-functions.md).

## Sources

Read 2026-12-13. Names were also checked against Microsoft's JSON schemas.

- [Report tooltips](https://learn.microsoft.com/en-us/power-bi/create-reports/desktop-tooltips) and [tooltip page guidance](https://learn.microsoft.com/en-us/power-bi/guidance/report-page-tooltips)
- [Drill-through](https://learn.microsoft.com/en-us/power-bi/create-reports/desktop-drillthrough) and [drill-through guidance](https://learn.microsoft.com/en-us/power-bi/guidance/report-drillthrough)
- [Visual interactions](https://learn.microsoft.com/en-us/power-bi/create-reports/service-reports-visual-interactions)
- [Mobile-optimized reports](https://learn.microsoft.com/en-us/power-bi/create-reports/power-bi-create-mobile-optimized-report-about)
- Microsoft's `powerbi-authoring` guidance, version 0.3.25
