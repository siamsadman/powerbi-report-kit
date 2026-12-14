# What each visual accepts in a theme

Generated from Microsoft's theme schema 2.160, the version that matches Power BI Desktop 2.160 (December 2026).

Setting names are the same in a theme and in `visual.json`, so use the linked page for each visual's full list. This page lists only the differences:

- **States:** settings that need a `$id` to say which state or part they apply to.
- **Not in themes:** settings that work in `visual.json` but that the theme schema doesn't list.
- **Newer:** settings in the theme schema that the linked page doesn't have yet.

## `actionButton`

Full list: [actionButton](../visual-reference/actionButton.md)

- **States** for `fill`, `glow`, `icon`, `outline`, `shadow`, `text`: `default`, `hover`, `selected`, `disabled`, or your own id

## `bookmarkNavigator`

Full list: [bookmarkNavigator](../visual-reference/bookmarkNavigator.md)

- **States** for `accentBar`, `fill`, `glow`, `outline`, `shadow`, `text`: `default`, `hover`, `selected`, `disabled`, or your own id

## `textbox`

Full list: [textbox](../visual-reference/textbox.md)

No differences.

## `pageNavigator`

Full list: [pageNavigator](../visual-reference/pageNavigator.md)

- **States** for `accentBar`, `fill`, `glow`, `outline`, `shadow`, `text`: `default`, `hover`, `selected`, `disabled`, or your own id

## `shape`

Full list: [shape](../visual-reference/shape.md)

No differences.

## `barChart`

Full list: [barChart](../visual-reference/barChart.md)

- **Not in themes:** `error`: `errorRange`; `plotArea`: `color`, `colorTransparency`
- **Newer:** `plotArea`: `backgroundColor`, `backgroundColorTransparency`

## `columnChart`

Full list: [columnChart](../visual-reference/columnChart.md)

- **Not in themes:** `error`: `errorRange`; `plotArea`: `color`, `colorTransparency`
- **Newer:** `plotArea`: `backgroundColor`, `backgroundColorTransparency`

## `clusteredBarChart`

Full list: [clusteredBarChart](../visual-reference/clusteredBarChart.md)

- **Not in themes:** `error`: `errorRange`; `plotArea`: `color`, `colorTransparency`
- **Newer:** `plotArea`: `backgroundColor`, `backgroundColorTransparency`

## `clusteredColumnChart`

Full list: [clusteredColumnChart](../visual-reference/clusteredColumnChart.md)

- **Not in themes:** `error`: `errorRange`; `plotArea`: `color`, `colorTransparency`
- **Newer:** `plotArea`: `backgroundColor`, `backgroundColorTransparency`

## `hundredPercentStackedBarChart`

Full list: [hundredPercentStackedBarChart](../visual-reference/hundredPercentStackedBarChart.md)

- **Not in themes:** `error`: `errorRange`; `plotArea`: `color`, `colorTransparency`
- **Newer:** `plotArea`: `backgroundColor`, `backgroundColorTransparency`

## `hundredPercentStackedColumnChart`

Full list: [hundredPercentStackedColumnChart](../visual-reference/hundredPercentStackedColumnChart.md)

- **Not in themes:** `error`: `errorRange`; `plotArea`: `color`, `colorTransparency`
- **Newer:** `plotArea`: `backgroundColor`, `backgroundColorTransparency`

## `lineChart`

Full list: [lineChart](../visual-reference/lineChart.md)

- **Not in themes:** `anomalyDetection`: `explainBy`, `transform`; `error`: `errorRange`; `forecast`: `transform`; `plotArea`: `color`, `colorTransparency`; `y2Axis`: `secAxisLabel`
- **Newer:** `plotArea`: `backgroundColor`, `backgroundColorTransparency`

## `areaChart`

Full list: [areaChart](../visual-reference/areaChart.md)

- **Not in themes:** `plotArea`: `color`, `colorTransparency`; `y2Axis`: `secAxisLabel`
- **Newer:** `plotArea`: `backgroundColor`, `backgroundColorTransparency`

## `stackedAreaChart`

Full list: [stackedAreaChart](../visual-reference/stackedAreaChart.md)

- **Not in themes:** `plotArea`: `color`, `colorTransparency`; `y2Axis`: `secAxisLabel`
- **Newer:** `plotArea`: `backgroundColor`, `backgroundColorTransparency`

## `hundredPercentStackedAreaChart`

Full list: [hundredPercentStackedAreaChart](../visual-reference/hundredPercentStackedAreaChart.md)

- **Not in themes:** `plotArea`: `color`, `colorTransparency`; `y2Axis`: `secAxisLabel`
- **Newer:** `plotArea`: `backgroundColor`, `backgroundColorTransparency`

## `lineStackedColumnComboChart`

Full list: [lineStackedColumnComboChart](../visual-reference/lineStackedColumnComboChart.md)

- **Not in themes:** `error`: `errorRange`; `plotArea`: `color`, `colorTransparency`; `valueAxis`: `secAxisLabel`
- **Newer:** `plotArea`: `backgroundColor`, `backgroundColorTransparency`

## `lineClusteredColumnComboChart`

Full list: [lineClusteredColumnComboChart](../visual-reference/lineClusteredColumnComboChart.md)

- **Not in themes:** `error`: `errorRange`; `plotArea`: `color`, `colorTransparency`; `valueAxis`: `secAxisLabel`
- **Newer:** `plotArea`: `backgroundColor`, `backgroundColorTransparency`

## `ribbonChart`

Full list: [ribbonChart](../visual-reference/ribbonChart.md)

- **Not in themes:** `error`: `errorRange`; `plotArea`: `color`, `colorTransparency`
- **Newer:** `plotArea`: `backgroundColor`, `backgroundColorTransparency`

## `waterfallChart`

Full list: [waterfallChart](../visual-reference/waterfallChart.md)

- **Not in themes:** `plotArea`: `color`, `colorTransparency`
- **Newer:** `plotArea`: `backgroundColor`, `backgroundColorTransparency`

## `funnel`

Full list: [funnel](../visual-reference/funnel.md)

No differences.

## `scatterChart`

Full list: [scatterChart](../visual-reference/scatterChart.md)

- **Not in themes:** `clustering`: `transform`; `plotArea`: `color`, `colorTransparency`
- **Newer:** `plotArea`: `backgroundColor`, `backgroundColorTransparency`

## `pieChart`

Full list: [pieChart](../visual-reference/pieChart.md)

No differences.

## `donutChart`

Full list: [donutChart](../visual-reference/donutChart.md)

No differences.

## `treemap`

Full list: [treemap](../visual-reference/treemap.md)

No differences.

## `map`

Full list: [map](../visual-reference/map.md)

No differences.

## `filledMap`

Full list: [filledMap](../visual-reference/filledMap.md)

No differences.

## `shapeMap`

Full list: [shapeMap](../visual-reference/shapeMap.md)

- **Not in themes:** `shape`: `map`

## `azureMap`

Full list: [azureMap](../visual-reference/azureMap.md)

- **Not in themes:** `referenceLayer`: `additionalDatasource`

## `gauge`

Full list: [gauge](../visual-reference/gauge.md)

No differences.

## `cardVisual`

Full list: [cardVisual](../visual-reference/cardVisual.md)

- **States** for `accentBar`, `divider`, `fillCustom`, `glowCustom`, `image`, `label`, `layout`, `outline`, `padding`, `referenceLabelDetail`, `referenceLabelTitle`, `referenceLabelValue`, `shadowCustom`, `spacing`, `value`: `default`, or your own id
- **Not in themes:** `barColumnTrendVisual`: `columnColor`; `cartesianTrendVisual`: `categoryAxisSwitchAxisPosition`; `lineTrendVisual`: `lineColor`; `shapeMapTrendVisual`: `map`
- **Newer:** `cartesianTrendVisual`: `seriesColor`; `valueAxis`: `gridlineColor`, `gridlineStyle`, `gridlineThickness`

## `card`

Full list: [card](../visual-reference/card.md)

No differences.

## `multiRowCard`

Full list: [multiRowCard](../visual-reference/multiRowCard.md)

No differences.

## `kpi`

Full list: [kpi](../visual-reference/kpi.md)

No differences.

## `slicer`

Full list: [slicer](../visual-reference/slicer.md)

- **Not in themes:** `general`: `defaultValue`, `filter`, `selfFilter`

## `tableEx`

Full list: [tableEx](../visual-reference/tableEx.md)

- **Not in themes:** `clustering`: `transform`

## `pivotTable`

Full list: [pivotTable](../visual-reference/pivotTable.md)

- **States** for `subTotals`: `Row`, `Column`, or your own id

## `scriptVisual`

Full list: [scriptVisual](../visual-reference/scriptVisual.md)

No differences.

## `pythonVisual`

Full list: [pythonVisual](../visual-reference/pythonVisual.md)

No differences.

## `keyDriversVisual`

Full list: [keyDriversVisual](../visual-reference/keyDriversVisual.md)

No differences.

## `decompositionTreeVisual`

Full list: [decompositionTreeVisual](../visual-reference/decompositionTreeVisual.md)

No differences.

## `qnaVisual`

Full list: [qnaVisual](../visual-reference/qnaVisual.md)

No differences.

## `aiNarratives`

Full list: [aiNarratives](../visual-reference/aiNarratives.md)

No differences.

## `scorecard`

Full list: [scorecard](../visual-reference/scorecard.md)

No differences.

## `ganttChart`

No page in visual-reference, so here is the full list.

### `axis` (Axis)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `autoScale` | true/false | Auto-scale |
| `end` | number or text | Maximum |
| `formatDay` | text | Day format |
| `formatMonth` | text | Month format |
| `formatYear` | text | Year format |
| `gridlineAutoScale` | true/false | Scale by width |
| `gridlineColor` | colour | Color |
| `gridlineDashArray` | text | Dash array |
| `gridlineDashCap` | one of `none` (Flat), `round`, `square` | Dash cap |
| `gridlineShow` | true/false | Show |
| `gridlineStyle` | one of `solid`, `dashed`, `dotted`, `custom` | Line style |
| `gridlineThickness` | number | Width |
| `gridlineTransparency` | number | Transparency |
| `invertAxis` | true/false | Invert range |
| `position` | one of `top`, `bottom`, `both` | Axis position |
| `primaryUnit` | one of `day` (Days), `month` (Months), `year` (Years) | Primary date unit |
| `secondaryUnit` | one of `day` (Days), `month` (Months), `year` (Years), `none` | Secondary date unit |
| `shadingColor` | colour | Color |
| `shadingDays` | list of Sunday, Monday, Tuesday, Wednesday, Thursday, Friday, Saturday | Shade days |
| `shadingShow` | true/false | Shading |
| `shadingTransparency` | number | Transparency |
| `start` | number or text | Minimum |
| `zoomMax` | number |  |
| `zoomMin` | number |  |
| `zoomShow` | true/false | Zoom slider |
| `zoomShowTooltips` | true/false | Slider tooltips |

### `axisTick` (Values)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `bold` | true/false | Bold |
| `color` | colour | Text color |
| `fontFamily` | text | Font family |
| `fontSize` | number, 8 to 60 | Text size |
| `horizontalAlignment` | one of `left`, `center`, `right` | Horizontal alignment |
| `individualPadding` | true/false | Individual padding |
| `italic` | true/false | Italic |
| `padding` | whole number | Uniform padding |
| `paddingBottom` | whole number | Bottom padding |
| `paddingLeft` | whole number | Left padding |
| `paddingRight` | whole number | Right padding |
| `paddingTop` | whole number | Top padding |
| `show` | true/false | Show |
| `underline` | true/false | Underline |

### `bar` (Bars)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `borderColor` | colour | Color |
| `borderColorMatchFill` | true/false | Match fill color |
| `borderShow` | true/false | Border |
| `borderTransparency` | number | Transparency |
| `borderWidth` | number | Width |
| `color` | colour | Color |
| `cornerRadius` | whole number | Rounded corners |
| `customizeColor` | true/false | Custom color |
| `height` | number | Height |
| `show` | true/false | Show |
| `transparency` | number | Transparency |

### `columnHeaders` (Headers)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `backgroundColor` | colour | Background color |
| `backgroundTransparency` | number | Transparency |
| `bold` | true/false | Bold |
| `color` | colour | Text color |
| `customColumnWidth` | true/false | Custom widths |
| `defaultColumnWidth` | number | Default width |
| `fontFamily` | text | Font family |
| `fontSize` | number, 8 to 60 | Text size |
| `horizontalAlignment` | one of `left`, `center`, `right` | Horizontal alignment |
| `individualPadding` | true/false | Individual padding |
| `italic` | true/false | Italic |
| `padding` | whole number | Uniform padding |
| `paddingBottom` | whole number | Bottom padding |
| `paddingLeft` | whole number | Left padding |
| `paddingRight` | whole number | Right padding |
| `paddingTop` | whole number | Top padding |
| `show` | true/false | Show |
| `textWrap` | true/false | Text wrap |
| `underline` | true/false | Underline |

### `columnPanel` (Column panel)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `width` | number | Width |

### `columnTotals` (Totals)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `backgroundColor` | colour | Background color |
| `backgroundTransparency` | number | Transparency |
| `bold` | true/false | Bold |
| `color` | colour | Text color |
| `fontFamily` | text | Font family |
| `fontSize` | number, 8 to 60 | Text size |
| `horizontalAlignment` | one of `left`, `center`, `right` | Horizontal alignment |
| `individualPadding` | true/false | Individual padding |
| `italic` | true/false | Italic |
| `padding` | whole number | Uniform padding |
| `paddingBottom` | whole number | Bottom padding |
| `paddingLeft` | whole number | Left padding |
| `paddingRight` | whole number | Right padding |
| `paddingTop` | whole number | Top padding |
| `show` | true/false | Show |
| `text` | text | Total label |
| `textWrap` | true/false | Text wrap |
| `underline` | true/false | Underline |

### `columnValue` (Values)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `bold` | true/false | Bold |
| `color` | colour | Text color |
| `fontFamily` | text | Font family |
| `fontSize` | number, 8 to 60 | Text size |
| `horizontalAlignment` | one of `left`, `center`, `right` | Horizontal alignment |
| `individualPadding` | true/false | Individual padding |
| `italic` | true/false | Italic |
| `padding` | whole number | Uniform padding |
| `paddingBottom` | whole number | Bottom padding |
| `paddingLeft` | whole number | Left padding |
| `paddingRight` | whole number | Right padding |
| `paddingTop` | whole number | Top padding |
| `textWrap` | true/false | Text wrap |
| `underline` | true/false | Underline |
| `urlIcon` | true/false | URL icon |

### `columnWidth`

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `value` | number |  |

### `general` (General)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `formatString` | text |  |

### `milestone` (Milestones)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `borderColor` | colour | Color |
| `borderColorMatchFill` | true/false | Match fill color |
| `borderShow` | true/false | Border |
| `borderTransparency` | number | Transparency |
| `borderWidth` | number | Width |
| `color` | colour | Color |
| `customizeColor` | true/false | Custom color |
| `shape` | one of `circle` (●), `square` (■), `diamond` (◆), `triangle` (▲) | Type |
| `show` | true/false | Show |
| `size` | number | Size |
| `transparency` | number | Transparency |

### `progress` (Progress)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `borderColor` | colour | Color |
| `borderColorMatchFill` | true/false | Match fill color |
| `borderShow` | true/false | Border |
| `borderTransparency` | number | Transparency |
| `borderWidth` | number | Width |
| `color` | colour | Color |
| `cornerRadius` | whole number | Rounded corners |
| `customizeColor` | true/false | Custom color |
| `relativeHeight` | number | Height (% of bar) |
| `show` | true/false | Show |
| `transparency` | number | Transparency |

### `row` (Rows)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `backgroundColor` | colour | Color |
| `backgroundCustomizeColor` | true/false | Custom color |
| `backgroundShow` | true/false | Background |
| `backgroundTransparency` | number | Transparency |
| `color` | colour | Color |
| `colorByCategory` | true/false | More granular |
| `dividerAutoScale` | true/false | Scale by width |
| `dividerColor` | colour | Color |
| `dividerDashArray` | text | Dash array |
| `dividerDashCap` | one of `none` (Flat), `round`, `square` | Dash cap |
| `dividerShow` | true/false | Show |
| `dividerStyle` | one of `solid`, `dashed`, `dotted`, `custom` | Line style |
| `dividerTransparency` | number | Transparency |
| `dividerWidth` | number | Width |
| `expandCollapseIconColor` | colour | Color |
| `expandCollapseToggleType` | one of `0` (Chevron), `1` (Plus/minus), `2` (Caret) | Expand/collapse icon |
| `isCollapsed` | true/false |  |
| `steppedLayoutIndentation` | number | Stepped layout indentation |

## `rdlVisual`

Full list: [rdlVisual](../visual-reference/rdlVisual.md)

No differences.

## `advancedSlicerVisual`

Full list: [advancedSlicerVisual](../visual-reference/advancedSlicerVisual.md)

- **States** for `accentBar`, `background`, `icon`, `image`, `label`, `outline`, `padding`, `selectionIcon`, `value`: object (`actionStates-advancedSlicerVisual`)
- **Not in themes:** `general`: `filter`, `selfFilter`
- **Newer:** `label`: `formatString`

## `listSlicer`

Full list: [listSlicer](../visual-reference/listSlicer.md)

- **States** for `accentBar`, `background`, `expansionIcon`, `icon`, `image`, `label`, `outline`, `padding`, `selectionIcon`, `value`: object (`actionStates-advancedSlicerVisual`)
- **Not in themes:** `general`: `filter`, `selfFilter`
- **Newer:** `label`: `formatString`; `selectionBox`: `singleLine`

## `textSlicer`

Full list: [textSlicer](../visual-reference/textSlicer.md)

- **Not in themes:** `general`: `filter`, `selectedValues`

## `image`

Full list: [image](../visual-reference/image.md)

No differences.
