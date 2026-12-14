# `decompositionTreeVisual`

## Fields (keys under `query.queryState`)

| Key | Name in Desktop | Accepts | Required | Max fields | Purpose |
| --- | --- | --- | --- | --- | --- |
| `Analyze` | Analyze | Measure | **Yes** | 1 | A metric you want to break down. |
| `ExplainBy` | Explain by | Grouping | No | no limit listed | Fields you want to break down your 'Analyze' metric by. |
| `Tooltips` | Tooltips | Measure | No | no limit listed | Add additional data fields that people can see in the tooltip when they hover on part of this visualization. |

## Formatting (keys under `visual.objects`)

### `general`

| Property | Type | Meaning |
| --- | --- | --- |
| `formatString` | formatting |  |

### `analysis`

| Property | Type | Meaning |
| --- | --- | --- |
| `aiEnabled` | bool | Enable AI splits: Show AI options when choosing a column to drill down into |
| `aiMode` | enum: `absolute`, `relative` | Analysis type: Choose whether AI splits find absolute high/low values or the ones that stand out the most |

### `tree`

| Property | Type | Meaning |
| --- | --- | --- |
| `density` | enum: `dense`, `default`, `sparse` | Density: Choose how tightly to cluster the data bars |
| `accentColor` | fill | Selected line: Primary accent color of the analysis visual |
| `connectorDefaultColor` | fill | Unselected line: Color for the deselected lines |
| `connectorType` | enum: `curve`, `round` | Style: Shape of the lines connecting the data bars |
| `responsiveLayout` | bool | Responsive: The visual will adapt to size changes |
| `effectiveBarsPerLevel` | integer |  |
| `barsPerLevel` | integer | Max bars shown: Maximum number of data bars shown per level before scrolling |
| `defaultClickAction` | enum: `select`, `toggle` | Default action: Choose whether clicking on an intermediate node in the selected path results in filtering or collapsing the tree |

### `dataBars`

| Property | Type | Meaning |
| --- | --- | --- |
| `positiveBarColor` | fill | Positive bar: Color of data bars with positive values |
| `negativeBarColor` | fill | Negative bar: Color of data bars with negative values |
| `dataBarBackgroundColor` | fill | Bar background: Color of the unoccupied area of the bar |
| `dataBarColor` | fill | Data bar color: Format data bars with color based on a value. |
| `dataBarWidthPercent` | integer | Size |
| `dataBarScalingType` | enum: `topNode`, `parentNode`, `levelMaximum` | Scale to: Choose how to scale the contents of the data bar |
| `axisStart` | unknown | Minimum: Enter a starting value (optional) |
| `axisEnd` | unknown | Maximum: Enter an ending value (optional) |

### `categoryLabels`

| Property | Type | Meaning |
| --- | --- | --- |
| `categoryLabelFontFamily` | formatting | Font family |
| `categoryLabelFontSize` | formatting | Text size |
| `categoryLabelBold` | bool | Bold |
| `categoryLabelItalic` | bool | Italic |
| `categoryLabelUnderline` | bool | Underline |
| `categoryLabelFontColor` | fill | Font color |

### `dataLabels`

| Property | Type | Meaning |
| --- | --- | --- |
| `dataLabelFontFamily` | formatting | Font family |
| `dataLabelFontSize` | formatting | Text size |
| `dataLabelBold` | bool | Bold |
| `dataLabelItalic` | bool | Italic |
| `dataLabelUnderline` | bool | Underline |
| `dataLabelFontColor` | fill | Font color |
| `dataLabelDisplayUnits` | formatting | Display units: Select the units (millions, billions, etc.) |
| `dataLabelPrecision` | integer | Value decimal places: Select the number of decimal places to display for the values |

### `levelHeader`

| Property | Type | Meaning |
| --- | --- | --- |
| `levelHeaderBackgroundColor` | fill | Color: The background color for the group |
| `levelTitleFontFamily` | formatting | Title font family |
| `levelTitleFontSize` | formatting | Title font size |
| `levelTitleBold` | bool | Bold |
| `levelTitleItalic` | bool | Italic |
| `levelTitleUnderline` | bool | Underline |
| `levelTitleFontColor` | fill | Color |
| `showSubtitles` | bool | Show subtitles |
| `levelSubtitleFontFamily` | formatting | Subtitle font family |
| `levelSubtitleFontSize` | formatting | Subtitle font size |
| `levelSubtitleBold` | bool | Bold |
| `levelSubtitleItalic` | bool | Italic |
| `levelSubtitleUnderline` | bool | Underline |
| `levelSubtitleFontColor` | fill | Color |

### `insights`

| Property | Type | Meaning |
| --- | --- | --- |
| `isAINode` | bool |  |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
