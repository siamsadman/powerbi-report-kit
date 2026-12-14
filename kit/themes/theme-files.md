# Writing theme files

A theme is one JSON file that sets a report's colours, fonts and default formatting. Parts marked **Tested** were run in Power BI Desktop 2.160 on 2026-12-13.

- **For a finished theme, start with the [design system](../design-system/design-system.md).** It has four, and a script for brand colours
- Small file to learn from: [Dark-a1b2c3d4.json](Dark-a1b2c3d4.json) (Tested)
- Settings for pages, the filter pane and every visual: [shared-settings.md](shared-settings.md)
- Settings for one kind of visual: [visual-settings.md](visual-settings.md)
- Adding the file to a project: [writing-visuals.md](../report/writing-visuals.md#custom-theme-tested)

## Shape of the file

Only `name` is required. Anything left out comes from the base theme.

```json
{
  "$schema": "https://raw.githubusercontent.com/microsoft/powerbi-desktop-samples/main/Report%20Theme%20JSON%20Schema/reportThemeSchema-2.160.json",
  "name": "Dark-a1b2c3d4.json",
  "dataColors": ["#4CC2FF", "#FF9F5A"],
  "good": "#6CCB8E",
  "background": "#1F2937",
  "textClasses": { },
  "visualStyles": { },
  "icons": { }
}
```

`$schema` lets `powerbi-report-author validate` and VS Code check the file. Use the schema number that matches your Desktop version.

## How to write values

| Value | In a theme |
| --- | --- |
| True/false, number, text | `true`, `12`, `"Right"` |
| Top-level colour | `"#1F2937"` |
| Colour inside `visualStyles` | `{ "solid": { "color": "#1F2937" } }` |
| Named theme colour inside `visualStyles` (Tested) | `{ "solid": { "color": "good" } }` |
| Data colour inside `visualStyles` (Tested) | `{ "solid": { "color": { "expr": { "ThemeDataColor": { "ColorId": 2, "Percent": 0 } } } } }` |
| Date | `"datetime'2025-01-01T00:00:00.000Z'"` |

Font sizes inside `visualStyles` can be 8 to 60. Don't use the `Literal` wrapper from `visual.json`.

**`ColorId` doesn't start at your first data colour (Tested).** It works the same way in `visual.json`:

| `ColorId` | Colour |
| --- | --- |
| 0 | White |
| 1 | Black |
| 2 | First colour in `dataColors` |
| 3 | Second, and so on |

`Percent` goes from -1 (darker) to 1 (lighter). 0 and 1 stayed white and black in a dark theme, so use named colours such as `foreground` for text. Microsoft's authoring guidance says 0 is the first data colour; that isn't what Desktop did.

## Colours

| Key | Used for |
| --- | --- |
| `dataColors` | Bars, lines and slices, in order. Replaces the base theme's list |
| `good`, `neutral`, `bad` | KPI and waterfall status colours |
| `maximum`, `center`, `minimum`, `null` | Starting colours in the colour scale dialog |
| `firstLevelElements` (or `foreground`) | Main text: table values, card values, slicer headers, filter pane text |
| `secondLevelElements` (or `foregroundNeutralSecondary`) | Lighter text: axis labels, legends, table headers, button text and outline |
| `thirdLevelElements` (or `backgroundLight`) | Gridlines, shape fill, gauge track, applied filter cards |
| `fourthLevelElements` (or `foregroundNeutralTertiary`) | Dimmed legend items, card category labels, disabled buttons |
| `background` | Button fill, slicer dropdown, filter pane, tooltip background |
| `secondaryBackground` (or `backgroundNeutral`) | Table outline, shape map default, disabled buttons |
| `tableAccent` | Table and matrix outline |
| `hyperlink`, `visitedHyperlink` | Links |

The schema also accepts these, with no explanation of where they show: `accent`, `backgroundDark`, `disabledText`, `foregroundButton`, `foregroundDark`, `foregroundLight`, `foregroundNeutralDark`, `foregroundNeutralLight`, `foregroundNeutralSecondaryAlt`, `foregroundNeutralSecondaryAlt2`, `foregroundNeutralTertiaryAlt`, `foregroundSelected`, `mapPushpin`, `shapeStroke`.

## Theme colours from a measure (Tested)

A measure can return a colour name instead of a hex code, so the colours change with the theme:

```dax
Status Colour = SWITCH(TRUE(), [Profit Margin] >= 0.5, "good", [Profit Margin] >= 0.4, "neutral", "bad")
```

```json
"values": [ {
  "properties": { "fontColor": { "solid": { "color": { "expr": { "Measure": {
    "Expression": { "SourceRef": { "Entity": "Sales" } }, "Property": "Status Colour" } } } } } },
  "selector": { "data": [ { "dataViewWildcard": { "matchingOption": 1 } } ], "metadata": "Sales.Profit Margin" }
} ]
```

Most names match the theme keys. Four differ: `maximum` is `maxColor`, `center` is `midColor`, `minimum` is `minColor` and `null` is `nullColor`.

## Text

Each entry takes `fontFace`, `fontSize`, `fontWeight` and `color`.

| Class | Used for |
| --- | --- |
| `callout` | Card values, KPI indicator |
| `header` | Key influencers headers |
| `title` | Axis titles, slicer header |
| `largeTitle` | Visual titles |
| `label` | Table and matrix headers and values |
| `boldLabel` | Totals and subtotals |
| `lightLabel` | Legends, category axis labels, button text, slicer items |
| `smallLightLabel` | Data labels, value axis labels |
| `largeLightLabel` | Card category labels, gauge labels |
| `largeLabel` | Multi-row card values |
| `smallLabel` | Reference line labels, slicer date range |
| `semiboldLabel` | Key influencers profile text |
| `dataTitle`, `smallDataLabel` | In the schema, but Microsoft doesn't explain them |

Setting `callout`, `header`, `title` and `label` is usually enough. The others take their values from those four.

## Default formatting (`visualStyles`)

```
visualStyles > visual name > preset name > card name > [ { setting: value } ]
```

`*` means every visual, or the default preset. More specific entries win.

```json
"visualStyles": {
  "*": { "*": {
    "border": [ { "show": true, "color": { "solid": { "color": "#374151" } }, "radius": 8, "width": 1 } ]
  } },
  "tableEx": { "*": {
    "values": [ { "backColorPrimary": { "solid": { "color": "#1F2937" } }, "backColorSecondary": { "solid": { "color": "#263244" } } } ]
  } }
}
```

**Your `*` also beats the base theme's settings for single visuals (Tested).** The base theme hides the box around text boxes, slicers, buttons and cards. If you set `background` or `border` under `*`, switch them off again for `textbox`, `slicer`, `cardVisual`, `actionButton` and the navigators.

**Rounded corners need the border (Tested).** With `border` > `show` off, `radius` did nothing.

Formatting set on a visual always beats the theme. For the theme to control something, leave it out of `visual.json`.

Some cards need `$id` to say which state or part they apply to, such as `default`, `hover` or `selected` on a button. [visual-settings.md](visual-settings.md) lists them.

### Page, wallpaper and filter pane (Tested)

These go under `page`, and apply to every page that doesn't set its own:

```json
"page": { "*": {
  "background": [ { "color": { "solid": { "color": "#111827" } }, "transparency": 0 } ],
  "outspace": [ { "color": { "solid": { "color": "#0B1220" } }, "transparency": 0 } ],
  "outspacePane": [ { "backgroundColor": { "solid": { "color": "#1F2937" } }, "foregroundColor": { "solid": { "color": "#F3F4F6" } } } ],
  "filterCard": [
    { "$id": "Available", "backgroundColor": { "solid": { "color": "#1F2937" } } },
    { "$id": "Applied", "backgroundColor": { "solid": { "color": "#374151" } } }
  ]
} }
```

### Style presets (Tested)

Named sets of formatting for one kind of visual. `stylePreset` under `*` picks the default:

```json
"columnChart": {
  "*": { "stylePreset": [ { "name": "Quiet" } ] },
  "Quiet": { "legend": [ { "show": true, "position": "BottomCenter" } ], "valueAxis": [ { "gridlineShow": false } ] },
  "Loud": { "legend": [ { "show": true, "position": "Right" } ] }
}
```

To give one visual a different preset, add this to its `visualContainerObjects`:

```json
"stylePreset": [ { "properties": { "name": { "expr": { "Literal": { "Value": "'Loud'" } } } } } ]
```

## Icons

Adds choices to the icon list in conditional formatting. Not tested.

```json
"icons": { "fire": { "url": "https://example.com/fire.png", "description": "Fire" } }
```

## Dark theme checklist

- Set all the main colours together: `background`, `secondaryBackground`, the four `...LevelElements` and `tableAccent`. Changing only `background` leaves dark text on a dark page.
- Set the page, wallpaper and filter pane under `page`.
- Set header, row and total colours for `tableEx` and `pivotTable`. The example file only does `tableEx`.
- Set `slicer`, `listSlicer`, `advancedSlicerVisual` and `textSlicer` separately. They don't share settings.
- Use brighter data colours than on a white page.
- Search the `definition` folder for old hex codes. Colours fixed on visuals, pages and text boxes don't follow the theme.
- Azure Maps has its own dark style: `mapControls` > `defaultStyle`.

## Limits

- A theme can't hold conditional formatting rules. Add those to each visual.
- Desktop can keep using an old copy, so rename the file whenever you change it.

## Sources (read 2026-12-13)

- [Create custom report themes](https://learn.microsoft.com/en-us/power-bi/create-reports/report-themes-create-custom)
- [Use report themes](https://learn.microsoft.com/en-us/power-bi/create-reports/desktop-report-themes)
- [Theme schemas](https://github.com/microsoft/powerbi-desktop-samples/tree/main/Report%20Theme%20JSON%20Schema), version 2.160
- [Microsoft's Power BI authoring guidance](https://github.com/microsoft/skills-for-fabric), version 0.3.25, for the dark theme checklist
