# `lineChart`

## Fields (keys under `query.queryState`)

| Key | Name in Desktop | Accepts | Required | Max fields | Purpose |
| --- | --- | --- | --- | --- | --- |
| `Category` | X-axis | Grouping | **Yes** | no limit listed | Fields to place on the horizontal or vertical axis |
| `Series` | Legend | Grouping | No | 1 | The categorical field to show for color |
| `Y` | Y-axis | Measure | **Yes** | no limit listed | The numeric amounts to plot |
| `Y2` | Secondary y-axis | Measure | No | no limit listed | The numeric amounts to plot |
| `Rows` | Small multiples | Grouping | No | no limit listed | Split your visual into multiple, smaller visuals based on your selected fields |
| `Tooltips` | Tooltips | Measure | No | no limit listed | Add additional data fields that people can see in the tooltip when they hover on part of this visualization. |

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
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `labelColor` | fill | Color |
| `legendMarkerRendering` | enum: `markerCircleDefault`, `markerOnly`, `lineOnly`, `lineAndMarker` | Style: Select the style for the legend |
| `matchLineColor` | bool | Match line color: Match the legend icon color to the color of the line, not the marker |

### `subheader`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `fontColor` | fill | Font color |
| `alignment` | formatting | Alignment: Alignment position for the title |
| `position` | enum: `top`, `bottom` | Position |
| `titleWrap` | bool | Word wrap |

### `smallMultiplesLayout`

| Property | Type | Meaning |
| --- | --- | --- |
| `layoutType` | enum: `auto`, `custom` | Grid layout |
| `rowCount` | integer | Rows |
| `columnCount` | integer | Columns |
| `backgroundColor` | fill | Background color: Background color for each small multiple |
| `backgroundTransparency` | numeric | Background transparency: Background color transparency |
| `gridLineType` | enum: `all`, `inner`, `innerHorizontal`, `innerVertical` | Gridlines: Gridlines to delineate the small multiple visuals |
| `gridLineShow` | bool | Show |
| `gridLineWidth` | numeric | Width |
| `gridLineColor` | fill | Color |
| `gridLineTransparency` | numeric | Transparency |
| `gridLineStyle` | enum: `solid`, `dashed`, `dotted` | Line style |
| `gridPadding` | numeric | Grid padding |
| `advancedPaddingOptions` | bool | Advanced padding options |
| `columnPaddingInner` | numeric | Inner column padding |
| `columnPaddingOuter` | numeric | Outer column padding |
| `rowPaddingInner` | numeric | Inner row padding |
| `rowPaddingOuter` | numeric | Outer row padding |

### `categoryAxis`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `axisType` | enum: `Scalar`, `Categorical` | Type |
| `preferredCategoryWidth` | numeric | Minimum category width |
| `initialScrollPosition` | enum: `start`, `end` | Initial scroll position: Anchor the initial scroll to the beginning or end of the category axis. Choosing End shows the last categories first. Categories in view keep their normal left-to-right order. |
| `maxMarginFactor` | integer | Maximum size: The maximum percent of the visual allowed for the axis |
| `outerPadding` | integer | Outer padding: Space at chart edges (outer padding) as a percentage of the total category width/height. |
| `concatenateLabels` | bool | Concatenate labels: Always concatenate levels of the hierarchy instead of drawing the hierarchy |
| `autoExpand` | bool | Auto expand: Automatically expands when you add a field |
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

### `valueAxis`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `start` | unknown | Minimum: Enter a starting value (optional) |
| `end` | unknown | Maximum: Enter an ending value (optional) |
| `invertAxis` | bool | Invert range |
| `logAxisScale` | bool | Logarithmic scale |
| `roundRange` | bool | Round range: Round range limits to the nearest multiple. |
| `sharedAxis` | bool | Shared y-axis |
| `scaleToFit` | bool | Scale to fit |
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
| `switchAxisPosition` | bool | Switch axis position |

### `y2Axis`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `secLogAxisScale` | bool | Logarithmic scale |
| `secAxisLabel` | unknown | Y-Axis (Line) |
| `secStart` | numeric | Minimum: Enter a starting value (optional) |
| `secEnd` | numeric | Maximum: Enter an ending value (optional) |
| `secShowAxisTitle` | bool | Title: Title for the Y-axis |
| `secAxisStyle` | enum: `showTitleOnly`, `showUnitOnly`, `showBoth` | Style |
| `secRoundRange` | bool | Round range: Round range limits to the nearest multiple. |
| `secLabelColor` | fill | Color |
| `secFontFamily` | formatting | Font family |
| `secFontSize` | formatting | Text size |
| `secBold` | bool | Bold |
| `secItalic` | bool | Italic |
| `secUnderline` | bool | Underline |
| `secLabelDisplayUnits` | formatting | Display units: Select the units (millions, billions, etc.) |
| `secLabelPrecision` | integer | Value decimal places: Select the number of decimal places to display for the values |
| `secTitleColor` | fill | Title color |
| `secTitleFontFamily` | formatting | Font family |
| `secTitleFontSize` | formatting | Title text size |
| `secTitleBold` | bool | Bold |
| `secTitleItalic` | bool | Italic |
| `secTitleUnderline` | bool | Underline |
| `secTitleText` | text | Axis title |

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
| `showOnValueSecAxis` | bool | Secondary Y axis |
| `valueSecMin` | numeric |  |
| `valueSecMax` | numeric |  |
| `valueSecSize` | numeric |  |

### `dataPoint`

| Property | Type | Meaning |
| --- | --- | --- |
| `transparency` | numeric | Area transparency |
| `defaultColor` | fill | Default color |
| `fill` | fill | Color |
| `showAllDataPoints` | bool | Show all |

### `layout`

No properties listed.

### `labels`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `showByDefault` | bool |  |
| `showSeries` | bool | Show |
| `showAll` | bool | Customize series |
| `labelPosition` | enum: `Auto`, `InsideEnd`, `OutsideEnd`, `InsideCenter`, `InsideBase`, `Above`, `Under` | Position |
| `labelDensity` | integer | Label density |
| `optimizeLabelDisplay` | bool | Optimize label display |
| `labelContainerMaxWidth` | numeric | Maximum width |
| `maximumOffset` | numeric | Maximum offset |
| `minimumOffset` | numeric | Minimum offset |
| `enableBackground` | bool | Show background |
| `backgroundColor` | fill | Color: Background color |
| `backgroundTransparency` | numeric | Transparency: Background color transparency |
| `showDynamicLabels` | bool | Custom label |
| `dynamicLabelValue` | unknown | Field |
| `dynamicLabelTitle` | unknown | Field |
| `dynamicLabelDetail` | unknown | Field |
| `valueFormatString` | formatting |  |
| `titleFormatString` | formatting |  |
| `detailFormatString` | formatting |  |
| `enableValueDataLabel` | bool |  |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `color` | fill | Color: Select color for data labels |
| `transparency` | numeric | Transparency |
| `labelDisplayUnits` | enum: `0`, `1`, `1000`, `1000000`, `1000000000`, `1000000000000`, `-1` | Display units: Select the units (millions, billions, etc.) |
| `valueCustomFormatString` | text | Format code: Enter a custom number format for your callout. |
| `labelPrecision` | integer | Value decimal places: Select the number of decimal places to display for the values |
| `showBlankAs` | text | Show blank as |
| `enableTitleDataLabel` | bool |  |
| `titleContentType` | enum: `Series name`, `Custom` | Content |
| `titleFontFamily` | formatting | Font family |
| `titleFontSize` | formatting | Text size |
| `titleBold` | bool | Bold |
| `titleItalic` | bool | Italic |
| `titleUnderline` | bool | Underline |
| `titleColor` | fill | Color: Select color for data labels |
| `titleTransparency` | numeric | Transparency |
| `titleLabelDisplayUnits` | enum: `0`, `1`, `1000`, `1000000`, `1000000000`, `1000000000000`, `-1` | Display units: Select the units (millions, billions, etc.) |
| `titleCustomFormatString` | text | Format code: Enter a custom number format for your callout. |
| `titleLabelPrecision` | integer | Value decimal places: Select the number of decimal places to display for the values |
| `titleShowBlankAs` | text | Show blank as |
| `enableDetailDataLabel` | bool |  |
| `detailContentType` | enum: `Percent of total`, `Custom` | Content |
| `detailFontFamily` | formatting | Font family |
| `detailFontSize` | formatting | Text size |
| `detailBold` | bool | Bold |
| `detailItalic` | bool | Italic |
| `detailUnderline` | bool | Underline |
| `detailColor` | fill | Color: Select color for data labels |
| `detailTransparency` | numeric | Transparency |
| `detailLabelDisplayUnits` | enum: `0`, `1`, `1000`, `1000000`, `1000000000`, `1000000000000`, `-1` | Display units: Select the units (millions, billions, etc.) |
| `detailCustomFormatString` | text | Format code: Enter a custom number format for your callout. |
| `detailLabelPrecision` | integer | Value decimal places: Select the number of decimal places to display for the values |
| `detailShowBlankAs` | text | Show blank as |
| `labelContentLayout` | enum: `MultiLine`, `SingleLine` | Layout |
| `horizontalAlignment` | formatting | Horizontal alignment |
| `leaderLines` | bool | Show |
| `leaderLineWidth` | numeric | Width |
| `leaderLineColor` | fill | Color |
| `leaderLineTransparency` | numeric | Transparency |
| `leaderLinePattern` | enum: `solid`, `dashed`, `dotted`, `custom` | Line style |
| `leaderLineAutoScale` | bool | Scale by width: Automatically adjust the spacing between dashes and dots based on line width. |
| `leaderLineDashArray` | formatting | Dash array: Space-separated values for dash and gap lengths in pixels, repeating in sequence. |
| `leaderLineDashCap` | enum: `none`, `round`, `square` | Dash cap |

### `seriesLabels`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show for this series |
| `showByDefault` | bool |  |
| `seriesColor` | fill | Color |
| `seriesMatchColor` | bool | Match series color |
| `seriesTransparency` | numeric | Transparency |
| `seriesPosition` | enum: `Left`, `Right` | Position |
| `enableBackground` | bool | Show background |
| `backgroundColor` | fill | Color: Background color |
| `backgroundTransparency` | numeric | Transparency: Background color transparency |
| `backgroundMatchColor` | bool | Match series color |
| `showAll` | bool | Customize series |
| `textSize` | formatting | Series font size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `seriesFontFamily` | formatting | Series font family |
| `seriesWordWrap` | bool | Word wrap |
| `seriesMaximumWidth` | integer | Width |
| `maximumOffset` | numeric | Maximum offset |
| `leaderLines` | bool | Show |
| `leaderLineWidth` | numeric | Width |
| `leaderLineColor` | fill | Color |
| `leaderLineTransparency` | numeric | Transparency |
| `leaderLinePattern` | enum: `solid`, `dashed`, `dotted`, `custom` | Line style |
| `leaderLineAutoScale` | bool | Scale by width: Automatically adjust the spacing between dashes and dots based on line width. |
| `leaderLineDashArray` | formatting | Dash array: Space-separated values for dash and gap lengths in pixels, repeating in sequence. |
| `leaderLineDashCap` | enum: `none`, `round`, `square` | Dash cap |

### `lineStyles`

| Property | Type | Meaning |
| --- | --- | --- |
| `strokeShow` | bool | Show |
| `strokeWidth` | numeric | Width |
| `strokeColor` | fill | Color |
| `strokeTransparency` | numeric | Transparency |
| `lineStyle` | enum: `solid`, `dashed`, `dotted`, `custom` | Line style |
| `strokeAutoScale` | bool | Scale by width: Automatically adjust the spacing between dashes and dots based on line width. |
| `strokeDashArray` | formatting | Dash array: Space-separated values for dash and gap lengths in pixels, repeating in sequence. |
| `strokeDashCap` | enum: `none`, `round`, `square` | Dash cap |
| `strokeLineJoin` | enum: `miter`, `round`, `bevel` | Join type |
| `showMarker` | bool | Show |
| `markerShape` | enum: `circle`, `square`, `diamond`, `triangle`, `x`, `shortDash`, `longDash`, `plus` | Type |
| `markerSize` | numeric | Size |
| `markerColor` | fill | Color |
| `showMarkerByDefault` | bool |  |
| `showSeries` | bool | Customize series |
| `lineChartType` | enum: `linear`, `smooth`, `step` | Interpolation type: Set interpolation type between line data points. |
| `interpolationStep` | enum: `before`, `center`, `after` | Step position |
| `interpolationSmooth` | enum: `monotoneX`, `cardinal` | Smooth type |
| `interpolationSmoothParam` | numeric | Tension |
| `areaShow` | bool | Shade area |
| `areaColor` | fill | Color |
| `areaMatchStrokeColor` | bool | Match line color: Match the legend icon color to the color of the line, not the marker |
| `segmentAlignment` | enum: `left`, `center`, `right` | Segment type |
| `segmentGradient` | bool | Gradient |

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
| `useHighlightValues` | bool | Use highlight values: Use highlight values to calculate trend line |

### `scalarKey`

| Property | Type | Meaning |
| --- | --- | --- |
| `min` | unknown |  |

### `xAxisReferenceLine`

| Property | Type | Meaning |
| --- | --- | --- |
| `displayName` | text | Name: Set reference line name |
| `value` | unknown | Value: Set reference line numeric or date time value according to x-axis type |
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

### `error`

| Property | Type | Meaning |
| --- | --- | --- |
| `enabled` | bool | Enabled |
| `errorRange` | unknown | Options |
| `barShow` | bool | Show |
| `barMatchSeriesColor` | bool | Match series color |
| `barColor` | fill | Bar color |
| `barWidth` | numeric | Width |
| `barBorderColor` | fill | Border color |
| `barBorderSize` | integer | Border size |
| `shadeShow` | bool | Show |
| `shadeBandStyle` | enum: `fill`, `line`, `fillLine` | Style |
| `shadeColor` | fill | Band color |
| `shadeMatchSeriesColor` | bool | Match series color |
| `shadeTransparency` | numeric | Transparency: Background color transparency |
| `markerShape` | enum: `circle`, `square`, `diamond`, `triangle`, `x`, `shortDash`, `longDash`, `plus`, `none` | Marker shape |
| `showMarkerByDefault` | bool |  |
| `markerShow` | bool | Show |
| `markerSize` | numeric | Size |
| `labelShow` | bool | Show |
| `labelFontFamily` | formatting | Font family |
| `labelFontSize` | formatting | Text size |
| `labelBold` | bool | Bold |
| `labelItalic` | bool | Italic |
| `labelUnderline` | bool | Underline |
| `labelColor` | fill | Color |
| `labelMatchSeriesColor` | bool | Match series color |
| `labelFormat` | enum: `absolute`, `relativeNumeric`, `relativePercentage`, `range` | Label format |
| `labelBackground` | bool | Show background |
| `labelBackgroundColor` | fill | Background color |
| `labelBackgroundTransparency` | numeric | Transparency: Background color transparency |
| `tooltipShow` | bool | Show in tooltip |
| `tooltipFormat` | enum: `absolute`, `relativeNumeric`, `relativePercentage`, `range` | Label format |

### `forecast`

| Property | Type | Meaning |
| --- | --- | --- |
| `displayName` | text | Name: Set forecast name |
| `show` | bool | Show |
| `width` | numeric | Width |
| `lineColor` | fill | Color |
| `strokeTransparency` | numeric | Transparency |
| `style` | enum: `solid`, `dashed`, `dotted`, `custom` | Line style |
| `autoScale` | bool | Scale by width: Automatically adjust the spacing between dashes and dots based on line width. |
| `dashArray` | formatting | Dash array: Space-separated values for dash and gap lengths in pixels, repeating in sequence. |
| `dashCap` | enum: `none`, `round`, `square` | Dash cap |
| `bandLineShow` | bool | Show |
| `bandLineWidth` | numeric | Width |
| `bandLineColor` | fill | Color |
| `bandLineMatchColor` | bool | Match line color: Match the legend icon color to the color of the line, not the marker |
| `bandLineTransparency` | numeric | Transparency |
| `bandLinePattern` | enum: `solid`, `dashed`, `dotted`, `custom` | Line style |
| `bandLineAutoScale` | bool | Scale by width: Automatically adjust the spacing between dashes and dots based on line width. |
| `bandLineDashArray` | formatting | Dash array: Space-separated values for dash and gap lengths in pixels, repeating in sequence. |
| `bandLineDashCap` | enum: `none`, `round`, `square` | Dash cap |
| `bandAreaShow` | bool | Show |
| `bandAreaMatchColor` | bool | Match line color: Match the legend icon color to the color of the line, not the marker |
| `bandAreaColor` | fill | Color |
| `bandAreaTransparency` | numeric | Transparency |
| `matchSeriesInterpolation` | bool | Match series interpolation |
| `interpolation` | enum: `linear`, `smooth`, `step` | Interpolation type: Set interpolation type between line data points. |
| `interpolationStep` | enum: `before`, `center`, `after` | Step position |
| `interpolationSmooth` | enum: `monotoneX`, `cardinal` | Smooth type |
| `interpolationSmoothParam` | numeric | Tension |
| `transform` | unknown |  |

### `filters`

| Property | Type | Meaning |
| --- | --- | --- |
| `filteredToUniqueValue` | bool |  |

### `annotationTemplate`

| Property | Type | Meaning |
| --- | --- | --- |
| `callout` | unknown |  |

### `anomalyDetection`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `displayName` | text | Name: Set anomaly name |
| `markerShow` | bool | Show |
| `markerShape` | enum: `circle`, `square`, `diamond`, `triangle`, `droplet` | Type: Choose the shape used to point out the anomalies on the visual. |
| `markerShapeSize` | numeric | Size |
| `markerColor` | fill | Color |
| `markerTransparency` | numeric | Transparency |
| `markerRotation` | numeric | Rotation |
| `markerBorderShow` | bool | Show |
| `markerBorderWidth` | numeric | Width |
| `markerBorderColor` | fill | Color |
| `markerBorderColorMatchFill` | bool | Match line color: Match the legend icon color to the color of the line, not the marker |
| `markerBorderTransparency` | numeric | Transparency |
| `confidenceBandShow` | bool | Show |
| `confidenceBandStyle` | enum: `fill`, `line`, `none` | Style: Choose the style for the range of normal values. Any value outside of the range will be considered an anomaly. |
| `transparency` | numeric | Transparency |
| `confidenceBandColor` | fill | Color |
| `CategoryValue` | unknown |  |
| `Value` | numeric |  |
| `ExpectedValue` | numeric |  |
| `ExpectedLow` | numeric |  |
| `ExpectedHigh` | numeric |  |
| `BatchStart` | unknown |  |
| `BatchEnd` | unknown |  |
| `transform` | unknown |  |
| `explainBy` | unknown |  |
| `isAnomalyHighlighted` | bool |  |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
