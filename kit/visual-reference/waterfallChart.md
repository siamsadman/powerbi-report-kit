# `waterfallChart`

## Fields (keys under `query.queryState`)

| Key | Name in Desktop | Accepts | Required | Max fields | Purpose |
| --- | --- | --- | --- | --- | --- |
| `Category` | Category | Grouping | **Yes** | 1 | Each field is a stage in the waterfall |
| `Breakdown` | Breakdown | Grouping | No | 1 | Explore change between categories based on this field |
| `Y` | Y-axis | Measure | **Yes** | 1 | The numeric amounts to plot |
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

### `categoryAxis`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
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
| `showAxisTitle` | bool | Title: Title for the X-axis |
| `titleText` | text | Axis title |
| `axisStyle` | enum: `showTitleOnly`, `showUnitOnly`, `showBoth` | Style |
| `titleFontFamily` | formatting | Font family |
| `titleFontSize` | formatting | Title text size |
| `titleBold` | bool | Bold |
| `titleItalic` | bool | Italic |
| `titleUnderline` | bool | Underline |
| `titleColor` | fill | Title color |

### `valueAxis`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `start` | unknown | Minimum: Enter a starting value (optional) |
| `end` | unknown | Maximum: Enter an ending value (optional) |
| `invertAxis` | bool | Invert range |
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
| `totalsEnabled` | bool | Show total: Total toggle |
| `switchAxisPosition` | bool | Switch axis position |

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
| `labelOrientation` | enum: `0`, `1` | Orientation |
| `labelPosition` | enum: `Auto`, `InsideEnd`, `OutsideEnd`, `InsideCenter`, `InsideBase`, `Above`, `Under` | Position |
| `enableBackground` | bool | Show background |
| `backgroundColor` | fill | Color: Background color |
| `backgroundTransparency` | numeric | Transparency: Background color transparency |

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

### `sentimentColors`

| Property | Type | Meaning |
| --- | --- | --- |
| `increaseFill` | fill | Increase |
| `decreaseFill` | fill | Decrease |
| `totalFill` | fill | Total |
| `otherFill` | fill | Other |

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

### `breakdown`

| Property | Type | Meaning |
| --- | --- | --- |
| `maxBreakdowns` | integer | Max breakdowns: The number of individual breakdowns to show (rest grouped into Other) |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
