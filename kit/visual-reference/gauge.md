# `gauge`

## Fields (keys under `query.queryState`)

| Key | Name in Desktop | Accepts | Required | Max fields | Purpose |
| --- | --- | --- | --- | --- | --- |
| `Y` | Value | Measure | **Yes** | 1 | The numeric amount to plot, also shown as digits in the middle of the visual |
| `MinValue` | Minimum value | Measure | No | 1 | The value used for the start of the scale |
| `MaxValue` | Maximum value | Measure | No | 1 | The value used for the end of the scale |
| `TargetValue` | Target value | Measure | No | 1 | The value used for the goal indicator |
| `Tooltips` | Tooltips | Measure | No | no limit listed | Add additional data fields that people can see in the tooltip when they hover on part of this visualization. |

## Formatting (keys under `visual.objects`)

### `general`

| Property | Type | Meaning |
| --- | --- | --- |
| `formatString` | formatting |  |

### `axis`

| Property | Type | Meaning |
| --- | --- | --- |
| `min` | numeric | Min |
| `max` | numeric | Max |
| `target` | numeric | Target |

### `dataPoint`

| Property | Type | Meaning |
| --- | --- | --- |
| `fill` | fill | Fill color |
| `target` | fill | Target color |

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

### `target`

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

### `calloutValue`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `fontFamily` | formatting | Font family |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `color` | fill | Color: Select color for data labels |
| `labelDisplayUnits` | formatting | Display units: Select the units (millions, billions, etc.) |
| `labelPrecision` | integer | Value decimal places: Select the number of decimal places to display for the values |
| `showDynamicLabels` | bool | Custom label |
| `dynamicLabelValue` | unknown | Field |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
