# Deneb: design your own charts

A free, certified custom visual that draws charts from a JSON description (a **spec**), written in **Vega-Lite** or **Vega**. Use it for charts Power BI doesn't have, or to control every detail. From Deneb's [documentation](https://deneb.guide/docs) for version 2.0.

**Tested** means it ran in Power BI Desktop 2.160 on 2026-12-13. Exporting and the published report weren't tested.

| I want to | Go to |
| --- | --- |
| Copy a finished chart | [deneb-examples.md](deneb-examples.md), or the more designed ones in the [signature pages](../design-system/signature.md#the-parts) |
| Put it in a report | [Add it](#add-it-to-a-project) |
| Understand a spec | [How a spec works](#how-a-spec-works) |
| Format numbers and dates | [Formats](#numbers-and-dates) |
| Use the report's colours | [Colours](#colours) |
| Filter other visuals, or show highlights | [Clicking](#clicking-tested) |
| Find out why it's empty | [When it looks wrong](#when-it-looks-wrong) |

## Should I use it?

| Use | When |
| --- | --- |
| A [built-in chart](charts.md) | It can do the job. Easier for others to change |
| **Deneb** | Bullet, dumbbell, heat map, labels exactly where you want them, several layers |
| [HTML Content](html-content.md) | Cards, text and layout rather than a chart |
| [SVG measure](../report/html-and-svg.md) | A tiny picture inside a table or card |

Choose **Vega-Lite**. It's short, and picks scales, axes and size for you. Choose Vega only for something Vega-Lite can't do.

## Add it to a project

1. In `report.json`, add the ID: `"publicCustomVisuals": [ "deneb7E15AEF80B9E4D4F8E12924291ECE89A" ]`. Desktop downloads Deneb when the report opens, without a sign-in (Tested).
2. Use it. All fields go in one list, `dataset`:

```json
"visual": {
  "visualType": "deneb7E15AEF80B9E4D4F8E12924291ECE89A",
  "query": { "queryState": { "dataset": { "projections": [
    { "field": { "Column": { "Expression": { "SourceRef": { "Entity": "Product" } }, "Property": "Product" } }, "queryRef": "Product.Product", "nativeQueryRef": "Product" },
    { "field": { "Measure": { "Expression": { "SourceRef": { "Entity": "Sales" } }, "Property": "Revenue" } }, "queryRef": "Sales.Revenue", "nativeQueryRef": "Revenue" }
  ] } } },
  "objects": { "vega": [ { "properties": {
    "jsonSpec": { "expr": { "Literal": { "Value": "'{\"data\": {\"name\": \"dataset\"}, \"mark\": \"bar\", \"encoding\": {\"y\": {\"field\": \"Product\", \"type\": \"nominal\"}, \"x\": {\"field\": \"Revenue\", \"type\": \"quantitative\"}}}'" } } },
    "jsonConfig": { "expr": { "Literal": { "Value": "'{}'" } } }
  } } ] },
  "drillFilterOtherVisuals": true
}
```

Add at least one measure. Without one, Deneb can't save its settings from the editor.

### Put a spec in a visual

A spec is stored as one long text, which is hard to write by hand. Keep it in its own file, such as `bar.json`, and let this script put it in (Tested, PowerShell 7):

```powershell
$visual = "MyReport.Report/definition/pages/overview/visuals/bar1/visual.json"
$spec = (Get-Content "bar.json" -Raw).Replace("'", "''")
$v = Get-Content $visual -Raw | ConvertFrom-Json
$v.visual.objects.vega[0].properties.jsonSpec.expr.Literal.Value = "'$spec'"
$v | ConvertTo-Json -Depth 50 | Set-Content $visual
```

The visual must already have a `jsonSpec`; `'{}'` is enough. Do the same with `jsonConfig` for the config. Single quotes inside the spec worked both doubled and not, so doubling is just to be safe.

## How a spec works

```json
{
  "data": { "name": "dataset" },
  "mark": { "type": "bar", "tooltip": true },
  "encoding": {
    "y": { "field": "Product", "type": "nominal" },
    "x": { "field": "Revenue", "type": "quantitative" }
  }
}
```

| Part | Meaning |
| --- | --- |
| `data` | **Always** `{ "name": "dataset" }`. In Vega it's a list: `[ { "name": "dataset" } ]` |
| `mark` | The shape: `bar`, `line`, `area`, `point`, `rect`, `arc`, `text`, `rule`, `tick` |
| `encoding` | Which field goes to `x`, `y`, `color`, `size`, `opacity`, `text`, `theta` |
| `type` | `nominal` for names, `ordinal` for ordered groups, `quantitative` for numbers, `temporal` for dates |
| `layer` | Several marks on top of each other, such as bars and labels |
| `transform` | Calculate or filter before drawing. See [the warning](#clicking-tested) |
| `facet` | One small chart per group |

Put looks such as fonts and grid lines in the **config** (`jsonConfig`), and data in the spec. Then every chart can share one config. Comments are allowed in both. Leave out `$schema`, because Deneb can't fetch it.

### Field names

- Use the name **shown in the visual**: `displayName` if the field was renamed, otherwise the column or measure name.
- `.` `[` `]` `\` and `"` become `_`. A measure shown as `Revenue.$` is `Revenue_$` in the spec (Tested).
- In a formula, write `datum['Revenue Target']`.
- Rows work like a table visual: one row for each combination of the columns. Add only the columns you need.

### Size

A single or layered chart fills the visual by itself (Tested). `facet` and other combined charts don't: set `width` and `height` of one panel. Anything too big gets scrollbars. In Vega, take the size from `denebContainer.width` and `denebContainer.height` (Tested).

## Numbers and dates

Use Power BI's own format codes with `"formatType": "pbiFormat"`, on an axis or a text mark. In a formula: `pbiFormat(datum['Revenue'], '$#0,.0K')`.

**Thousands need care.** With some codes the number isn't divided, so 276,966 turns into "276,966K". Copy from here (all Tested):

| Code | 276,966 becomes | |
| --- | --- | --- |
| `#,0` | 276,966 | Right |
| `$#0,.K` | $277K | Right |
| `$#,0,.0K` | $277.0K | Right |
| `$#,0,K`, `$#,##0,K`, `$#,0,"K"` | $276,966K | **Wrong** |
| `$#0,K` | $276966K | **Wrong** |
| `0.0,,M` | 276966.0,,M | **Wrong** |

The rule: put the commas **just before the decimal point**. For billions, Deneb's documentation uses `$#0,,,.0bn`.

- `"formatType": "pbiFormatAutoUnit"` with no format picks K or M by itself (Tested).
- Dates: `"format": "MMM"` or `"MMM yyyy"` with `pbiFormat` (first one Tested).
- Plus and minus: `+0.0%;-0.0%` (Tested).
- The numbers follow the reader's language. To fix it, pass `{"cultureSelector": "en-GB"}` as the last input of `pbiFormat`.

## Colours

Use the theme, so charts change with the report:

| Write | Gives |
| --- | --- |
| `{"expr": "pbiColor(0)"}` | First data colour. **Counts from 0** (Tested) |
| `{"expr": "pbiColor('good')"}` | Also `bad`, `neutral`, `min`, `middle`, `max` (`good` and `bad` Tested) |
| `"#231a2b"`, the text colour from your look | Text and background colours. **`pbiColor('foreground')` and `pbiColor('background')` don't work:** they give the first data colour, without an error (Tested) |
| `{"expr": "pbiColor(0, 0.5)"}` | 50% lighter. Negative is darker |
| `"scale": {"scheme": "pbiColorNominal"}` | A data colour for each group (Tested) |
| `"scale": {"scheme": "pbiColorLinear"}` | From the theme's lowest to its highest colour (Tested). Also `pbiColorOrdinal`, and `pbiColorDivergent` with a middle |
| `"scale": {"range": ["#EAF2FB", "#0F6CBD"]}` | Your own two colours, light to dark (Tested) |

`pbiColorLinear` uses the theme's lowest and highest colours. With the [design system](../design-system/design-system.md) themes it gave a clear heat map in light and dark (Tested). With the example project's theme it was pale and hard to read.

A colour that depends on a value, as in the [bullet chart](deneb-examples.md#bullet-value-and-target):

```json
"color": {
  "condition": { "test": "datum['Revenue'] >= datum['Revenue Target']", "value": { "expr": "pbiColor('good')" } },
  "value": { "expr": "pbiColor('bad')" }
}
```

**Patterns:** `"fill": {"expr": "pbiPatternSVG('diagonal-stripe-3', pbiColor(0), 'transparent')"}`, with line and background colour (Tested). Theme colours and `'transparent'` work there, so it fits light and dark. Deneb's pages also use `diagonal-stripe-1` and `diagonal-stripe-6`. Only with `svg` drawing, not `canvas`.

**Gradients and glow** in the theme's colours: [signature pages](../design-system/signature.md#how-the-effects-are-made-all-tested) (Tested).

**Text is black unless you set it.** The [design system](../design-system/design-system.md#deneb-and-html-content) has a ready config for light and dark styles.

## Clicking (Tested)

| What | Setting in `objects.vega` | In the spec |
| --- | --- | --- |
| Tooltip | On already | `"tooltip": true` in the mark. Vega: `"tooltip": {"signal": "datum"}` |
| Right-click menu | On already | Nothing |
| Click to filter other visuals | `enableSelection` = `true` | Fade what isn't picked, using `__selected__` |
| Show highlights from other visuals | `enableHighlight` = `true` | Draw `<measure>__highlight` on top of a faded copy |

Deneb sends the click, but **you** have to draw the effect. `__selected__` is `on`, `off` or `neutral`:

```json
"opacity": { "condition": { "test": { "field": "__selected__", "equal": "off" }, "value": 0.3 }, "value": 1 }
```

The [bar example](deneb-examples.md#bar-with-labels) does both filtering and highlighting. The right-click menu wasn't tested.

- **Keep the original rows.** Deneb has to match a mark to a row of data. After `aggregate` and some other transforms it may not be able to, so filtering, report page tooltips and drill-through can stop. Do the sums in DAX. Adding a column with `calculate` was fine (Tested).
- One click can send up to 50 rows. Raise `selectionMaxDataPoints` up to 250.
- **Without `enableHighlight`**, Deneb tries to show the highlighted numbers as if the chart was filtered. In the test the numbers were right, but the dumbbell chart kept empty places for the missing items. To avoid that, set the other visual to [filter, not highlight](../report/page-features.md#which-visuals-filter-each-other).
- Version 2.0.0 has a fault: `__highlightStatus` says `on` for every row. It's fixed in 2.0.1.
- With Vega you can control clicks yourself: set `selectionMode` to `'advanced'` and use `pbiCrossFilterApply(event, filter, options)` and `pbiCrossFilterClear()`. Not tested. [How](https://deneb.guide/docs/interactivity-selection-advanced).

## Field parameters

**Tested**, with all fields shown at once; not with a slicer. Lets readers choose the field. Deneb puts the chosen fields in one column, named after the parameter, that holds a **list**. `flatten` turns the list into rows.

1. Make the [field parameter](../data-and-model/modeling-and-dax.md#other-objects), here `Show by`.
2. In `dataset`, add one of its fields, and `fieldParameters` as in [page-features.md](../report/page-features.md#field-picker).
3. Add these settings. The first one makes the list, and `names` adds `Show by__names`:

```json
"stateManagement": [ { "properties": {
  "consolidateFieldParameters": { "expr": { "Literal": { "Value": "true" } } },
  "supportFieldConfiguration": { "expr": { "Literal": { "Value": "'{\"Show by\": {\"highlight\": false, \"highlightStatus\": false, \"highlightComparator\": false, \"format\": false, \"formatted\": false, \"names\": true}}'" } } }
} } ]
```

4. In the spec, start with `"transform": [ { "flatten": ["Show by", "Show by__names"] } ]`. See the [example](deneb-examples.md#field-parameter).

With nothing picked, all the fields are shown together, so use a single-choice slicer.

## Settings

Under `objects`. Numbers need `D`, and text needs single quotes inside the value.

| Card | Setting | Default | Meaning |
| --- | --- | --- | --- |
| `vega` | `jsonSpec`, `jsonConfig` | `'{}'` | The spec and config. Config can be left out (Tested) |
| | `provider` | `'vegaLite'` | Or `'vega'` |
| | `renderMode` | `'svg'` | Or `'canvas'`, faster with very many marks but less sharp |
| | `enableTooltips` | true | Power BI's tooltips |
| | `enableContextMenu`, `enableContextMenuSelector` | true | Right-click menu, and its options for one data point |
| | `enableSelection`, `selectionMaxDataPoints`, `selectionMode` | false, `50D`, `'simple'` | Click to filter |
| | `enableHighlight` | false | Highlights from other visuals |
| | `logLevel` | `3D` | 0 none, 1 errors, 2 warnings, 3 everything |
| `display` | `scrollbarColor`, `scrollbarOpacity`, `scrollbarRadius`, `scrollbarWidth` | black, `20D`, `0D`, `10D` | Scrollbars |
| `dataLimit` | `override` | false | Load more than 30,000 rows. Exports may then be incomplete |
| | `enableIncrementalDataUpdates`, `incrementalUpdateThreshold` | false, `500D` | Keep zoom and choices when data changes, for up to this many rows (5,000 at most) |
| `stateManagement` | `consolidateFieldParameters` | false | [Field parameters](#field-parameters) |
| | `supportFieldConfiguration` | empty | Extra columns per field, such as `<measure>__formatted` |

Deneb fills in `version`, `viewportHeight`, `viewportWidth` and `denebMetaVersion` itself. Leave them out. The `editor` card only changes the editor.

## When it looks wrong

**`validate` doesn't look inside the spec, and Deneb shows no error on the page** (Tested). Always look at the chart in Desktop.

| You see | Likely cause |
| --- | --- |
| Nothing at all | The spec isn't valid JSON (Tested) |
| An empty chart with axes | A wrong field name, or the data isn't refreshed yet (both Tested) |
| "$276,966K" | The [format code](#numbers-and-dates) |
| Bars not sorted | `"sort": "-x"` was ignored in a layered chart. Use `"sort": {"field": "Revenue", "order": "descending"}` (Tested) |
| Clicking does nothing | `enableSelection` is off, or a transform lost the rows |
| A scrollbar | Panels of a small multiple are too wide or tall |
| Pictures from the web are missing | Not allowed in the certified version |

To see the messages, select the visual, then **...** > **Edit** in Desktop. The panes at the bottom show the data (**Source**) and errors (**Logs**). (From the documentation.)

## It must stay right with new data (Tested)

The data in a chart is always live. What you **type** into the spec isn't. In a test report the cards said "target under 20%" while the charts still drew 18%, and a sixth clinic was missing without a word.

| Don't type | Do |
| --- | --- |
| A target or limit: `datum['Rate'] > 0.18`, `"18% target"` | Add the `[Target]` measure as a field: `datum['Rate'] > datum['Target']`. Texts too: `'target ' + format(datum['Target'], '.0%')` |
| An average, a date, a month or a name | A measure, or a calculation in the spec |
| Room for five rows: `datum['Order'] <= 5`, rows of 42 px | Work out the height from the number of rows, as below |
| Names of items, to split or colour them | A rule that works for any name |

**Rows that fit, in Vega.** 210 px for all rows, and at most 42 px for one. `place` is the row's number:

```json
{"type": "joinaggregate", "ops": ["distinct"], "fields": ["Clinic"], "as": ["count"]},
{"type": "formula", "as": "row", "expr": "min(42, 210 / datum.count)"},
{"type": "formula", "as": "top", "expr": "34 + (datum.place - 1) * datum.row"}
```

Use `datum.row` for the heights and texts of the row too. (Tested with five and six rows.) In Vega-Lite, a `nominal` `y` without a fixed `height` does this by itself. Below about 20 px a row is hard to read: then show the top ones, and write how many aren't shown.

Then [try it with new data](../project-files/checking-and-tools.md#try-it-with-new-data).

## Tips for good charts

- Remove what isn't needed: the [shared config](deneb-examples.md#config-for-all-of-them) drops frames, ticks and axis titles.
- Put values next to the bars and hide the number axis.
- Use one strong colour and grey for the rest.
- **Never cut a bar short quietly** with `clamp` or a fixed largest value: 62% then looks like 25%. Set the scale from the largest value. Does one tiny group stretch it? Leave out its bar and write the number: "62.5% of 8 visits, too few".
- **A marked period follows the filter.** Shade or colour the weeks that are chosen, from a measure, not "the last 4".
- Set the title in Power BI, so it matches the other visuals.
- With thousands of rows, draw a line rather than points, or use `canvas`.
- The marks can't be reached with the keyboard. Offer the same numbers in a table if readers need that.

## Templates from others

A Deneb **template** is a spec with a `usermeta` block that lists the fields it needs. In Desktop: **Edit** > **New specification** > import. By hand: copy the spec, remove `usermeta`, and replace placeholders such as `__dataset.0__` with your field names (older templates use `__0__`). If `usermeta` has a `config`, that goes in `jsonConfig`. A spec from the Vega-Lite website needs its `data` and field names changed. Check the licence before you copy.

- [Deneb's list of examples and tutorials](https://deneb.guide/community/resources)
- [Vega-Lite examples](https://vega.github.io/vega-lite/examples/) and [reference](https://vega.github.io/vega-lite/docs/)
- [Vega examples](https://vega.github.io/vega/examples/)

## Sources (read 2026-12-13)

- Deneb documentation, version 2.0: [getting started](https://deneb.guide/docs/getting-started), [worked example](https://deneb.guide/docs/simple-example), [project file guide](https://deneb.guide/docs/pbir-guide), [dataset](https://deneb.guide/docs/dataset), [formats](https://deneb.guide/docs/formatting), [colours](https://deneb.guide/docs/schemes), [patterns](https://deneb.guide/docs/pattern-fills), [field parameters](https://deneb.guide/docs/field-parameters), [interactivity](https://deneb.guide/docs/interactivity-overview), [tooltips](https://deneb.guide/docs/interactivity-tooltips), [filtering](https://deneb.guide/docs/interactivity-selection), [highlighting](https://deneb.guide/docs/interactivity-highlight), [scrolling](https://deneb.guide/docs/scrolling-overflow), [performance](https://deneb.guide/docs/performance), [templates](https://deneb.guide/docs/templates), [editor](https://deneb.guide/docs/visual-editor), [keyboard](https://deneb.guide/docs/keyboard), [changes](https://deneb.guide/docs/changelog)
