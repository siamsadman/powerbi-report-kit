# `cardVisual`

## Fields (keys under `query.queryState`)

| Key | Name in Desktop | Accepts | Required | Max fields | Purpose |
| --- | --- | --- | --- | --- | --- |
| `Data` | Value | Measure | **Yes** | no limit listed |  |
| `Rows` | Categories | Grouping | No | no limit listed | Split your visual into multiple, smaller visuals based on your selected fields |
| `Tooltips` | Tooltips | Measure | No | no limit listed | Add additional data fields that people can see in the tooltip when they hover on part of this visualization. |
| `TrendVisualCategory` | Trend axis | Grouping | No | no limit listed | The field that defines the trend chart's category axis. Accepts date, whole number, or text values. |

## Formatting (keys under `visual.objects`)

### `accentBar`

Needs an entry with `"selector": { "id": "default" }`.

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `position` | enum: `Left`, `Right`, `Bottom`, `Top` | Position |
| `color` | fill | Color |
| `transparency` | numeric | Transparency |
| `width` | numeric | Width |

### `border`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `width` | numeric | Width |
| `color` | fill | Color |
| `transparency` | numeric | Transparency |
| `style` | enum: `solid`, `dashed`, `dotted` | Line style |

### `cardCalloutArea`

| Property | Type | Meaning |
| --- | --- | --- |
| `paddingUniform` | integer | Uniform padding |
| `paddingIndividual` | bool | Individual padding |
| `paddingLeft` | integer | Left margin |
| `paddingRight` | integer | Right margin |
| `paddingTop` | integer | Top margin |
| `paddingBottom` | integer | Bottom margin |
| `rectangleRoundedCurve` | integer | Corner radius |
| `rectangleRoundedCurveCustomStyle` | bool | Individual corners |
| `rectangleRoundedCurveLeftBottom` | integer | Bottom left corner |
| `rectangleRoundedCurveLeftTop` | integer | Top left corner |
| `rectangleRoundedCurveRightBottom` | integer | Bottom right corner |
| `rectangleRoundedCurveRightTop` | integer | Top right corner |
| `show` | bool | Show |
| `backgroundFillColor` | fill | Fill color |
| `backgroundTransparency` | numeric | Transparency: Background color transparency |

### `cardImage`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `altText` | formatting | Alt text |
| `addBackground` | bool | Add background |
| `backgroundFillColor` | fill | Fill color |
| `backgroundTransparency` | numeric | Transparency: Background color transparency |
| `image` | image |  |
| `imageBlur` | integer | Blur |
| `imageContrast` | integer | Contrast |
| `imageData` | unknown | Data |
| `imageDataFit` | enum: `Fit`, `Stretch`, `Fill`, `Normal` | Image fit |
| `imageEffects` | bool | Image effects |
| `imageExposure` | integer | Exposure |
| `imageHeight` | integer | Image height |
| `imageSaturation` | integer | Saturation |
| `imageTransparency` | numeric | Image transparency: Background image transparency |
| `imageType` | enum: `image`, `imageUrl`, `imageData` | Image source |
| `imageUrl` | unknown | Image URL |
| `imageUrlFit` | enum: `Fit`, `Stretch`, `Fill`, `Normal` | Image fit |
| `paddingUniform` | integer | Uniform padding |
| `paddingIndividual` | bool | Individual padding |
| `paddingLeft` | integer | Left margin |
| `paddingRight` | integer | Right margin |
| `paddingTop` | integer | Top margin |
| `paddingBottom` | integer | Bottom margin |
| `rectangleRoundedCurve` | integer | Corner radius |
| `rectangleRoundedCurveCustomStyle` | bool | Individual corners |
| `rectangleRoundedCurveLeftBottom` | integer | Bottom left corner |
| `rectangleRoundedCurveLeftTop` | integer | Top left corner |
| `rectangleRoundedCurveRightBottom` | integer | Bottom right corner |
| `rectangleRoundedCurveRightTop` | integer | Top right corner |

### `divider`

Needs an entry with `"selector": { "id": "default" }`.

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `dividerWidth` | numeric | Width |
| `dividerColor` | fill | Color |
| `dividerTransparency` | numeric | Transparency |
| `dividerLineStyle` | enum: `solid`, `dashed`, `dotted` | Line style |
| `dividerIgnorePadding` | bool | Ignore padding |

### `fillCustom`

Needs an entry with `"selector": { "id": "default" }`.

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `fillColor` | fill | Fill color |
| `transparency` | numeric | Transparency: Background color transparency |
| `image` | image |  |
| `imageTransparency` | numeric | Transparency: Background color transparency |
| `imageSplitTransparency` | bool |  |
| `imageBlur` | integer | Blur |
| `imageContrast` | integer | Contrast |
| `imageData` | unknown | Data |
| `imageEffects` | bool | Image effects |
| `imageExposure` | integer | Exposure |
| `imageFit` | enum: `Fit`, `Stretch`, `Fill`, `Normal` | Image fit |
| `imageHeight` | integer | Image height |
| `imageSaturation` | integer | Saturation |
| `imageShow` | bool | Add image |
| `imageType` | enum: `image`, `imageUrl`, `imageData` | Image source |
| `imageUrl` | unknown | Image URL |

### `general`

| Property | Type | Meaning |
| --- | --- | --- |
| `formatString` | formatting |  |
| `applyFormattingNullSelectorDefaults` | bool |  |

### `glowCustom`

Needs an entry with `"selector": { "id": "default" }`.

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `color` | fill | Color |
| `transparency` | numeric | Transparency |
| `shadowBlur` | numeric | Blur |
| `glowPositionPreset` | enum: `custom`, `top`, `topLeft`, `topRight`, `center`, `centerLeft`, `centerRight`, `bottom`, `bottomLeft`, `bottomRight` | Preset |
| `angle` | numeric | Angle |
| `glowDistance` | numeric | Distance |
| `position` | enum: `Outer`, `Inner` | Offset |
| `glowSpread` | numeric | Size |

### `grid`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `width` | numeric | Width |
| `color` | fill | Color |
| `transparency` | numeric | Transparency |
| `style` | enum: `solid`, `dashed`, `dotted` | Line style |

### `image`

Needs an entry with `"selector": { "id": "default" }`.

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `imageType` | enum: `image`, `imageUrl`, `imageData` | Image type |
| `image` | image |  |
| `imageUrl` | unknown | Image URL |
| `imageData` | unknown | Data |
| `fit` | enum: `Fit`, `Stretch`, `Fill`, `Normal` | Image fit |
| `imageEffects` | bool | Image effects |
| `blur` | integer | Blur |
| `contrast` | integer | Contrast |
| `exposure` | integer | Exposure |
| `saturation` | integer | Saturation |
| `transparency` | numeric | Transparency: Background color transparency |
| `position` | enum: `Left`, `Right`, `Bottom`, `Top` | Position |
| `padding` | integer | Space between image and callout |
| `size` | integer | Size |
| `altText` | formatting | Alt text |
| `fixedSize` | bool | Image height |
| `imageAreaSize` | integer | Image area size |
| `verticalAlignment` | formatting | Vertical alignment |
| `horizontalAlignment` | formatting | Horizontal alignment |
| `rectangleRoundedCurve` | integer | Corner radius |
| `rectangleRoundedCurveCustomStyle` | bool | Individual corners |
| `rectangleRoundedCurveLeftBottom` | integer | Bottom left corner |
| `rectangleRoundedCurveLeftTop` | integer | Top left corner |
| `rectangleRoundedCurveRightBottom` | integer | Bottom right corner |
| `rectangleRoundedCurveRightTop` | integer | Top right corner |

### `label`

Needs an entry with `"selector": { "id": "default" }`.

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `text` | text | Text |
| `heading` | enum: `Normal`, `Heading2`, `Heading3`, `Heading4`, `Heading5`, `Heading6` | Heading |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `fontColor` | fill | Font color |
| `position` | enum: `belowValue`, `aboveValue` | Position |
| `transparency` | numeric | Transparency |
| `textWrap` | bool | Text wrap |
| `alignBaselines` | bool | Align baselines |
| `matchValueAlignment` | bool | Match value alignment |
| `horizontalAlignment` | formatting | Horizontal alignment |

### `layout`

Needs an entry with `"selector": { "id": "default" }`.

| Property | Type | Meaning |
| --- | --- | --- |
| `alignment` | formatting | Alignment |
| `orientation` | enum: `2`, `1`, `0` | Arrangement |
| `rowCount` | integer | Rows |
| `columnCount` | integer | Columns |
| `maxTiles` | integer | Max cards shown |
| `cellPadding` | integer | Space between cards |
| `customizePadding` | bool | Customize spacing |
| `rowPadding` | integer | Space between rows |
| `columnPadding` | integer | Space between columns |
| `calloutSize` | numeric | Callout size |
| `style` | enum: `Table`, `Cards` | Style |
| `backgroundFillColor` | fill | Color |
| `backgroundTransparency` | numeric | Transparency: Background color transparency |
| `backgroundShow` | bool | Show |
| `backgroundImage` | image |  |
| `backgroundImageTransparency` | numeric | Image transparency |
| `rectangleRoundedCurve` | integer | Rounded corners |
| `rectangleRoundedCurveCustomStyle` | bool | Individual corners |
| `rectangleRoundedCurveLeftTop` | integer | Top left corner |
| `rectangleRoundedCurveRightTop` | integer | Top right corner |
| `rectangleRoundedCurveLeftBottom` | integer | Bottom left corner |
| `rectangleRoundedCurveRightBottom` | integer | Bottom right corner |
| `customizeLines` | bool | Customize lines |
| `lineWidth` | numeric | Width |
| `lineColor` | fill | Color |
| `lineTransparency` | numeric | Transparency |
| `lineStyle` | enum: `solid`, `dashed`, `dotted` | Line style |
| `gridlineWidth` | numeric | Width |
| `gridlineColor` | fill | Color |
| `gridlineTransparency` | numeric | Transparency |
| `gridlineStyle` | enum: `solid`, `dashed`, `dotted` | Line style |
| `borderWidth` | numeric | Width |
| `borderColor` | fill | Color |
| `borderTransparency` | numeric | Transparency |
| `borderStyle` | enum: `solid`, `dashed`, `dotted` | Line style |
| `leftOuterMargin` | integer | Left padding |
| `rightOuterMargin` | integer | Right padding |
| `topOuterMargin` | integer | Top padding |
| `bottomOuterMargin` | integer | Bottom padding |
| `fixedHeight` | integer | Height |
| `fixedWidth` | integer | Width |
| `showFixedSize` | bool | Fixed size |
| `contentOrder` | enum: `callout_image_referenceLabel`, `callout_referenceLabel_image`, `image_callout_referenceLabel`, `image_referenceLabel_callout`, `referenceLabel_callout_image`, `referenceLabel_image_callout` | Order |
| `collage` | enum: `None`, `Default`, `Reverse`, `ChartTopRight`, `ChartTopLeft`, `ChartBottomRight`, `ChartBottomLeft`, `ChartRight`, `ChartLeft`, `ChartMiddle`, `ImageRight`, `ImageLeft` | Collage |
| `paddingUniform` | integer | Uniform padding |
| `paddingIndividual` | bool | Individual padding |
| `backgroundImageBlur` | integer | Blur |
| `backgroundImageContrast` | integer | Contrast |
| `backgroundImageData` | unknown | Data |
| `backgroundImageEffects` | bool | Image effects |
| `backgroundImageExposure` | integer | Exposure |
| `backgroundImageFit` | enum: `Fit`, `Stretch`, `Fill`, `Normal` | Image fit |
| `backgroundImageHeight` | integer | Image height |
| `backgroundImageSaturation` | integer | Saturation |
| `backgroundImageShow` | bool | Add image |
| `backgroundImageType` | enum: `image`, `imageUrl`, `imageData` | Image source |
| `backgroundImageUrl` | unknown | Image URL |
| `autoGrid` | bool | Fit to space |

### `outline`

Needs an entry with `"selector": { "id": "default" }`.

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `lineColor` | fill | Outline color: Color of the outline |
| `transparency` | numeric | Transparency: Set transparency for line color |
| `weight` | numeric | Outline weight: Thickness of the outline in pixels |

### `overFlow`

| Property | Type | Meaning |
| --- | --- | --- |
| `overFlowStyle` | enum: `1`, `0` | Overflow style |
| `overFlowDirection` | enum: `0`, `1` | Overflow direction |

### `padding`

Needs an entry with `"selector": { "id": "default" }`.

| Property | Type | Meaning |
| --- | --- | --- |
| `paddingSelection` | enum: `Wide`, `Normal`, `Narrow`, `Custom` | Size |
| `leftMargin` | integer | Left margin |
| `rightMargin` | integer | Right margin |
| `topMargin` | integer | Top margin |
| `bottomMargin` | integer | Bottom margin |
| `paddingUniform` | integer | Uniform padding |
| `paddingIndividual` | bool | Individual padding |

### `referenceLabel`

| Property | Type | Meaning |
| --- | --- | --- |
| `value` | unknown | Add label |
| `formatString` | formatting |  |
| `backgroundColor` | fill | Color |
| `backgroundTransparency` | numeric | Transparency: Background color transparency |
| `backgroundShow` | bool | Show |
| `paddingUniform` | integer | Uniform padding |
| `paddingIndividual` | bool | Individual padding |
| `paddingLeft` | integer | Left margin |
| `paddingRight` | integer | Right margin |
| `paddingTop` | integer | Top margin |
| `paddingBottom` | integer | Bottom margin |
| `rectangleRoundedCurve` | integer | Corner radius |
| `rectangleRoundedCurveCustomStyle` | bool | Individual corners |
| `rectangleRoundedCurveLeftBottom` | integer | Bottom left corner |
| `rectangleRoundedCurveLeftTop` | integer | Top left corner |
| `rectangleRoundedCurveRightBottom` | integer | Bottom right corner |
| `rectangleRoundedCurveRightTop` | integer | Top right corner |

### `referenceLabelDetail`

Needs an entry with `"selector": { "id": "default" }`.

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `detailFontColor` | fill | Font color |
| `detailFontSize` | formatting | Text size |
| `detailFontFamily` | formatting | Font family |
| `detailUnderline` | bool | Underline |
| `detailBold` | bool | Bold |
| `detailItalic` | bool | Italic |
| `detailTransparency` | numeric | Transparency |
| `detailPrecision` | integer | Value decimal places: Select the number of decimal places to display for the values |
| `detailDisplayUnits` | enum: `0`, `1`, `1000`, `1000000`, `1000000000`, `1000000000000`, `-1` | Display units: Select the units (millions, billions, etc.) |
| `showBlankAs` | text | Show blank as |
| `detailValue` | unknown | Field |
| `formatString` | formatting |  |
| `detailBackgroundColor` | fill | Color |
| `customFormatString` | text | Format code: Enter a custom number format for your callout. |
| `textWrap` | bool | Text wrap |

### `referenceLabelLayout`

| Property | Type | Meaning |
| --- | --- | --- |
| `position` | enum: `below`, `right`, `chartDominant`, `imageDominant` | Arrangement |
| `arrangement` | enum: `rows`, `columns` | Arrangement |
| `style` | enum: `sentence`, `tabular` | Style |
| `horizontalAlignment` | formatting | Horizontal alignment |
| `verticalAlignment` | formatting | Vertical alignment |
| `valueArea` | numeric | Value area |
| `labelSpace` | numeric | Space between labels |
| `outerPadding` | numeric | Outer padding |
| `customizePadding` | bool | Customize outer padding |
| `paddingBeforeDivider` | numeric | Padding before divider line |
| `paddingAfterDivider` | numeric | Padding after divider line |

### `referenceLabelTitle`

Needs an entry with `"selector": { "id": "default" }`.

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `titleText` | text | Text |
| `titleFontSize` | formatting | Text size |
| `titleFontFamily` | formatting | Font family |
| `titleUnderline` | bool | Underline |
| `titleItalic` | bool | Italic |
| `titleBold` | bool | Bold |
| `titleFontColor` | fill | Color |
| `titleTransparency` | numeric | Transparency |
| `titleContentType` | enum: `custom`, `fieldName` | Content |
| `textWrap` | bool | Text wrap |

### `referenceLabelValue`

Needs an entry with `"selector": { "id": "default" }`.

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `valueFontColor` | fill | Color |
| `valueFontSize` | formatting | Text size |
| `valueFontFamily` | formatting | Font family |
| `valueUnderline` | bool | Underline |
| `valueBold` | bool | Bold |
| `valueItalic` | bool | Italic |
| `valueTransparency` | numeric | Transparency |
| `valuePrecision` | integer | Value decimal places: Select the number of decimal places to display for the values |
| `valueDisplayUnits` | enum: `0`, `1`, `1000`, `1000000`, `1000000000`, `1000000000000`, `-1` | Display units: Select the units (millions, billions, etc.) |
| `showBlankAs` | text | Show blank as |
| `customFormatString` | text | Format code: Enter a custom number format for your callout. |
| `textWrap` | bool | Text wrap |

### `rotation`

| Property | Type | Meaning |
| --- | --- | --- |
| `angle` | numeric | Rotation |
| `shapeAngle` | integer | Shape rotation |
| `textAngle` | integer | Text rotation |

### `shadowCustom`

Needs an entry with `"selector": { "id": "default" }`.

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `color` | fill | Color |
| `transparency` | numeric | Transparency |
| `shadowBlur` | numeric | Blur |
| `shadowPositionPreset` | enum: `custom`, `top`, `topLeft`, `topRight`, `center`, `centerLeft`, `centerRight`, `bottom`, `bottomLeft`, `bottomRight` | Preset |
| `angle` | numeric | Angle |
| `shadowDistance` | numeric | Distance |
| `position` | enum: `Outer`, `Inner` | Offset |
| `shadowSpread` | numeric | Size |

### `shapeCustomRectangle`

| Property | Type | Meaning |
| --- | --- | --- |
| `tileShape` | enum: `arrow`, `arrowChevron`, `arrowPentagon`, `heart`, `hexagon`, `line`, `octagon`, `oval`, `parallelogram`, `pentagon`, `pill`, `rectangle`, `rectangleRounded`, `rectangleRoundedByPixel`, `tabCutCorner`, `tabCutTopCorners`, `tabCutTopCornersByPixel`, `tabRoundCorner`, `tabRoundTopCorners`, `speechbubbleRectangle`, `trapezoid`, `triangleIsoc`, `triangleRight` | Shape |
| `rectangleRoundedCurve` | integer | Rounded corners |
| `rectangleRoundedCurveCustomStyle` | bool | Customize style |
| `rectangleRoundedCurveLeftTop` | integer | Top left corner |
| `rectangleRoundedCurveRightTop` | integer | Top right corner |
| `rectangleRoundedCurveLeftBottom` | integer | Bottom left corner |
| `rectangleRoundedCurveRightBottom` | integer | Bottom right corner |
| `tabCutCornerSnipSizeTop` | integer | Size of top snips |
| `tabCutCornerSnipSizeCustomStyle` | bool | Customize style |
| `tabCutCornerSnipSizeLeftTop` | integer | Top left corner |
| `tabCutCornerSnipSizeRightTop` | integer | Top right corner |
| `tabCutCornerSnipSizeLeftBottom` | integer | Bottom left corner |
| `tabCutCornerSnipSizeRightBottom` | integer | Bottom right corner |
| `tabCutCornerSnipSizeBottom` | integer | Size of bottom snips |

### `smallMultiplesAccentBar`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `position` | enum: `Left`, `Right`, `Bottom`, `Top` | Position |
| `color` | fill | Color |
| `transparency` | numeric | Transparency |
| `width` | numeric | Width |

### `smallMultiplesBorder`

| Property | Type | Meaning |
| --- | --- | --- |
| `gridlineShow` | bool | Show |
| `gridlineWidth` | numeric | Width |
| `gridlineColor` | fill | Color |
| `gridlineTransparency` | numeric | Transparency |
| `gridlineStyle` | enum: `solid`, `dashed`, `dotted` | Line style |

### `smallMultiplesCellBackGround`

| Property | Type | Meaning |
| --- | --- | --- |
| `backgroundFillColor` | fill | Color |
| `backgroundTransparency` | numeric | Transparency: Background color transparency |
| `backgroundShow` | bool | Show |
| `backgroundImage` | image | Image |
| `backgroundImageTransparency` | numeric | Image transparency: Background image transparency |
| `backgroundImageShow` | bool | Add image |
| `backgroundImageType` | enum: `image`, `imageUrl`, `imageData` | Image source |
| `backgroundImageUrl` | unknown | Image URL |
| `backgroundImageData` | unknown | Data |
| `backgroundImageDataFit` | enum: `Fit`, `Stretch`, `Fill`, `Normal` | Image fit |
| `backgroundImageHeight` | integer | Image height |
| `backgroundImageUrlFit` | enum: `Fit`, `Stretch`, `Fill`, `Normal` | Image fit |
| `backgroundImageEffects` | bool | Image effects |
| `backgroundImageExposure` | integer | Exposure |
| `backgroundImageContrast` | integer | Contrast |
| `backgroundImageSaturation` | integer | Saturation |
| `backgroundImageBlur` | integer | Blur |

### `smallMultiplesGrid`

| Property | Type | Meaning |
| --- | --- | --- |
| `gridlineShow` | bool | Show |
| `gridlineWidth` | numeric | Width |
| `gridlineColor` | fill | Color |
| `gridlineTransparency` | numeric | Transparency |
| `gridlineStyle` | enum: `solid`, `dashed`, `dotted` | Line style |
| `gridlineRegion` | enum: `all`, `inner`, `innerHorizontal`, `innerVertical` | Gridlines |

### `smallMultiplesHeader`

| Property | Type | Meaning |
| --- | --- | --- |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `fontColor` | fill | Color |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `transparency` | numeric | Transparency |
| `horizontalAlignment` | formatting | Horizontal alignment |
| `verticalAlignment` | formatting | Vertical alignment |
| `textWrap` | bool | Text wrap |
| `displayUnits` | enum: `0`, `1`, `1000`, `1000000`, `1000000000`, `1000000000000`, `-1` | Display units: Select the units (millions, billions, etc.) |
| `precision` | integer | Value decimal places: Select the number of decimal places to display for the values |
| `showBlankAs` | text | Show blank as |
| `leftMargin` | integer | Left padding |
| `rightMargin` | integer | Right padding |
| `topMargin` | integer | Top padding |
| `bottomMargin` | integer | Bottom padding |
| `backgroundShow` | bool | Show |
| `backgroundColor` | fill | Color |
| `backgroundTransparency` | numeric | Transparency: Background color transparency |
| `backgroundImage` | image | Background Image |
| `backgroundImageTransparency` | numeric | Image transparency |
| `backgroundImageBlur` | integer | Blur |
| `backgroundImageContrast` | integer | Contrast |
| `backgroundImageData` | unknown | Data |
| `backgroundImageEffects` | bool | Image effects |
| `backgroundImageExposure` | integer | Exposure |
| `backgroundImageFit` | enum: `Fit`, `Stretch`, `Fill`, `Normal` | Image fit |
| `backgroundImageHeight` | integer | Image height |
| `backgroundImageSaturation` | integer | Saturation |
| `backgroundImageShow` | bool | Add image |
| `backgroundImageType` | enum: `image`, `imageUrl`, `imageData` | Image source |
| `backgroundImageUrl` | unknown | Image URL |
| `customFormatString` | text | Format code: Enter a custom number format for your callout. |
| `paddingUniform` | integer | Uniform padding |
| `paddingIndividual` | bool | Individual padding |

### `smallMultiplesLayout`

| Property | Type | Meaning |
| --- | --- | --- |
| `orientation` | enum: `2`, `1`, `0` | Arrangement |
| `maxSmallMultiples` | integer | Rows |
| `rowCount` | integer | Rows |
| `columnCount` | integer | Columns |
| `maxHeaderSize` | integer | Maximum header size: The maximum percent of the visual allowed for the small multiple header |
| `titleOrientation` | enum: `0`, `1`, `2`, `3` | Orientation |
| `headerPosition` | enum: `Top`, `Bottom`, `Left`, `Right` | Position |
| `cellPadding` | integer | Space between cards |
| `customizePadding` | bool | Customize spacing |
| `rowPadding` | integer | Space between rows |
| `columnPadding` | integer | Space between columns |
| `style` | enum: `Table`, `Cards` | Style |
| `fixNumberOfTiles` | bool | Fit to space |
| `autoGrid` | bool | Fit to space |
| `concatenateCategories` | bool | Concatenate labels: Always concatenate levels of the hierarchy instead of drawing the hierarchy |

### `smallMultiplesOuterShape`

| Property | Type | Meaning |
| --- | --- | --- |
| `rectangleRoundedCurve` | integer | Rounded corners |
| `rectangleRoundedCurveLeftBottom` | integer | Bottom left corner |
| `rectangleRoundedCurveLeftTop` | integer | Top left corner |
| `rectangleRoundedCurveRightBottom` | integer | Bottom right corner |
| `rectangleRoundedCurveRightTop` | integer | Top right corner |
| `rectangleRoundedCurveCustomStyle` | bool | Individual corners |

### `smallMultiplesOverFlow`

| Property | Type | Meaning |
| --- | --- | --- |
| `overFlowStyle` | enum: `1`, `0` | Overflow style |
| `overFlowDirection` | enum: `0`, `1` | Overflow direction |

### `spacing`

Needs an entry with `"selector": { "id": "default" }`.

| Property | Type | Meaning |
| --- | --- | --- |
| `verticalSpacing` | integer | Space between label and value |

### `value`

Needs an entry with `"selector": { "id": "default" }`.

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `fontColor` | fill | Font color |
| `horizontalAlignment` | formatting | Horizontal alignment |
| `textWrap` | bool | Text wrap |
| `labelDisplayUnits` | enum: `0`, `1`, `1000`, `1000000`, `1000000000`, `1000000000000`, `-1` | Display units: Select the units (millions, billions, etc.) |
| `labelPrecision` | integer | Value decimal places: Select the number of decimal places to display for the values |
| `customFormatString` | text | Format code: Enter a custom number format for your callout. |
| `showBlankAs` | text | Show blank as |
| `transparency` | numeric | Transparency |

### `trendVisualLibrary`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `includePrimaryMeasure` | bool | Include primary measure |
| `chartType` | enum: `line`, `column`, `bar`, `map` | Chart type |
| `chartMeasure` | unknown | Value |
| `showTooltip` | bool | Tooltip |
| `legendShow` | bool | Legend |
| `legendPosition` | enum: `Top`, `Bottom`, `Left`, `Right` | Position |
| `legendFontFamily` | formatting | Font family |
| `legendFontSize` | formatting | Text size |
| `legendBold` | bool | Bold |
| `legendItalic` | bool | Italic |
| `legendUnderline` | bool | Underline |
| `legendColor` | fill | Color |
| `paddingUniform` | integer | Uniform padding |
| `paddingIndividual` | bool | Individual padding |
| `topMargin` | integer | Top margin |
| `rightMargin` | integer | Right margin |
| `bottomMargin` | integer | Bottom margin |
| `leftMargin` | integer | Left margin |

### `cartesianTrendVisual`

| Property | Type | Meaning |
| --- | --- | --- |
| `showXAxis` | bool | Values |
| `categoryAxisFontFamily` | formatting | Font family |
| `categoryAxisFontSize` | formatting | Text size |
| `categoryAxisBold` | bool | Bold |
| `categoryAxisItalic` | bool | Italic |
| `categoryAxisUnderline` | bool | Underline |
| `categoryAxisColor` | fill | Color |
| `categoryAxisPreferredCategoryWidth` | numeric | Minimum category width |
| `categoryAxisMaxMarginFactor` | numeric | Maximum width |
| `categoryAxisSwitchAxisPosition` | bool | Switch axis position |
| `showYAxis` | bool | Values |
| `valueAxisStart` | unknown | Minimum: Enter a starting value (optional) |
| `valueAxisEnd` | unknown | Maximum: Enter an ending value (optional) |
| `valueAxisLogAxisScale` | bool | Logarithmic scale |
| `valueAxisFontFamily` | formatting | Font family |
| `valueAxisFontSize` | formatting | Text size |
| `valueAxisBold` | bool | Bold |
| `valueAxisItalic` | bool | Italic |
| `valueAxisUnderline` | bool | Underline |
| `valueAxisColor` | fill | Color |
| `valueAxisDisplayUnits` | enum: `0`, `1`, `1000`, `1000000`, `1000000000`, `1000000000000`, `-1` | Display units: Select the units (millions, billions, etc.) |
| `valueAxisPrecision` | integer | Value decimal places: Select the number of decimal places to display for the values |
| `valueAxisSwitchAxisPosition` | bool | Switch axis position |
| `showDataLabels` | bool | Data labels |
| `showDataLabelsForSeries` | bool | Show for all series |
| `dataLabelFontFamily` | formatting | Font family |
| `dataLabelFontSize` | formatting | Text size |
| `dataLabelBold` | bool | Bold |
| `dataLabelItalic` | bool | Italic |
| `dataLabelUnderline` | bool | Underline |
| `dataLabelColor` | fill | Color |
| `dataLabelDisplayUnits` | enum: `0`, `1`, `1000`, `1000000`, `1000000000`, `1000000000000`, `-1` | Display units: Select the units (millions, billions, etc.) |
| `dataLabelPrecision` | integer | Value decimal places: Select the number of decimal places to display for the values |

### `lineTrendVisual`

| Property | Type | Meaning |
| --- | --- | --- |
| `lineShow` | bool | Show for all series |
| `lineWidth` | numeric | Width |
| `lineColor` | fill | Color |
| `lineTransparency` | numeric | Transparency |
| `lineStyle` | enum: `solid`, `dashed`, `dotted` | Line style |
| `lineShape` | enum: `linear`, `smooth`, `step` | Line Type |
| `fillArea` | bool | Shade area |
| `fillAreaTransparency` | numeric | Transparency |
| `showMarkers` | bool | Markers |
| `showMarkersForSeries` | bool | Show for all series |
| `markerShape` | enum: `circle`, `square`, `diamond`, `triangle`, `x`, `shortDash`, `longDash`, `plus` | Type |
| `markerSize` | numeric | Size |
| `markerMatchLineColor` | bool | Match line color: Match the legend icon color to the color of the line, not the marker |
| `markerColor` | fill | Color |
| `dataLabelPosition` | enum: `Auto`, `Above`, `Below`, `Left`, `Right` | Position |

### `barColumnTrendVisual`

| Property | Type | Meaning |
| --- | --- | --- |
| `columnColor` | fill | Color |
| `columnTransparency` | numeric | Transparency |
| `columnBorderShow` | bool | Border |
| `columnBorderWidth` | numeric | Width |
| `columnBorderColor` | fill | Color |
| `columnBorderColorMatchFill` | bool | Match bar color |
| `columnBorderTransparency` | numeric | Transparency |
| `columnInnerPadding` | numeric | Space between categories |
| `dataLabelPosition` | enum: `Auto`, `InsideEnd`, `OutsideEnd`, `InsideCenter`, `InsideBase`, `Above`, `Under` | Position |

### `shapeMapTrendVisual`

| Property | Type | Meaning |
| --- | --- | --- |
| `mapType` | enum: `australia.states.topo`, `austria.states.topo`, `brazil.states.topo`, `canada.provinces.topo`, `france.regions.v2.topo`, `france.regions.topo`, `germany.states.topo`, `ireland.counties.v2.topo`, `ireland.counties.topo`, `italy.regions.topo`, `mexico.states.topo`, `netherlands.provinces.topo`, `uk.countries.topo`, `usa.states.topo` | Map type |
| `map` | unknown | Add a map type |
| `mapProjection` | enum: `albersUsa`, `equirectangular`, `mercator`, `orthographic` | Projection |
| `mapAutoZoom` | bool | Auto zoom: Zoom in on shapes with available data |
| `mapSelectionZoom` | bool | Zoom on selection: Zoom in on selected shapes |
| `mapManualZoom` | bool | Manual zoom: Allow user to zoom and pan |
| `mapUseMidColor` | bool | Add a middle color |
| `mapMidColor` | fill | Middle |
| `mapMidValue` | numeric | Middle |
| `mapMinColor` | fill | Min |
| `mapMaxColor` | fill | Max |
| `mapMinValue` | numeric | Min |
| `mapMaxValue` | numeric | Max |
| `mapShowBlankAreas` | bool | Show blank areas |
| `mapDefaultColor` | fill | Color |
| `mapBorderColor` | fill | Border color |
| `mapBorderWidth` | numeric | Width |
| `mapLegendPosition` | enum: `Top`, `TopCenter`, `TopRight`, `Left`, `Right`, `LeftCenter`, `RightCenter`, `Bottom`, `BottomCenter`, `BottomRight` | Position |

### `trendVisualSubtotals`

| Property | Type | Meaning |
| --- | --- | --- |
| `rowSubtotals` | bool |  |
| `rowSubtotalsPerLevel` | bool |  |
| `columnSubtotals` | bool |  |
| `columnSubtotalsPerLevel` | bool |  |
| `levelSubtotalEnabled` | bool |  |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
