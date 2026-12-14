# `card`

> **Don't use in new reports.** Use instead: cardVisual.

## Fields (keys under `query.queryState`)

| Key | Name in Desktop | Accepts | Required | Max fields | Purpose |
| --- | --- | --- | --- | --- | --- |
| `Values` | Fields | Measure | **Yes** | 1 | The fields to display |

## Formatting (keys under `visual.objects`)

### `general`

| Property | Type | Meaning |
| --- | --- | --- |
| `formatString` | formatting |  |

### `labels`

| Property | Type | Meaning |
| --- | --- | --- |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `color` | fill | Color: Select color for data labels |
| `labelDisplayUnits` | formatting | Display units: Select the units (millions, billions, etc.) |
| `labelPrecision` | integer | Value decimal places: Select the number of decimal places to display for the values |
| `preserveWhitespace` | bool | Source spacing: Display any extra spaces in the data label |

### `categoryLabels`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `color` | fill | Color: Select color for data labels |
| `preserveWhitespace` | bool | Source spacing: Display any extra spaces in the category label |

### `wordWrap`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
