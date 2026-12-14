# `tableEx`

## Fields (keys under `query.queryState`)

| Key | Name in Desktop | Accepts | Required | Max fields | Purpose |
| --- | --- | --- | --- | --- | --- |
| `Values` | Columns | GroupingOrMeasure | **Yes** | no limit listed |  |

## Formatting (keys under `visual.objects`)

### `general`

| Property | Type | Meaning |
| --- | --- | --- |
| `formatString` | formatting |  |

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
| `autoSizeColumnWidth` | bool | Auto-size column width |
| `columnAdjustment` | enum: `fitToContent`, `growToFit`, `fixedWidth` | Auto-size behavior |
| `defaultColumnWidth` | numeric | Default width |
| `customColumnWidth` | bool | Custom widths: Customize individual column widths. Turning off clears all custom widths. |
| `wordWrap` | bool | Word wrap |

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
| `urlIcon` | bool | URL icon: Show an icon instead of the full URL |
| `wordWrap` | bool | Word wrap |
| `icon` | unknown | Icons: Icon of the cells |
| `webURL` | unknown | Web URL |

### `total`

| Property | Type | Meaning |
| --- | --- | --- |
| `totals` | bool | Totals |
| `label` | text | Total label |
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
| `styleTotal` | bool | Apply to total |
| `dataBars` | unknown | Data bars: Format cells with bars based on their values. |

### `columnWidth`

| Property | Type | Meaning |
| --- | --- | --- |
| `value` | numeric |  |

### `clustering`

| Property | Type | Meaning |
| --- | --- | --- |
| `transform` | unknown |  |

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
| `rowWithReferenceText` | unknown | Refer to row by |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
