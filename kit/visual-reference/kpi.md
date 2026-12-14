# `kpi`

## Fields (keys under `query.queryState`)

| Key | Name in Desktop | Accepts | Required | Max fields | Purpose |
| --- | --- | --- | --- | --- | --- |
| `Indicator` | Value | Measure | **Yes** | 1 | The performance measure to plot, shown as a number |
| `TrendLine` | Trend axis | Grouping | No | 1 | The period |
| `Goal` | Target | Measure | No | 2 | Field containing target number |

## Formatting (keys under `visual.objects`)

### `general`

| Property | Type | Meaning |
| --- | --- | --- |
| `formatString` | formatting |  |

### `indicator`

| Property | Type | Meaning |
| --- | --- | --- |
| `indicatorDisplayUnits` | formatting | Display units: Select the units (millions, billions, etc.) |
| `indicatorPrecision` | integer | Value decimal places: Select the number of decimal places to display for the values |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `fontColor` | fill | Font color |
| `showIcon` | bool | Show icon |
| `iconSize` | formatting | Icon size |
| `verticalAlignment` | formatting | Vertical alignment |
| `horizontalAlignment` | formatting | Horizontal alignment |

### `trendline`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `transparency` | numeric | Transparency |

### `goals`

| Property | Type | Meaning |
| --- | --- | --- |
| `showGoal` | bool | Goal |
| `goalText` | text | Label |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `goalFontFamily` | formatting | Font family |
| `goalFontColor` | fill | Font color |
| `showDistance` | bool | Distance |
| `distanceLabel` | enum: `Value`, `Percent`, `Value, percent` | Label |
| `labelPrecision` | integer | Value decimal places: Select the number of decimal places to display for the values |
| `titleFontSize` | formatting | Text size |
| `titleBold` | bool | Bold |
| `titleItalic` | bool | Italic |
| `titleUnderline` | bool | Underline |
| `distanceFontFamily` | formatting | Font family |
| `distanceFontColor` | fill | Font color |
| `direction` | enum: `High is good`, `Low is good` | Distance direction |

### `status`

| Property | Type | Meaning |
| --- | --- | --- |
| `direction` | enum: `Positive`, `Negative` | Direction |
| `goodColor` | fill | Good Color |
| `neutralColor` | fill | Neutral Color |
| `badColor` | fill | Bad Color |

### `lastDate`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `lastDateFontFamily` | formatting | Font family |
| `lastDateFontColor` | fill | Font color |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
