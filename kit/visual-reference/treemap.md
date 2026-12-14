# `treemap`

## Fields (keys under `query.queryState`)

| Key | Name in Desktop | Accepts | Required | Max fields | Purpose |
| --- | --- | --- | --- | --- | --- |
| `Group` | Category | Grouping | No | 1 | A rectangle of relative size is created for each value in this field |
| `Details` | Details | Grouping | No | 1 |  |
| `Values` | Values | Measure | **Yes** | no limit listed | The numeric amounts to plot |
| `Tooltips` | Tooltips | Measure | No | no limit listed | Add additional data fields that people can see in the tooltip when they hover on part of this visualization. |

## Formatting (keys under `visual.objects`)

### `general`

| Property | Type | Meaning |
| --- | --- | --- |
| `formatString` | formatting |  |

### `legend`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `position` | enum: `Top`, `TopCenter`, `TopRight`, `Left`, `Right`, `LeftCenter`, `RightCenter`, `Bottom`, `BottomCenter`, `BottomRight` | Position: Select the location for the legend |
| `showTitle` | bool | Title: Display a title for legend symbols |
| `titleText` | text | Legend Name: Title text |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `labelColor` | fill | Color |

### `dataPoint`

| Property | Type | Meaning |
| --- | --- | --- |
| `fill` | fill | Default color |
| `fillRule` | unknown | Color saturation |

### `layout`

| Property | Type | Meaning |
| --- | --- | --- |
| `tilingMethod` | enum: `stableSquarified`, `binary`, `alternating` | Tiling Method: Select the algorithm used to generate dimensions and positions of each rectangle. |
| `innerPadding` | numeric | Space between all nodes: Separate neighboring nodes across all levels |
| `outerPadding` | numeric | Space between groups: Add additional space for each node group |

### `labels`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `color` | fill | Color: Select color for data labels |
| `labelDisplayUnits` | formatting | Display units: Select the units (millions, billions, etc.) |
| `labelPrecision` | integer | Value decimal places: Select the number of decimal places to display for the values |

### `categoryLabels`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `color` | fill | Color: Select color for category labels |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
