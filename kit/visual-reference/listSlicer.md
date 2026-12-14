# `listSlicer`

## Fields (keys under `query.queryState`)

| Key | Name in Desktop | Accepts | Required | Max fields | Purpose |
| --- | --- | --- | --- | --- | --- |
| `Values` | Value | Grouping | **Yes** | no limit listed | The field to display |
| `Tooltips` | Tooltips | Measure | No | no limit listed | Add additional data fields that people can see in the tooltip when they hover on part of this visualization. |

## Formatting (keys under `visual.objects`)

### `general`

| Property | Type | Meaning |
| --- | --- | --- |
| `formatString` | formatting |  |
| `filter` | unknown |  |
| `selfFilter` | unknown |  |
| `selfFilterEnabled` | unknown |  |

### `fillCustom`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `fillColor` | fill | Fill color |
| `transparency` | numeric | Transparency: Background color transparency |
| `image` | image |  |
| `imageTransparency` | numeric | Transparency: Background color transparency |
| `imageSplitTransparency` | bool |  |
| `sourceType` | enum: `image`, `imageUrl`, `imageData` | Image source |
| `effects` | bool | Image effects |
| `exposure` | integer | Exposure |
| `contrast` | integer | Contrast |
| `saturation` | integer | Saturation |
| `blur` | integer | Blur |
| `fit` | enum: `Fit`, `Stretch`, `Fill`, `Normal` | Image fit |
| `url` | unknown | Image URL |
| `field` | unknown | Field |
| `height` | integer | Image height |
| `imageShow` | bool | Add image |

### `outline`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `lineColor` | fill | Outline color: Color of the outline |
| `transparency` | numeric | Transparency: Set transparency for line color |
| `weight` | numeric | Outline weight: Thickness of the outline in pixels |

### `value`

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
| `verticalAlignment` | formatting | Vertical alignment |
| `text` | text | Text |

### `label`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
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
| `field` | unknown | Field |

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

### `layout`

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
| `indentation` | integer | Indentation |
| `reverseIndentation` | bool | Reverse indentation |
| `containerIndentation` | bool | Indent button container |
| `fixedButtonsCount` | bool | Fixed number of buttons |
| `autoGrid` | bool | Fit to space |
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

### `overFlow`

| Property | Type | Meaning |
| --- | --- | --- |
| `overFlowStyle` | enum: `1`, `0` | Overflow style |
| `overFlowDirection` | enum: `0`, `1` | Overflow direction |

### `shadowCustom`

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

### `glowCustom`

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

### `rotation`

| Property | Type | Meaning |
| --- | --- | --- |
| `angle` | numeric | Rotation |
| `shapeAngle` | integer | Shape rotation |
| `textAngle` | integer | Text rotation |

### `spacing`

| Property | Type | Meaning |
| --- | --- | --- |
| `verticalSpacing` | integer | Space between label and value |

### `padding`

| Property | Type | Meaning |
| --- | --- | --- |
| `paddingSelection` | enum: `Wide`, `Normal`, `Narrow`, `Custom` | Size |
| `leftMargin` | integer | Left margin |
| `rightMargin` | integer | Right margin |
| `topMargin` | integer | Top margin |
| `bottomMargin` | integer | Bottom margin |

### `accentBar`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `position` | enum: `Left`, `Right`, `Bottom`, `Top` | Position |
| `color` | fill | Color |
| `transparency` | numeric | Transparency |
| `width` | numeric | Width |

### `icon`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `iconType` | enum: `image`, `imageUrl` | Icon type |
| `icon` | image |  |
| `iconUrl` | unknown | Image URL |
| `transparency` | numeric | Transparency: Background color transparency |
| `position` | enum: `Left`, `Right`, `Bottom`, `Top` | Position |
| `padding` | integer | Padding |
| `size` | integer | Size |
| `altText` | formatting | Alt text |

### `image`

| Property | Type | Meaning |
| --- | --- | --- |
| `image` | unknown | Field |
| `imageFit` | enum: `Normal`, `Fit`, `Fill` | Image fit |
| `transparency` | numeric | Transparency: Background color transparency |
| `position` | enum: `Left`, `Right` | Position |
| `saturation` | integer | Saturation |
| `blur` | integer | Blur |
| `ignorePadding` | bool | Ignore padding: Image ignores buttons padding and reaches the edges. |
| `setAsBackGround` | bool | Set as background |
| `padding` | integer | Space between image and callout |
| `imageAreaSize` | integer | Image area size |
| `show` | bool | Show |
| `imageFile` | image |  |
| `url` | unknown | Image URL |
| `effects` | bool | Image effects |
| `sourceType` | enum: `image`, `imageUrl`, `imageData` | Image source |
| `exposure` | integer | Exposure |
| `contrast` | integer | Contrast |
| `height` | integer | Image height |
| `altText` | text | Alt text |
| `enhancedFit` | enum: `Fit`, `Stretch`, `Fill`, `Normal` | Image fit |
| `enhancedBlur` | integer | Blur |
| `enhancedSaturation` | integer | Saturation |

### `background`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `color` | fill | Fill color |
| `transparency` | numeric | Transparency: Background color transparency |
| `wrapContent` | bool | Hug content |

### `selection`

| Property | Type | Meaning |
| --- | --- | --- |
| `selectAllCheckboxEnabled` | bool | Show "Select all" option: Show "Select all" as an option in the slicer. This selects all the values in the slicer so you can unselect them one by one to create an "is not" type filter. |
| `strictSingleSelect` | bool | Force selection: Force Selection ensures only one item can be chosen at a time. If no item is selected, the first available will be automatically chosen. |
| `singleSelect` | bool | Single select |
| `restrictToLeafNodes` | bool | Restrict to leaf nodes: Enable this option to allow selection only at the last level (leaf nodes) of the hierarchy tree. This ensures that users can only select the most specific items, preventing selection of intermediate categories |

### `data`

| Property | Type | Meaning |
| --- | --- | --- |
| `isInvertedSelectionMode` | bool |  |
| `dropdownMode` | bool | Dropdown mode |

### `selectionIcon`

| Property | Type | Meaning |
| --- | --- | --- |
| `color` | fill | Color |
| `overlayPosition` | enum: `topLeft`, `topCenter`, `topRight`, `middleLeft`, `middleRight`, `bottomLeft`, `bottomCenter`, `bottomRight` | Position |
| `overlayToggle` | bool | Overlay |
| `position` | enum: `Left`, `Right` | Position |
| `size` | integer | Size |
| `show` | bool | Show |
| `showIconByState` | bool | Show |
| `spacing` | integer | Horizontal gap |
| `transparency` | numeric | Transparency |
| `verticalAlignment` | formatting | Vertical alignment |

### `actionState`

| Property | Type | Meaning |
| --- | --- | --- |
| `isCalloutValuesAdvanced` | bool | Advanced |
| `isImageAdvanced` | bool | Advanced |
| `isSelectionIconAdvanced` | bool | Advanced |
| `isExpansionIconAdvanced` | bool | Advanced |
| `IsButtonsAdvanced` | bool | Advanced |

### `search`

| Property | Type | Meaning |
| --- | --- | --- |
| `cornerRadius` | numeric | Corner radius |
| `individualCorners` | bool | Individual corners |
| `cornerRadiusTopLeft` | numeric | Top left |
| `cornerRadiusTopRight` | numeric | Top right |
| `cornerRadiusBottomLeft` | numeric | Bottom left |
| `cornerRadiusBottomRight` | numeric | Bottom right |
| `paddingUniform` | numeric | Uniform padding |
| `individualPadding` | bool | Individual padding |
| `paddingTop` | numeric | Top |
| `paddingLeft` | numeric | Left |
| `paddingRight` | numeric | Right |
| `paddingBottom` | numeric | Bottom |
| `verticalGap` | numeric | Vertical gap |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `fontColor` | fill | Color |
| `fontTransparency` | numeric | Transparency |
| `borderShow` | bool | Border |
| `borderColor` | fill | Border color |
| `borderTransparency` | numeric | Transparency |
| `accentBarShow` | bool | Show |
| `accentBarColor` | fill | Color |
| `accentBarTransparency` | numeric | Transparency |
| `accentBarWidth` | numeric | Width |
| `accentBarPosition` | enum: `Left`, `Right`, `Bottom`, `Top` | Position |
| `iconShow` | bool | Show |
| `iconColor` | fill | Color |
| `iconTransparency` | numeric | Transparency |
| `iconSize` | numeric | Size |
| `backgroundShow` | bool | Show |
| `backgroundColor` | fill | Color: Background color |
| `backgroundTransparency` | numeric | Transparency: Background color transparency |

### `selectedOnly`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `cornerRadius` | numeric | Corner radius |
| `individualCorners` | bool | Individual corners |
| `cornerRadiusTopLeft` | numeric | Top left |
| `cornerRadiusTopRight` | numeric | Top right |
| `cornerRadiusBottomLeft` | numeric | Bottom left |
| `cornerRadiusBottomRight` | numeric | Bottom right |
| `paddingUniform` | numeric | Uniform padding |
| `individualPadding` | bool | Individual padding |
| `paddingTop` | numeric | Top |
| `paddingLeft` | numeric | Left |
| `paddingRight` | numeric | Right |
| `paddingBottom` | numeric | Bottom |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `fontColor` | fill | Color |
| `fontTransparency` | numeric | Transparency |
| `buttonColor` | fill | Color |
| `buttonTransparency` | numeric | Transparency |
| `borderShow` | bool | Border |
| `borderColor` | fill | Border color |
| `borderTransparency` | numeric | Transparency |
| `borderWidth` | numeric | Width |
| `backgroundShow` | bool | Show |
| `backgroundColor` | fill | Color: Background color |
| `backgroundTransparency` | numeric | Transparency: Background color transparency |

### `selectionBox`

| Property | Type | Meaning |
| --- | --- | --- |
| `cornerRadius` | numeric | Corner radius |
| `individualCorners` | bool | Individual corners |
| `cornerRadiusTopLeft` | numeric | Top left |
| `cornerRadiusTopRight` | numeric | Top right |
| `cornerRadiusBottomLeft` | numeric | Bottom left |
| `cornerRadiusBottomRight` | numeric | Bottom right |
| `paddingUniform` | numeric | Uniform padding |
| `individualPadding` | bool | Individual padding |
| `paddingTop` | numeric | Top |
| `paddingLeft` | numeric | Left |
| `paddingRight` | numeric | Right |
| `paddingBottom` | numeric | Bottom |
| `placeholderText` | text | Placeholder |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `fontColor` | fill | Color |
| `fontTransparency` | numeric | Transparency |
| `borderShow` | bool | Border |
| `borderColor` | fill | Border color |
| `borderTransparency` | numeric | Transparency |
| `borderWidth` | numeric | Width |
| `accentBarShow` | bool | Show |
| `accentBarColor` | fill | Color |
| `accentBarTransparency` | numeric | Transparency |
| `accentBarWidth` | numeric | Width |
| `accentBarPosition` | enum: `Left`, `Right`, `Bottom`, `Top` | Position |
| `backgroundShow` | bool | Show |
| `backgroundColor` | fill | Color: Background color |
| `backgroundTransparency` | numeric | Transparency: Background color transparency |

### `dropdownButton`

| Property | Type | Meaning |
| --- | --- | --- |
| `position` | enum: `left`, `right` | Position |
| `horizontalGap` | numeric | Horizontal gap |
| `cornerRadius` | numeric | Corner radius |
| `individualCorners` | bool | Individual corners |
| `cornerRadiusTopLeft` | numeric | Top left |
| `cornerRadiusTopRight` | numeric | Top right |
| `cornerRadiusBottomLeft` | numeric | Bottom left |
| `cornerRadiusBottomRight` | numeric | Bottom right |
| `paddingUniform` | numeric | Uniform padding |
| `individualPadding` | bool | Individual padding |
| `paddingTop` | numeric | Top |
| `paddingLeft` | numeric | Left |
| `paddingRight` | numeric | Right |
| `paddingBottom` | numeric | Bottom |
| `iconShow` | bool | Show |
| `iconColor` | fill | Color |
| `iconTransparency` | numeric | Transparency |
| `iconSize` | numeric | Size |
| `backgroundShow` | bool | Show |
| `backgroundColor` | fill | Color: Background color |
| `backgroundTransparency` | numeric | Transparency: Background color transparency |

### `dropdownMenu`

| Property | Type | Meaning |
| --- | --- | --- |
| `cornerRadius` | numeric | Corner radius |
| `individualCorners` | bool | Individual corners |
| `cornerRadiusTopLeft` | numeric | Top left |
| `cornerRadiusTopRight` | numeric | Top right |
| `cornerRadiusBottomLeft` | numeric | Bottom left |
| `cornerRadiusBottomRight` | numeric | Bottom right |
| `paddingUniform` | numeric | Uniform padding |
| `individualPadding` | bool | Individual padding |
| `paddingTop` | numeric | Top |
| `paddingLeft` | numeric | Left |
| `paddingRight` | numeric | Right |
| `paddingBottom` | numeric | Bottom |
| `width` | numeric | Width |
| `maxHeight` | numeric | Max height |
| `borderShow` | bool | Border |
| `borderColor` | fill | Border color |
| `borderTransparency` | numeric | Transparency |
| `borderWidth` | numeric | Width |
| `backgroundShow` | bool | Show |
| `backgroundColor` | fill | Color: Background color |
| `backgroundTransparency` | numeric | Transparency: Background color transparency |
| `shadowShow` | bool | Show |
| `shadowColor` | fill | Color |
| `shadowTransparency` | numeric | Transparency |
| `shadowBlur` | numeric | Blur |
| `shadowPosition` | enum: `custom`, `top`, `topLeft`, `topRight`, `center`, `centerLeft`, `centerRight`, `bottom`, `bottomLeft`, `bottomRight` | Position |
| `glowShow` | bool | Show |
| `glowColor` | fill | Color |
| `glowTransparency` | numeric | Transparency |
| `glowBlur` | numeric | Blur |
| `glowPosition` | enum: `custom`, `top`, `topLeft`, `topRight`, `center`, `centerLeft`, `centerRight`, `bottom`, `bottomLeft`, `bottomRight` | Position |

### `pills`

| Property | Type | Meaning |
| --- | --- | --- |
| `layoutDirection` | enum: `left`, `right` | Direction |
| `cornerRadius` | numeric | Corner radius |
| `individualCorners` | bool | Individual corners |
| `cornerRadiusTopLeft` | numeric | Top left |
| `cornerRadiusTopRight` | numeric | Top right |
| `cornerRadiusBottomLeft` | numeric | Bottom left |
| `cornerRadiusBottomRight` | numeric | Bottom right |
| `paddingUniform` | numeric | Uniform padding |
| `individualPadding` | bool | Individual padding |
| `paddingTop` | numeric | Top |
| `paddingLeft` | numeric | Left |
| `paddingRight` | numeric | Right |
| `paddingBottom` | numeric | Bottom |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `fontColor` | fill | Color |
| `fontTransparency` | numeric | Transparency |
| `dismissColor` | fill | Color |
| `dismissTransparency` | numeric | Transparency |
| `dismissPosition` | enum: `left`, `right` | Position |
| `dismissSize` | numeric | Size |
| `dismissGap` | numeric | Dismiss button and text gap |
| `borderShow` | bool | Border |
| `borderColor` | fill | Border color |
| `borderTransparency` | numeric | Transparency |
| `backgroundShow` | bool | Show |
| `backgroundColor` | fill | Color: Background color |
| `backgroundTransparency` | numeric | Transparency: Background color transparency |

### `expansionIcon`

| Property | Type | Meaning |
| --- | --- | --- |
| `color` | fill | Color |
| `position` | enum: `Left`, `Right` | Position |
| `size` | integer | Size |
| `spacing` | integer | Spacing |
| `transparency` | numeric | Transparency |
| `verticalAlignment` | formatting | Vertical alignment |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
