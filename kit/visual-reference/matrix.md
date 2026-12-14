# `matrix`

> **Don't use in new reports.** Use instead: pivotTable.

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
| `columnWidth` | numeric |  |
| `rowSubtotals` | bool | Total row |
| `columnSubtotals` | bool | Total column |
| `autoSizeColumnWidth` | bool | Auto-size column width |
| `textSize` | numeric | Text size |

### `grid`

| Property | Type | Meaning |
| --- | --- | --- |
| `outlineColor` | fill | Outline color: Color of the outline |
| `outlineWeight` | numeric | Outline weight: Thickness of the outline in pixels |
| `gridVertical` | bool | Vertical grid: Show/Hide the vertical gridlines |
| `gridVerticalColor` | fill | Vertical grid color: Color for the vertical gridlines |
| `gridVerticalWeight` | numeric | Vertical grid thickness: Thickness of the vertical gridlines in pixels |
| `gridHorizontal` | bool | Horizontal grid: Show/Hide the horizontal gridlines |
| `gridHorizontalColor` | fill | Horizontal grid color: Color for the horizontal gridlines |
| `gridHorizontalWeight` | numeric | Horizontal grid thickness: Thickness of the horizontal gridlines in pixels |
| `rowPadding` | numeric | Row padding: Padding in pixels applied to top and bottom of every row |
| `imageHeight` | numeric | Image height: The height of images in pixels |

### `columnHeaders`

| Property | Type | Meaning |
| --- | --- | --- |
| `outline` | enum: `None`, `BottomOnly`, `TopOnly`, `LeftOnly`, `RightOnly`, `TopBottom`, `LeftRight`, `Frame` | Outline |
| `fontColor` | fill | Font color: Font color of the cells |
| `backColor` | fill | Background color: Background color of the cells |

### `rowHeaders`

| Property | Type | Meaning |
| --- | --- | --- |
| `outline` | enum: `None`, `BottomOnly`, `TopOnly`, `LeftOnly`, `RightOnly`, `TopBottom`, `LeftRight`, `Frame` | Outline |
| `fontColor` | fill | Font color: Font color of the cells |
| `backColor` | fill | Background color: Background color of the cells |
| `wordWrap` | bool | Word wrap |

### `values`

| Property | Type | Meaning |
| --- | --- | --- |
| `outline` | enum: `None`, `BottomOnly`, `TopOnly`, `LeftOnly`, `RightOnly`, `TopBottom`, `LeftRight`, `Frame` | Outline |
| `backColor` | fill | Background color: Format cells with color based on their value. |
| `fontColorPrimary` | fill | Font color: Font color of the odd rows |
| `backColorPrimary` | fill | Background color: Background color of the odd rows |
| `fontColorSecondary` | fill | Alternate font color: Font color of the even rows |
| `backColorSecondary` | fill | Alternate background color: Background color of the even rows |

### `subTotals`

| Property | Type | Meaning |
| --- | --- | --- |
| `outline` | enum: `None`, `BottomOnly`, `TopOnly`, `LeftOnly`, `RightOnly`, `TopBottom`, `LeftRight`, `Frame` | Outline |
| `fontColor` | fill | Font color: Font color of the cells |
| `backColor` | fill | Background color: Background color of the cells |

### `total`

| Property | Type | Meaning |
| --- | --- | --- |
| `outline` | enum: `None`, `BottomOnly`, `TopOnly`, `LeftOnly`, `RightOnly`, `TopBottom`, `LeftRight`, `Frame` | Outline |
| `fontColor` | fill | Font color: Font color of the cells |
| `backColor` | fill | Background color: Background color of the cells |
| `applyToHeaders` | bool | Apply to labels |

### `columnFormatting`

| Property | Type | Meaning |
| --- | --- | --- |
| `fontColor` | fill | Font color: Font color of the cells |
| `backColor` | fill | Background color: Background color of the cells |
| `styleHeader` | bool | Apply to header |
| `styleValues` | bool | Apply to values |
| `styleSubtotals` | bool | Apply to subtotals |
| `styleTotal` | bool | Apply to total |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
