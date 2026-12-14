# `realTimeLineChart`

## Fields (keys under `query.queryState`)

| Key | Name in Desktop | Accepts | Required | Max fields | Purpose |
| --- | --- | --- | --- | --- | --- |
| `Category` | Axis | Grouping | No | 1 | Fields to place on the horizontal or vertical axis |
| `Series` | Legend | Grouping | No | 1 | The categorical field to show for color |
| `Y` | Values | Measure | No | no limit listed | The numeric amounts to plot |

## Formatting (keys under `visual.objects`)

### `general`

| Property | Type | Meaning |
| --- | --- | --- |
| `formatString` | formatting |  |
| `responsive` | bool | Responsive: The visual will adapt to size changes |
| `responsiveLegacy` | bool |  |

### `legend`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `position` | enum: `Top`, `TopCenter`, `TopRight`, `Left`, `Right`, `LeftCenter`, `RightCenter`, `Bottom`, `BottomCenter`, `BottomRight` | Position: Select the location for the legend |
| `showTitle` | bool | Title: Display a title for legend symbols |
| `titleText` | text | Legend Name: Title text |
| `labelColor` | fill | Color |
| `fontSize` | formatting | Text size |

### `categoryAxis`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `axisType` | enum: `Scalar`, `Categorical` | Type |
| `showAxisTitle` | bool | Title: Title for the X-axis |
| `axisStyle` | enum: `showTitleOnly`, `showUnitOnly`, `showBoth` | Style |
| `labelColor` | fill | Color |
| `labelDisplayUnits` | formatting | Display units: Select the units (millions, billions, etc.) |
| `labelPrecision` | integer | Value decimal places: Select the number of decimal places to display for the values |
| `duration` | numeric |  |

### `valueAxis`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `showAxisTitle` | bool | Title: Title for the Y-axis |
| `axisStyle` | enum: `showTitleOnly`, `showUnitOnly`, `showBoth` | Style |
| `labelColor` | fill | Color |
| `labelDisplayUnits` | formatting | Display units: Select the units (millions, billions, etc.) |
| `labelPrecision` | integer | Value decimal places: Select the number of decimal places to display for the values |

### `dataPoint`

| Property | Type | Meaning |
| --- | --- | --- |
| `defaultColor` | fill | Default color |
| `fill` | fill | Fill color |

### `plotArea`

| Property | Type | Meaning |
| --- | --- | --- |
| `transparency` | numeric | Transparency: Background color transparency |
| `image` | image |  |
| `sourceType` | enum: `image`, `imageUrl`, `imageData` | Image source |
| `url` | unknown | Image URL |
| `imageData` | unknown | Data |
| `fit` | enum: `Fit`, `Stretch`, `Fill`, `Normal` | Image fit |
| `color` | fill | Background color |
| `colorTransparency` | numeric | Transparency: Background color transparency |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
