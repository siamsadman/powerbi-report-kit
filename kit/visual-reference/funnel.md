# `funnel`

## Fields (keys under `query.queryState`)

| Key | Name in Desktop | Accepts | Required | Max fields | Purpose |
| --- | --- | --- | --- | --- | --- |
| `Category` | Category | Grouping | **Yes** | 1 | Each field is a stage in the funnel |
| `Y` | Values | Measure | **Yes** | no limit listed | The numeric amounts to plot |
| `Tooltips` | Tooltips | Measure | No | no limit listed | Add additional data fields that people can see in the tooltip when they hover on part of this visualization. |

## Formatting (keys under `visual.objects`)

### `general`

| Property | Type | Meaning |
| --- | --- | --- |
| `formatString` | formatting |  |

### `categoryAxis`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `color` | fill | Color: Select color for category labels |

### `dataPoint`

| Property | Type | Meaning |
| --- | --- | --- |
| `defaultColor` | fill | Default color |
| `showAllDataPoints` | bool | Show all |
| `fill` | fill | Default color |
| `fillRule` | unknown | Color saturation |

### `labels`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `labelPosition` | enum: `Auto`, `InsideEnd`, `OutsideEnd`, `InsideCenter`, `InsideBase`, `Above`, `Under` | Position |
| `labelDisplayUnits` | formatting | Display units: Select the units (millions, billions, etc.) |
| `labelPrecision` | integer | Value decimal places: Select the number of decimal places to display for the values |
| `percentageLabelPrecision` | integer | % decimal places: Select the number of decimal places to display for the percentages |
| `funnelLabelStyle` | enum: `Data`, `Percent of first`, `Percent of previous`, `Data, percent of first`, `Data, percent of previous` | Label style |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `color` | fill | Color: Select color for data labels |
| `enableBackground` | bool | Show background |
| `backgroundColor` | fill | Color: Background color |
| `backgroundTransparency` | numeric | Transparency: Background color transparency |

### `percentBarLabel`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `color` | fill | Color: Select color for data labels |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
