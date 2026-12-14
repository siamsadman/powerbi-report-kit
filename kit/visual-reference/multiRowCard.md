# `multiRowCard`

> **Don't use in new reports.** Use instead: cardVisual.

## Fields (keys under `query.queryState`)

| Key | Name in Desktop | Accepts | Required | Max fields | Purpose |
| --- | --- | --- | --- | --- | --- |
| `Values` | Fields | GroupingOrMeasure | **Yes** | no limit listed | The fields to display |

## Formatting (keys under `visual.objects`)

### `general`

| Property | Type | Meaning |
| --- | --- | --- |
| `formatString` | formatting |  |

### `dataLabels`

| Property | Type | Meaning |
| --- | --- | --- |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `color` | fill | Color: Select color for data labels |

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

### `cardTitle`

| Property | Type | Meaning |
| --- | --- | --- |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `color` | fill | Color: Select color for data labels |

### `card`

| Property | Type | Meaning |
| --- | --- | --- |
| `outlineStyle` | unknown | Outline |
| `outlineColor` | fill | Outline color: Color of the outline |
| `outlineWeight` | numeric | Outline weight: Thickness of the outline in pixels |
| `barShow` | bool | Show bar: Display a bar to the left side of the card as an accent |
| `barColor` | fill | Bar color |
| `barWeight` | numeric | Bar thickness: Thickness of the bar in pixels |
| `cardPadding` | numeric | Padding: Background |
| `cardBackground` | fill | Background color |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
