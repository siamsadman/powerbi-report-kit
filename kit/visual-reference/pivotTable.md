# `pivotTable`

## Fields (keys under `query.queryState`)

| Key | Name in Desktop | Accepts | Required | Max fields | Purpose |
| --- | --- | --- | --- | --- | --- |
| `Rows` | Rows | Grouping | No | no limit listed | The fields to use on rows |
| `Columns` | Columns | Grouping | No | no limit listed | The fields to use on columns |
| `Values` | Values | Measure | **Yes** | no limit listed |  |

## Formatting (keys under `visual.objects`)

### `general`

| Property | Type | Meaning |
| --- | --- | --- |
| `formatString` | formatting |  |
| `layout` | enum: `Compact`, `Outline`, `Tabular` | Layout |

### `grid`

| Property | Type | Meaning |
| --- | --- | --- |
| `outlineStyle` | unknown | Outline |
| `outlineColor` | fill | Outline color: Color of the outline |
| `outlineWeight` | numeric | Outline weight: Thickness of the outline in pixels |
| `gridVertical` | bool | Vertical grid: Show/Hide the vertical gridlines |
| `gridVerticalColor` | fill | Vertical grid color: Color for the vertical gridlines |
| `gridVerticalWeight` | numeric | Vertical grid thickness: Thickness of the vertical gridlines in pixels |
| `gridHorizontal` | bool | Horizontal grid: Show/Hide the horizontal gridlines |
| `gridHorizontalColor` | fill | Horizontal grid color: Color for the horizontal gridlines |
| `gridHorizontalWeight` | numeric | Horizontal grid thickness: Thickness of the horizontal gridlines in pixels |
| `rowPadding` | numeric | Row padding: Padding in pixels applied to top and bottom of every row |
| `textSize` | numeric | Text size |
| `imageHeight` | numeric | Height: The height of images in pixels |
| `imageWidth` | numeric | Width: The width of images in pixels |

### `columnHeaders`

| Property | Type | Meaning |
| --- | --- | --- |
| `outlineStyle` | unknown | Outline |
| `outlineColor` | fill | Outline color: Color of the outline |
| `outlineWeight` | numeric | Outline weight: Thickness of the outline in pixels |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `fontColor` | fill | Font color: Font color of the cells |
| `backColor` | fill | Background color: Background color of the cells |
| `alignment` | enum: `Auto`, `Left`, `Center`, `Right` | Alignment |
| `titleAlignment` | enum: `Auto`, `Left`, `Center`, `Right` | Title alignment |
| `autoSizeColumnWidth` | bool | Auto-size column width |
| `urlIcon` | bool | URL icon: Show an icon instead of the full URL |
| `columnAdjustment` | enum: `fitToContent`, `growToFit`, `fixedWidth` | Auto-size behavior |
| `defaultColumnWidth` | numeric | Default width |
| `customColumnWidth` | bool | Custom widths: Customize individual column widths. Turning off clears all custom widths. |
| `customColumnWidthGranularView` | bool | More granular |
| `wordWrap` | bool | Word wrap |
| `showExpandCollapseButtons` | bool | +/- icons |
| `expandCollapseButtonsColor` | fill | Icon color |
| `expandCollapseButtonsSize` | formatting | Icon size |
| `autoExpand` | bool | Auto expand: While editing, automatically expands the matrix to show a new level when you add a field to Columns |

### `rowHeaders`

| Property | Type | Meaning |
| --- | --- | --- |
| `unfrozen` | bool |  |
| `outlineStyle` | unknown | Outline |
| `outlineColor` | fill | Outline color: Color of the outline |
| `outlineWeight` | numeric | Outline weight: Thickness of the outline in pixels |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `fontColor` | fill | Font color: Font color of the cells |
| `backColor` | fill | Background color: Background color of the cells |
| `alignment` | enum: `Auto`, `Left`, `Center`, `Right` | Alignment |
| `stepped` | bool | Stepped layout: Render row headers with stepped layout |
| `steppedLayoutIndentation` | numeric | Indentation: Set the indentation, in pixels, applied to row headers |
| `urlIcon` | bool | URL icon: Show an icon instead of the full URL |
| `wordWrap` | bool | Word wrap |
| `showExpandCollapseButtons` | bool | +/- icons |
| `expandCollapseButtonsColor` | fill | Icon color |
| `expandCollapseButtonsSize` | formatting | Icon size |
| `expandCompositeHierarchy` | bool |  |
| `autoExpand` | bool | Auto expand: While editing, automatically expands the matrix to show a new level when you add a field to Rows |
| `repeatRowHeaders` | bool | Repeat row headers |
| `legacyStyleDisabled` | bool |  |

### `values`

| Property | Type | Meaning |
| --- | --- | --- |
| `outlineStyle` | unknown | Outline |
| `outlineColor` | fill | Outline color: Color of the outline |
| `outlineWeight` | numeric | Outline weight: Thickness of the outline in pixels |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `fontColor` | fill | Font color: Format the font color based on a value. |
| `backColor` | fill | Background color: Format cells with color based on a value. |
| `fontColorPrimary` | fill | Font color: Font color of the odd rows |
| `backColorPrimary` | fill | Background color: Background color of the odd rows |
| `fontColorSecondary` | fill | Alternate font color: Font color of the even rows |
| `backColorSecondary` | fill | Alternate background color: Background color of the even rows |
| `bandedRowHeaders` | bool | Banded row color: Apply banded row style to the last level of the row group headers, using the colors of the values. |
| `urlIcon` | bool | URL icon: Show an icon instead of the full URL |
| `wordWrap` | bool | Word wrap |
| `valuesOnRow` | bool | Show on rows: Show values in row groups rather than columns |
| `icon` | unknown | Icons: Icon of the cells |
| `webURL` | unknown | Web URL |

### `subTotals`

Needs an entry with `"selector": { "id": "default" }`.

| Property | Type | Meaning |
| --- | --- | --- |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `fontColor` | fill | Font color: Font color of the cells |
| `backColor` | fill | Background color: Background color of the cells |
| `rowSubtotals` | bool | Row subtotals: Show subtotals for all row groups |
| `rowSubtotalsLabel` | text | Row subtotals label |
| `rowSubtotalsPosition` | enum: `Top`, `Bottom` | Row subtotal position |
| `perRowLevel` | bool | Per row level |
| `columnSubtotals` | bool | Column subtotals: Show subtotals for all column groups |
| `columnSubtotalsLabel` | text | Column subtotals label |
| `perColumnLevel` | bool | Per column level |
| `applyToHeaders` | bool | Apply to labels |
| `levelSubtotalEnabled` | bool |  |
| `levelSubtotalLabel` | text |  |

### `total`

| Property | Type | Meaning |
| --- | --- | --- |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `fontColor` | fill | Font color: Font color of the cells |
| `backColor` | fill | Background color: Background color of the cells |
| `applyToHeaders` | bool | Apply to labels |

### `rowTotal`

| Property | Type | Meaning |
| --- | --- | --- |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `fontColor` | fill | Font color: Font color of the cells |
| `backColor` | fill | Background color: Background color of the cells |
| `applyToHeaders` | bool | Apply to labels |

### `columnTotal`

| Property | Type | Meaning |
| --- | --- | --- |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `fontColor` | fill | Font color: Font color of the cells |
| `backColor` | fill | Background color: Background color of the cells |
| `applyToHeaders` | bool | Apply to labels |

### `columnFormatting`

| Property | Type | Meaning |
| --- | --- | --- |
| `labelDisplayUnits` | formatting | Display units: Select the units (millions, billions, etc.) |
| `labelPrecision` | integer | Value decimal places: Select the number of decimal places to display for the values |
| `fontColor` | fill | Font color: Font color of the cells |
| `backColor` | fill | Background color: Background color of the cells |
| `alignment` | enum: `Auto`, `Left`, `Center`, `Right` | Alignment |
| `styleHeader` | bool | Apply to header |
| `styleValues` | bool | Apply to values |
| `styleSubtotals` | bool | Apply to subtotals |
| `styleTotal` | bool | Apply to total |
| `dataBars` | unknown | Data bars: Format cells with bars based on their values. |

### `columnWidth`

| Property | Type | Meaning |
| --- | --- | --- |
| `value` | numeric |  |

### `sparklines`

| Property | Type | Meaning |
| --- | --- | --- |
| `chartType` | enum: `line`, `column` | Chart type |
| `dataColor` | fill | Data color |
| `strokeWidth` | numeric | Width |
| `markers` | unknown | Show these markers |
| `markerColor` | fill | Color |
| `markerSize` | numeric | Size |
| `markerShape` | enum: `circle`, `square`, `diamond`, `triangle`, `x`, `shortDash`, `longDash`, `plus` | Type |

### `accessibility`

| Property | Type | Meaning |
| --- | --- | --- |
| `altTextColumns` | text | Column with alt text |

### `blankRows`

| Property | Type | Meaning |
| --- | --- | --- |
| `showBlankRows` | bool | Show |
| `blankRowColor` | fill | Color |
| `blankRowTransparency` | numeric | Transparency |
| `showBorder` | bool | Show |
| `borderPosition` | enum: `Top`, `Bottom`, `TopAndBottom` | Position |
| `borderColor` | fill | Color |
| `borderTransparency` | numeric | Transparency |
| `borderWidth` | numeric | Width |

### `annotationTemplate`

| Property | Type | Meaning |
| --- | --- | --- |
| `highlight` | unknown |  |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
