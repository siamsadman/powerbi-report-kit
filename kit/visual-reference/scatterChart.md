# `scatterChart`

## Fields (keys under `query.queryState`)

| Key | Name in Desktop | Accepts | Required | Max fields | Purpose |
| --- | --- | --- | --- | --- | --- |
| `Category` | Values | Grouping | No | 1 | A point is plotted for each value in this field |
| `Series` | Legend | Grouping | No | 1 | The categorical field to show for color |
| `X` | X Axis | GroupingOrMeasure | **Yes** | no limit listed | Values to place on the horizontal axis |
| `Y` | Y Axis | GroupingOrMeasure | **Yes** | 1 | Values to place on the vertical axis |
| `Size` | Size | Measure | No | 1 | The measure to use for relative bubble sizing |
| `Play` | Play Axis | Grouping | No | 1 |  |
| `Tooltips` | Tooltips | Measure | No | no limit listed | Add additional data fields that people can see in the tooltip when they hover on part of this visualization. |

## Formatting (keys under `visual.objects`)

### `general`

| Property | Type | Meaning |
| --- | --- | --- |
| `formatString` | formatting |  |
| `responsive` | bool | Responsive: The visual will adapt to size changes |
| `responsiveLegacy` | bool |  |
| `dataVolume` | integer | Data Volume: Adjust the data point limit for this chart |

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
| `showGradientLegend` | bool | Show |

### `categoryAxis`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `start` | unknown | Minimum: Enter a starting value (optional) |
| `end` | unknown | Maximum: Enter an ending value (optional) |
| `invertAxis` | bool | Invert range |
| `logAxisScale` | bool | Logarithmic scale |
| `roundRange` | bool | Round range: Round range limits to the nearest multiple. |
| `axisType` | enum: `Scalar`, `Categorical` | Type |
| `preferredCategoryWidth` | numeric | Minimum category width |
| `initialScrollPosition` | enum: `start`, `end` | Initial scroll position: Anchor the initial scroll to the beginning or end of the category axis. Choosing End shows the last categories first. Categories in view keep their normal left-to-right order. |
| `maxMarginFactor` | integer | Maximum size: The maximum percent of the visual allowed for the axis |
| `innerPadding` | integer | Space between categories: Space between categories (inner padding) as a percentage of the total category width/height. |
| `outerPadding` | integer | Outer padding: Space at chart edges (outer padding) as a percentage of the total category width/height. |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `labelColor` | fill | Color |
| `labelDisplayUnits` | formatting | Display units: Select the units (millions, billions, etc.) |
| `labelPrecision` | integer | Value decimal places: Select the number of decimal places to display for the values |
| `showAxisTitle` | bool | Title: Title for the X-axis |
| `titleText` | text | Axis title |
| `axisStyle` | enum: `showTitleOnly`, `showUnitOnly`, `showBoth` | Style |
| `titleFontFamily` | formatting | Font family |
| `titleFontSize` | formatting | Title text size |
| `titleBold` | bool | Bold |
| `titleItalic` | bool | Italic |
| `titleUnderline` | bool | Underline |
| `titleColor` | fill | Title color |
| `gridlineShow` | bool | Show |
| `gridlineThickness` | numeric | Width |
| `gridlineColor` | fill | Color |
| `gridlineTransparency` | numeric | Transparency |
| `gridlineStyle` | enum: `solid`, `dashed`, `dotted`, `custom` | Line style |
| `gridlineAutoScale` | bool | Scale by width: Automatically adjust the spacing between dashes and dots based on line width. |
| `gridlineDashArray` | formatting | Dash array: Space-separated values for dash and gap lengths in pixels, repeating in sequence. |
| `gridlineDashCap` | enum: `none`, `round`, `square` | Dash cap |
| `treatNullsAsZero` | bool | Show blank values: Visualize blank values in your data as zeroes |

### `valueAxis`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `start` | unknown | Minimum: Enter a starting value (optional) |
| `end` | unknown | Maximum: Enter an ending value (optional) |
| `invertAxis` | bool | Invert range |
| `logAxisScale` | bool | Logarithmic scale |
| `roundRange` | bool | Round range: Round range limits to the nearest multiple. |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `labelColor` | fill | Color |
| `labelDisplayUnits` | formatting | Display units: Select the units (millions, billions, etc.) |
| `labelPrecision` | integer | Value decimal places: Select the number of decimal places to display for the values |
| `showAxisTitle` | bool | Title: Title for the Y-axis |
| `titleText` | text | Axis title |
| `axisStyle` | enum: `showTitleOnly`, `showUnitOnly`, `showBoth` | Style |
| `titleFontFamily` | formatting | Font family |
| `titleFontSize` | formatting | Title text size |
| `titleBold` | bool | Bold |
| `titleItalic` | bool | Italic |
| `titleUnderline` | bool | Underline |
| `titleColor` | fill | Title color |
| `gridlineShow` | bool | Show |
| `gridlineThickness` | numeric | Width |
| `gridlineColor` | fill | Color |
| `gridlineTransparency` | numeric | Transparency |
| `gridlineStyle` | enum: `solid`, `dashed`, `dotted`, `custom` | Line style |
| `gridlineAutoScale` | bool | Scale by width: Automatically adjust the spacing between dashes and dots based on line width. |
| `gridlineDashArray` | formatting | Dash array: Space-separated values for dash and gap lengths in pixels, repeating in sequence. |
| `gridlineDashCap` | enum: `none`, `round`, `square` | Dash cap |
| `treatNullsAsZero` | bool | Show blank values: Visualize blank values in your data as zeroes |
| `switchAxisPosition` | bool | Switch axis position |

### `zoom`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `showOnCategoryAxis` | bool | X axis |
| `categoryMin` | numeric |  |
| `categoryMax` | numeric |  |
| `categorySize` | numeric |  |
| `showOnValueAxis` | bool | Y axis |
| `valueMin` | numeric |  |
| `valueMax` | numeric |  |
| `valueSize` | numeric |  |
| `showLabels` | bool | Slider labels |
| `showTooltip` | bool | Slider tooltips |

### `dataPoint`

| Property | Type | Meaning |
| --- | --- | --- |
| `defaultColor` | fill | Default color |
| `showAllDataPoints` | bool | Show all |
| `fill` | fill | Default color |
| `fillRule` | unknown | Color saturation |

### `markers`

| Property | Type | Meaning |
| --- | --- | --- |
| `transparency` | numeric | Transparency |
| `rotation` | numeric | Rotation |
| `borderShow` | bool | Border |
| `borderWidth` | numeric | Width |
| `borderColorMatchFill` | bool | Match fill color: Match the border color to the main shape color. |
| `borderColor` | fill | Color |
| `borderTransparency` | numeric | Transparency |

### `bubbles`

| Property | Type | Meaning |
| --- | --- | --- |
| `bubbleSize` | integer | Size multiplier |
| `markerRangeType` | enum: `magnitude`, `dataRange`, `auto` | Range scaling |
| `preventOverflow` | bool | Auto-fit markers: Adjusts the plot area so markers near edges aren't cut off |
| `markerShape` | enum: `circle`, `square`, `diamond`, `triangle`, `x`, `shortDash`, `longDash`, `plus` | Type |
| `showSeries` | bool | Customize series |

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
| `enableBackground` | bool | Show background |
| `backgroundColor` | fill | Color: Background color |
| `backgroundTransparency` | numeric | Transparency: Background color transparency |

### `trend`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `width` | numeric | Width |
| `lineColor` | fill | Color |
| `transparency` | numeric | Transparency |
| `style` | enum: `solid`, `dashed`, `dotted`, `custom` | Line style |
| `autoScale` | bool | Scale by width: Automatically adjust the spacing between dashes and dots based on line width. |
| `dashArray` | formatting | Dash array: Space-separated values for dash and gap lengths in pixels, repeating in sequence. |
| `dashCap` | enum: `none`, `round`, `square` | Dash cap |
| `displayName` | text | Name: Set trend line name |
| `combineSeries` | bool | Combine series: Show one trend line per series or combine |

### `xAxisReferenceLine`

| Property | Type | Meaning |
| --- | --- | --- |
| `displayName` | text | Name: Set reference line name |
| `value` | numeric | Value: Set reference line numeric value |
| `position` | enum: `back`, `front` | Position: Arrange relative to chart data points |
| `show` | bool | Show |
| `width` | numeric | Width |
| `lineColor` | fill | Color |
| `transparency` | numeric | Transparency |
| `style` | enum: `solid`, `dashed`, `dotted`, `custom` | Line style |
| `autoScale` | bool | Scale by width: Automatically adjust the spacing between dashes and dots based on line width. |
| `dashArray` | formatting | Dash array: Space-separated values for dash and gap lengths in pixels, repeating in sequence. |
| `dashCap` | enum: `none`, `round`, `square` | Dash cap |
| `dataLabelShow` | bool | Data label: Display a data label for the reference line |
| `dataLabelText` | enum: `Value`, `Name`, `ValueAndName` | Text: Text shown in the label |
| `dataLabelColor` | fill | Color: Set the reference line data label color |
| `dataLabelDecimalPoints` | numeric | Value decimal places |
| `dataLabelHorizontalPosition` | enum: `left`, `right` | Horizontal position: Set the horizontal position for the reference line data label |
| `dataLabelVerticalPosition` | enum: `above`, `under` | Vertical position: Set the vertical position for the reference line data label |
| `dataLabelDisplayUnits` | formatting | Display units: Select the units (millions, billions, etc.) |
| `shadeShow` | bool | Show |
| `shadeRegion` | enum: `before`, `after`, `none` | Shade region |
| `shadeColor` | fill | Shade color |
| `shadeColorMatchStroke` | bool | Match line color: Match the legend icon color to the color of the line, not the marker |
| `shadeTransparency` | numeric | Shade transparency |

### `y1AxisReferenceLine`

| Property | Type | Meaning |
| --- | --- | --- |
| `displayName` | text | Name: Set reference line name |
| `value` | numeric | Value: Set reference line numeric value |
| `position` | enum: `back`, `front` | Position: Arrange relative to chart data points |
| `show` | bool | Show |
| `width` | numeric | Width |
| `lineColor` | fill | Color |
| `transparency` | numeric | Transparency |
| `style` | enum: `solid`, `dashed`, `dotted`, `custom` | Line style |
| `autoScale` | bool | Scale by width: Automatically adjust the spacing between dashes and dots based on line width. |
| `dashArray` | formatting | Dash array: Space-separated values for dash and gap lengths in pixels, repeating in sequence. |
| `dashCap` | enum: `none`, `round`, `square` | Dash cap |
| `dataLabelShow` | bool | Data label: Display a data label for the reference line |
| `dataLabelText` | enum: `Value`, `Name`, `ValueAndName` | Text: Text shown in the label |
| `dataLabelColor` | fill | Color: Set the reference line data label color |
| `dataLabelDecimalPoints` | numeric | Value decimal places |
| `dataLabelHorizontalPosition` | enum: `left`, `right` | Horizontal position: Set the horizontal position for the reference line data label |
| `dataLabelVerticalPosition` | enum: `above`, `under` | Vertical position: Set the vertical position for the reference line data label |
| `dataLabelDisplayUnits` | formatting | Display units: Select the units (millions, billions, etc.) |
| `shadeShow` | bool | Show |
| `shadeRegion` | enum: `before`, `after`, `none` | Shade region |
| `shadeColor` | fill | Shade color |
| `shadeColorMatchStroke` | bool | Match line color: Match the legend icon color to the color of the line, not the marker |
| `shadeTransparency` | numeric | Shade transparency |

### `referenceLine`

| Property | Type | Meaning |
| --- | --- | --- |
| `displayName` | text | Name: Set reference line name |
| `value` | numeric | Value: Set reference line numeric value |
| `position` | enum: `back`, `front` | Position: Arrange relative to chart data points |
| `show` | bool | Show |
| `width` | numeric | Width |
| `lineColor` | fill | Color |
| `transparency` | numeric | Transparency |
| `style` | enum: `solid`, `dashed`, `dotted`, `custom` | Line style |
| `autoScale` | bool | Scale by width: Automatically adjust the spacing between dashes and dots based on line width. |
| `dashArray` | formatting | Dash array: Space-separated values for dash and gap lengths in pixels, repeating in sequence. |
| `dashCap` | enum: `none`, `round`, `square` | Dash cap |
| `dataLabelShow` | bool | Data label: Display a data label for the reference line |
| `dataLabelText` | enum: `Value`, `Name`, `ValueAndName` | Text: Text shown in the label |
| `dataLabelColor` | fill | Color: Set the reference line data label color |
| `dataLabelDecimalPoints` | numeric | Value decimal places |
| `dataLabelHorizontalPosition` | enum: `left`, `right` | Horizontal position: Set the horizontal position for the reference line data label |
| `dataLabelVerticalPosition` | enum: `above`, `under` | Vertical position: Set the vertical position for the reference line data label |
| `dataLabelDisplayUnits` | formatting | Display units: Select the units (millions, billions, etc.) |
| `shadeShow` | bool | Show |
| `shadeRegion` | enum: `before`, `after`, `none` | Shade region |
| `shadeColor` | fill | Shade color |
| `shadeColorMatchStroke` | bool | Match line color: Match the legend icon color to the color of the line, not the marker |
| `shadeTransparency` | numeric | Shade transparency |

### `colorBorder`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |

### `fillPoint`

| Property | Type | Meaning |
| --- | --- | --- |
| `style` | enum: `Fill only`, `Border only` | Style |

### `colorByCategory`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |

### `currentFrameIndex`

| Property | Type | Meaning |
| --- | --- | --- |
| `index` | numeric |  |

### `clustering`

| Property | Type | Meaning |
| --- | --- | --- |
| `transform` | unknown |  |

### `plotAreaShading`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `displayName` | text | Name |
| `upperShadingColor` | fill | Upper shading: Shading color of the upper region |
| `lowerShadingColor` | fill | Lower shading: Shading color of the lower region |
| `transparency` | numeric | Transparency: Background color transparency |

### `ratioLine`

| Property | Type | Meaning |
| --- | --- | --- |
| `displayName` | text | Name |
| `show` | bool | Show |
| `width` | numeric | Width |
| `lineColor` | fill | Color |
| `transparency` | numeric | Transparency |
| `style` | enum: `solid`, `dashed`, `dotted`, `custom` | Line style |
| `autoScale` | bool | Scale by width: Automatically adjust the spacing between dashes and dots based on line width. |
| `dashArray` | formatting | Dash array: Space-separated values for dash and gap lengths in pixels, repeating in sequence. |
| `dashCap` | enum: `none`, `round`, `square` | Dash cap |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
