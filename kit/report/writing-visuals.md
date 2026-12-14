# Writing report JSON by hand

Every pattern marked **Tested** is used in [example/](../example/Example.pbip), which was opened in Power BI Desktop 2.160 on 2026-12-13 and drew correctly. Copy from there first. Exact field and setting names for each visual are in [visual-reference/](../visual-reference/index.md).

## Skeleton of a `visual.json` (Tested)

```json
{
  "$schema": "https://developer.microsoft.com/json-schemas/fabric/item/report/definition/visualContainer/2.13.0/schema.json",
  "name": "barChart1",
  "position": { "x": 24, "y": 64, "z": 1000, "width": 296, "height": 312, "tabOrder": 1000 },
  "visual": {
    "visualType": "barChart",
    "query": {
      "queryState": {
        "Category": { "projections": [ { "field": { }, "queryRef": "Product.Product", "nativeQueryRef": "Product", "active": true } ] },
        "Y": { "projections": [ { "field": { }, "queryRef": "Sales.Revenue", "nativeQueryRef": "Revenue" } ] }
      },
      "sortDefinition": { "sort": [ { "field": { }, "direction": "Descending" } ] }
    },
    "objects": { },
    "visualContainerObjects": { },
    "drillFilterOtherVisuals": true
  },
  "filterConfig": { "filters": [ ] }
}
```

- `queryState` keys are the field names from the visual's reference file.
- `sortDefinition` goes inside `query`. `filterConfig` goes **outside** `visual`.
- `objects` is formatting for the visual itself. `visualContainerObjects` is the title, background, border and button action.
- In an existing report, keep the `$schema` version already used there.
- A new page also needs adding to `pageOrder` in `pages.json`.

## Fields

**Column** (Tested)

```json
{ "Column": { "Expression": { "SourceRef": { "Entity": "Product" } }, "Property": "Category" } }
```

**Measure** (Tested)

```json
{ "Measure": { "Expression": { "SourceRef": { "Entity": "Sales" } }, "Property": "Revenue" } }
```

**Hierarchy level** (Tested)

```json
{ "HierarchyLevel": { "Expression": { "Hierarchy": { "Expression": { "SourceRef": { "Entity": "Product" } }, "Hierarchy": "Product Hierarchy" } }, "Level": "Category" } }
```

**Column with a summary, such as a sum** (not in the example)

```json
{ "Aggregation": { "Expression": { "Column": { "Expression": { "SourceRef": { "Entity": "Sales" } }, "Property": "Amount" } }, "Function": 0 } }
```

`Function`: 0 sum, 1 average, 2 count, 3 min, 4 max, 5 count non-null, 6 median, 7 standard deviation, 8 variance. Here `queryRef` is `Sum(Sales.Amount)` and `nativeQueryRef` is `Sum of Amount`.

**Visual calculation** (Tested, not in the example)

```json
{ "NativeVisualCalculation": { "Language": "dax", "Expression": "[Revenue] - PREVIOUS([Revenue])", "Name": "Change" } }
```

The full entry is in [page-features.md](page-features.md#visual-calculations), and the functions are in [dax/visual-calculation-functions.md](../dax/visual-calculation-functions.md).

Using the wrong kind (`Column` for a measure, or the reverse) breaks the query.

## Values and colours

| Value | How to write it |
| --- | --- |
| True/false | `{ "expr": { "Literal": { "Value": "true" } } }` |
| Decimal | `"Value": "12D"` |
| Whole number | `"Value": "3L"` |
| Text | `"Value": "'My title'"` (double any `'` inside) |
| Date | `"Value": "datetime'2025-01-01T00:00:00'"` |
| Colour | `{ "solid": { "color": { "expr": { "Literal": { "Value": "'#0F6CBD'" } } } } }` |

**Theme colour** (Tested): `{ "solid": { "color": { "expr": { "ThemeDataColor": { "ColorId": 2, "Percent": 0 } } } } }`. 2 is the first data colour, 3 the second. 0 is white and 1 is black.

**Theme files are different:** they use plain values (`true`, `12`, `"#0F6CBD"`).

Every formatting entry is a list, even with one item:

```json
"title": [ { "properties": {
  "show": { "expr": { "Literal": { "Value": "true" } } },
  "text": { "expr": { "Literal": { "Value": "'Revenue by product'" } } }
} } ]
```

## Selectors: what a setting applies to

| Selector | Applies to |
| --- | --- |
| none | The whole visual |
| `{ "id": "default" }` | The normal state of cards, buttons and shapes. The reference files say where it's needed |
| `{ "metadata": "Sales.Profit" }` | One field. Must equal its `queryRef` |
| `{ "data": [ { "dataViewWildcard": { "matchingOption": 1 } } ], "metadata": "Sales.Profit" }` | Each value of one field, for conditional formatting |

**Buttons and shapes:** put `show` in an entry with **no** selector and the styling in a second entry with `{ "id": "default" }`. In testing, hiding a shape's outline through `default` alone didn't work.

## Conditional formatting (Tested, on a table)

Goes in `objects.values`, with the last selector above.

**Gradient** (value of `backColor`):

```json
{ "solid": { "color": { "expr": { "FillRule": {
  "Input": { "SelectRef": { "ExpressionName": "Sales.Profit" } },
  "FillRule": { "linearGradient2": {
    "min": { "color": { "Literal": { "Value": "'#DEEFFF'" } } },
    "max": { "color": { "Literal": { "Value": "'#118DFF'" } } },
    "nullColoringStrategy": { "strategy": { "Literal": { "Value": "'noColor'" } } }
  } }
} } } } }
```

**Rules** (value of `fontColor`): use `"Conditional": { "Cases": [ { "Condition": { }, "Value": { } } ] }` in place of `FillRule`. Full version: [table1](../example/Example.Report/definition/pages/numbers/visuals/table1/visual.json).

`ComparisonKind`: 0 equals, 1 greater, 2 greater or equal, 3 less, 4 less or equal.

For plain row colours use `backColorPrimary` and `backColorSecondary` instead, and set the container's `stylePreset` `name` to `'None'`, or the preset can override them.

## Filters (Tested)

The same shape works in `report.json`, `page.json` and `visual.json`:

```json
"filterConfig": { "filters": [ {
  "name": "FilterYear2025",
  "field": { "Column": { "Expression": { "SourceRef": { "Entity": "Calendar" } }, "Property": "Year" } },
  "type": "Categorical",
  "filter": {
    "Version": 2,
    "From": [ { "Name": "c", "Entity": "Calendar", "Type": 0 } ],
    "Where": [ { "Condition": { "In": {
      "Expressions": [ { "Column": { "Expression": { "SourceRef": { "Source": "c" } }, "Property": "Year" } } ],
      "Values": [ [ { "Literal": { "Value": "2025L" } } ] ]
    } } } ]
  },
  "howCreated": "User"
} ] }
```

- **Most common mistake:** inside `Where`, use `"Source": "c"` (the short name from `From`), never `"Entity"`.
- To exclude values, wrap the condition: `{ "Not": { "Expression": { "In": { } } } }`.
- Other types: `Advanced` (contains, ranges, and/or), `TopN` (visuals only), `RelativeDate`, `RelativeTime`. Tested JSON for top N and relative dates is in [page-features.md](page-features.md#top-n-and-relative-dates).

**Advanced and RelativeTime (Tested).** Use the same shape, change `type`, and replace what's inside `"Condition"`. The short name in `Source` must match `From`.

Text contains "ea", `"type": "Advanced"`. `StartsWith` works the same way. For "doesn't contain", wrap it in `Not` as above:

```json
{"Contains": {"Left": {"Column": {"Expression": {"SourceRef": {"Source": "p"}}, "Property": "Product"}}, "Right": {"Literal": {"Value": "'ea'"}}}}
```

From 1 January up to, but not including, 8 January 2025, `"type": "Advanced"`:

```json
{
  "And": {
    "Left": {
      "Comparison": {
        "ComparisonKind": 2,
        "Left": {
          "Column": {
            "Expression": {
              "SourceRef": {
                "Source": "c"
              }
            },
            "Property": "Date"
          }
        },
        "Right": {
          "Literal": {
            "Value": "datetime'2025-01-01T00:00:00'"
          }
        }
      }
    },
    "Right": {
      "Comparison": {
        "ComparisonKind": 3,
        "Left": {
          "Column": {
            "Expression": {
              "SourceRef": {
                "Source": "c"
              }
            },
            "Property": "Date"
          }
        },
        "Right": {
          "Literal": {
            "Value": "datetime'2025-01-08T00:00:00'"
          }
        }
      }
    }
  }
}
```

Measure above 100,000, `"type": "Advanced"`. Only on a visual, and `field` is the measure too:

```json
{"Comparison": {"ComparisonKind": 1, "Left": {"Measure": {"Expression": {"SourceRef": {"Source": "s"}}, "Property": "Revenue"}}, "Right": {"Literal": {"Value": "100000D"}}}}
```

Last 6 hours, `"type": "RelativeTime"`:

```json
{
  "Between": {
    "Expression": {
      "Column": {
        "Expression": {
          "SourceRef": {
            "Source": "e"
          }
        },
        "Property": "When"
      }
    },
    "LowerBound": {
      "DateAdd": {
        "Expression": {
          "Now": {}
        },
        "Amount": -6,
        "TimeUnit": 7
      }
    },
    "UpperBound": {
      "Now": {}
    }
  }
}
```

- `TimeUnit` 7 is hours, tested. 6 should be minutes, but wasn't tested.
- **Relative time counts in UTC.** With times stored in local time, the filter found nothing. Store UTC, such as `DateTimeZone.RemoveZone(DateTimeZone.UtcNow())`.
- In a table, don't set `"active": true` on only some fields. The others disappear.

## Slicers (Tested)

| Slicer | `visualType` | Style setting |
| --- | --- | --- |
| Dropdown, list, range | `slicer` | `objects.data` > `mode`: `'Dropdown'`, `'Basic'` (list), `'Between'`, `'Before'`, `'After'`, `'Single'`, `'RelativeDatePicker'`, `'Relative'`, `'RelativeTime'` |
| List | `listSlicer` | none |
| Button | `advancedSlicerVisual` | none; one field only |
| Input | `textSlicer` | none; one field only |

- Only `Dropdown`, `Between`, and the last three types were tested.
- **Starting selection:** put a filter like the one above in `objects.general` > `properties.filter.filter`. See [dropdown1](../example/Example.Report/definition/pages/filters/visuals/dropdown1/visual.json).
- **Sync across pages** (Tested, not in the example): `"syncGroup": { "groupName": "Year", "fieldChanges": true, "filterChanges": true }` inside `visual`, the same on each page.
- Desktop doesn't grow a slicer that's too short; it cuts items off. Allow at least 80 px for a dropdown and 104 px for a date range.

## Buttons and bookmarks (Tested)

A button's action goes in `visualContainerObjects.visualLink`, with `show` true and:

| Action | `type` | Also set |
| --- | --- | --- |
| Go to a page | `'PageNavigation'` | `navigationSection`: the page's `name` |
| Apply a bookmark | `'Bookmark'` | `bookmark`: the bookmark's `name` |
| Open a link | `'WebUrl'` | `webUrl` |
| Back, clear or apply slicers | `'Back'`, `'ClearAllSlicers'`, `'ApplyAllSlicers'` | nothing |
| Drill through | `'Drillthrough'` | `drillthroughSection`: the page's `name` |

Page, bookmark, back and drill-through buttons were tested. For the pages behind them, see [page-features.md](page-features.md). In Desktop, hold **Ctrl** and click to try one.

**Show/hide bookmark:**

- List each bookmark in `bookmarks.json`. The file name must match its `name`.
- `"suppressData": true` leaves the reader's filters alone.
- `"suppressActiveSection": true` keeps them on the same page.
- A hidden visual is `"singleVisual": { "display": { "mode": "hidden" } }`; a visible one is `"singleVisual": {}`.
- Make a matching bookmark for the opposite state. See [chartOnly](../example/Example.Report/definition/bookmarks/chartOnly.bookmark.json) and [both](../example/Example.Report/definition/bookmarks/both.bookmark.json).

## Card with a comparison (Tested)

A `cardVisual` can show a second, smaller line under each number, such as "vs last year +15.1%". `validate` knows the names but not how the parts fit together. This worked in Desktop on 2026-12-13, in `objects`:

```json
"referenceLabel": [ {
  "properties": { "value": { "expr": { "Measure": { "Expression": { "SourceRef": { "Entity": "Sales" } }, "Property": "Revenue Growth" } } } },
  "selector": { "data": [ { "dataViewWildcard": { "matchingOption": 0 } } ], "metadata": "Sales.Revenue", "id": "ref0", "order": 0 }
} ],
"referenceLabelTitle": [ {
  "properties": {
    "titleContentType": { "expr": { "Literal": { "Value": "'custom'" } } },
    "titleText": { "expr": { "Literal": { "Value": "'vs last year'" } } }
  },
  "selector": { "metadata": "Sales.Revenue", "id": "ref0" }
} ],
"referenceLabelValue": [ {
  "properties": { "valueFontColor": { "solid": { "color": { "expr": { "Measure": { "Expression": { "SourceRef": { "Entity": "Sales" } }, "Property": "Revenue Colour" } } } } } },
  "selector": { "metadata": "Sales.Revenue", "id": "ref0" }
} ],
"referenceLabelDetail": [ {
  "properties": { "show": { "expr": { "Literal": { "Value": "false" } } } },
  "selector": { "metadata": "Sales.Revenue", "id": "ref0" }
} ]
```

- `metadata` is the `queryRef` of the big number. `id` is any name, the same in all four parts and different for each number.
- `Revenue Colour` is a measure that returns `"good"` or `"bad"` ([theme colours](../themes/theme-files.md)).
- Make the card about 120 high. The top text sat too close to the edge until `padding` got a `topMargin` of `18L` and a `bottomMargin` of `8L`, with selector `{"id": "default"}`.
- Full example with four numbers: [cards](../design-system/layouts/Layouts.Report/definition/pages/summary/visuals/cards/visual.json).

## Matrix with rows opened (Tested)

Set `"active": true` on **every** row level you want available, and list the open items in `expansionStates`. With only the first level active, the row showed a minus sign but no detail. See [matrix1](../example/Example.Report/definition/pages/numbers/visuals/matrix1/visual.json). To open **every** row, set `"isCollapsed": false` on the first level and leave `root` as `{}`, as in this [matrix](../design-system/layouts/Layouts.Report/definition/pages/analysis/visuals/matrix/visual.json) (Tested).

## Text box (Tested)

`paragraphs` is a real JSON list, not text and not wrapped in an `expr`. Allow about 48 px of height for 20 pt text.

## Custom theme (Tested)

1. Save the theme in `StaticResources/RegisteredResources/`.
2. In `report.json`, name it in `themeCollection.customTheme`, and list it in `resourcePackages` with type `CustomTheme`.
3. The file name, both `report.json` entries and the `name` inside the theme must all match, including `.json`.
4. When you change the theme, rename the file too. Desktop can keep using the old copy.

What goes inside the file: [themes/theme-files.md](../themes/theme-files.md).

## Mistakes that give no error

| What you see | Likely cause |
| --- | --- |
| Blank card | Field key must be `Data` on `cardVisual`, not `Fields` |
| Blank KPI | Value isn't a measure, the trend field is text, or the latest date has no value |
| One dot on a scatter | Nothing in `Category` |
| Months in alphabetical order | Use a real date, or set `sortByColumn` in the model |
| Page missing | Not listed in `pages.json` |
| All series the same colour | `defaultColor` used on a multi-series chart; use `fill` with a `metadata` selector |
| Page colour ignores a measure | Not supported; page colours must be fixed |

## Sources

- [example/](../example/Example.pbip), tested in Desktop
- [Published JSON schemas](https://github.com/microsoft/json-schemas/tree/main/fabric/item/report/definition)
- [Microsoft's Power BI authoring guidance](https://github.com/microsoft/skills-for-fabric) (version 0.3.25, MIT licence), for anything not marked Tested
