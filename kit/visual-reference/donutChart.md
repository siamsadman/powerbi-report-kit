# `donutChart`

## Fields (keys under `query.queryState`)

| Key | Name in Desktop | Accepts | Required | Max fields | Purpose |
| --- | --- | --- | --- | --- | --- |
| `Category` | Legend | Grouping | **Yes** | 1 | The categorical field to show for color |
| `Series` | Details | Grouping | No | 1 | Each slice is split by this categorical field |
| `Y` | Values | Measure | **Yes** | no limit listed | The numeric amounts to plot |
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
| `defaultColor` | fill | Default color |
| `fill` | fill | Color |
| `fillTransparency` | numeric | Transparency |
| `borderShow` | bool | Border |
| `borderSize` | numeric | Width |
| `borderColorMatchFill` | bool | Match fill color: Match the border color to the main shape color. |
| `borderColor` | fill | Color |
| `borderTransparency` | numeric | Transparency |
| `borderOutlineOnly` | bool | Hide inner borders |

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
| `percentageLabelPrecision` | integer | % decimal places: Select the number of decimal places to display for the percentages |
| `labelStyle` | enum: `Category`, `Data`, `Percent of total`, `Both`, `Category, percent of total`, `Data value, percent of total`, `Category, data value, percent of total` | Label style |
| `position` | enum: `outside`, `inside`, `preferOutside`, `preferInside` | Label position |
| `overflow` | bool | Overflow text |
| `background` | enum: `auto`, `on`, `off` | Background |

### `slices`

| Property | Type | Meaning |
| --- | --- | --- |
| `innerRadiusRatio` | integer | Inner radius |
| `startAngle` | integer | Start angle |

### `annotationTemplate`

| Property | Type | Meaning |
| --- | --- | --- |
| `callout` | unknown |  |

### `centerValue`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |

### `value`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `value` | unknown | Value |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `fontColor` | fill | Color |
| `showBlankAs` | text | Show blank as |
| `labelDisplayUnits` | enum: `0`, `1`, `1000`, `1000000`, `1000000000`, `1000000000000`, `-1` | Display units: Select the units (millions, billions, etc.) |
| `labelPrecision` | integer | Value decimal places: Select the number of decimal places to display for the values |
| `textWrap` | bool | Text wrap |

### `label`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `text` | text | Text |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `fontColor` | fill | Color |
| `textWrap` | bool | Text wrap |
| `position` | enum: `Top`, `Bottom` | Position |
| `gap` | integer | Gap |

### `image`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `imageType` | enum: `image`, `imageUrl`, `imageData` | Image source |
| `image` | image |  |
| `imageUrl` | unknown | Image URL |
| `imageData` | unknown | Data |
| `position` | enum: `Top`, `Bottom` | Position |
| `transparency` | numeric | Transparency |
| `gap` | integer | Gap |
| `size` | integer | Size |
| `altText` | formatting | Alt text |

### `centerBackground`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `fillColor` | fill | Fill |
| `transparency` | numeric | Transparency |
| `padding` | integer | Padding |
| `imageType` | enum: `image`, `imageUrl`, `imageData` | Image source |
| `image` | image |  |
| `imageUrl` | unknown | Image URL |
| `imageData` | unknown | Data |
| `imageTransparency` | numeric | Transparency |
| `fit` | enum: `Fit`, `Stretch`, `Fill` | Image fit |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
