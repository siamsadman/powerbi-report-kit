# `clusteredColumnChart`

## Fields (keys under `query.queryState`)

| Key | Name in Desktop | Accepts | Required | Max fields | Purpose |
| --- | --- | --- | --- | --- | --- |
| `Category` | X-axis | Grouping | **Yes** | no limit listed | Fields to place on the horizontal or vertical axis |
| `Series` | Legend | Grouping | No | 1 | The categorical field to show for color |
| `Y` | Y-axis | Measure | **Yes** | no limit listed | The numeric amounts to plot |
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
| `showGradientLegend` | bool | Show |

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
| `innerPadding` | integer | Space between categories: Space between categories (inner padding) as a percentage of the total category width/height. |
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
| `switchAxisPosition` | bool | Switch axis position |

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
| `fill` | fill | Color |
| `fillRule` | unknown | Color saturation |
| `fillTransparency` | numeric | Transparency |
| `borderShow` | bool | Border |
| `borderSize` | numeric | Width |
| `borderColorMatchFill` | bool | Match fill color: Match the border color to the main shape color. |
| `borderColor` | fill | Color |
| `borderTransparency` | numeric | Transparency |

### `layout`

| Property | Type | Meaning |
| --- | --- | --- |
| `seriesOrderReversed` | bool | Reverse order: Reverse the series order of your bars or columns. |
| `seriesOrderSorted` | bool | Sort by value: Within each category, dynamically sort series by their data value. |
| `clusteredGapSize` | numeric | Space between series |
| `clusteredGapOverlaps` | bool | Overlap |
| `clusteredGapOverlapReverse` | bool | Flip overlap |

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
| `labelOrientation` | enum: `0`, `1` | Orientation |
| `labelOverflow` | bool | Overflow text: Allow the labels to overflow outside of the shape's boundaries |
| `wordWrap` | bool | Word wrap |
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
| `markerShow` | bool | Show |
| `markerShape` | enum: `circle`, `square`, `diamond`, `triangle`, `x`, `shortDash`, `longDash`, `plus`, `none` | Marker shape |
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

### `filters`

| Property | Type | Meaning |
| --- | --- | --- |
| `filteredToUniqueValue` | bool |  |

### `annotationTemplate`

| Property | Type | Meaning |
| --- | --- | --- |
| `callout` | unknown |  |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
