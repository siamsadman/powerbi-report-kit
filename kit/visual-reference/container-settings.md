# Container settings (every visual)

These go under `visual.visualContainerObjects`, not `visual.objects`.

## `actionButtonSection`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `positionShow` | bool | Show |
| `position` | enum: `withinTitle`, `aboveTitle`, `belowTitle` | Position |
| `textShow` | bool | Show |
| `text` | text | Text |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `textColor` | fill | Text color |
| `textTransparency` | numeric | Transparency |
| `textHorizontalAlignment` | enum: `left`, `center`, `right` | Horizontal alignment |
| `textVerticalAlignment` | enum: `top`, `middle`, `bottom` | Vertical alignment |
| `textPadding` | numeric | Padding |
| `textIndividualPadding` | bool | Customize padding |
| `textPaddingTop` | numeric | Top padding |
| `textPaddingRight` | numeric | Right padding |
| `textPaddingBottom` | numeric | Bottom padding |
| `textPaddingLeft` | numeric | Left padding |
| `iconShow` | bool | Show |
| `iconColor` | fill | Color |
| `iconTransparency` | numeric | Transparency |
| `iconSize` | numeric | Icon size |
| `iconPadding` | numeric | Padding |
| `iconIndividualPadding` | bool | Customize padding |
| `iconPaddingTop` | numeric | Top padding |
| `iconPaddingRight` | numeric | Right padding |
| `iconPaddingBottom` | numeric | Bottom padding |
| `iconPaddingLeft` | numeric | Left padding |
| `displayIconOnly` | bool | Icon only |
| `padding` | numeric | Padding |
| `individualPadding` | bool | Customize padding |
| `paddingTop` | numeric | Top padding |
| `paddingRight` | numeric | Right padding |
| `paddingBottom` | numeric | Bottom padding |
| `paddingLeft` | numeric | Left padding |
| `fillShow` | bool | Show |
| `fillColor` | fill | Color |
| `fillTransparency` | numeric | Transparency |
| `backgroundShow` | bool | Show |
| `backgroundColor` | fill | Color |
| `backgroundTransparency` | numeric | Transparency |
| `matchTileBackground` | bool | Match tile background |
| `borderShow` | bool | Show |
| `borderColor` | fill | Color |
| `borderWidth` | numeric | Width |
| `borderTransparency` | numeric | Transparency |
| `shadowShow` | bool | Show |
| `shadowColor` | fill | Color |
| `shadowTransparency` | numeric | Transparency |
| `shadowBlur` | numeric | Blur |
| `shadowOffset` | enum: `inside`, `outside` | Shadow position |
| `shadowPosition` | enum: `topLeft`, `top`, `topRight`, `left`, `center`, `right`, `bottomLeft`, `bottom`, `bottomRight` | Position |
| `glowShow` | bool | Show |
| `glowColor` | fill | Color |
| `glowTransparency` | numeric | Transparency |
| `glowBlur` | numeric | Blur |
| `glowOffset` | enum: `inside`, `outside` | Shadow position |
| `glowPosition` | enum: `topLeft`, `top`, `topRight`, `left`, `center`, `right`, `bottomLeft`, `bottom`, `bottomRight` | Position |

## `background`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `color` | fill | Color: The background color for the visual |
| `transparency` | numeric | Transparency: Background color transparency |

## `border`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `color` | fill | Color |
| `radius` | numeric | Radius |
| `width` | numeric | Width |

## `divider`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `width` | numeric | Width |
| `color` | fill | Color |
| `style` | enum: `solid`, `dashed`, `dotted` | Line style |
| `ignorePadding` | bool | Ignore padding |

## `dropShadow`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `preset` | enum: `BottomRight`, `Bottom`, `BottomLeft`, `CenterRight`, `Center`, `CenterLeft`, `TopRight`, `Top`, `TopLeft`, `Custom` | Preset |
| `position` | enum: `Outer`, `Inner` | Shadow position |
| `color` | fill | Color |
| `transparency` | numeric | Transparency |
| `shadowSpread` | numeric | Size |
| `shadowBlur` | numeric | Blur |
| `angle` | numeric | Angle |
| `shadowDistance` | numeric | Distance |

## `general`

| Property | Type | Meaning |
| --- | --- | --- |
| `x` | numeric | X Position |
| `y` | numeric | Y Position |
| `width` | numeric | Width |
| `height` | numeric | Height |
| `altText` | formatting | Alt text |
| `allowBinnedLineSample` | bool | High density sampling |
| `allowOverlappingPointsSample` | bool | High density sampling |
| `keepLayerOrder` | bool | Maintain layer order: Maintain layer order in reading view, even when selected |

## `lockAspect`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |

## `padding`

| Property | Type | Meaning |
| --- | --- | --- |
| `top` | numeric | Top padding |
| `bottom` | numeric | Bottom padding |
| `left` | numeric | Left padding |
| `right` | numeric | Right padding |

## `spacing`

| Property | Type | Meaning |
| --- | --- | --- |
| `customizeSpacing` | bool | Customize spacing |
| `verticalSpacing` | numeric | Space between label and value |
| `spaceBelowTitle` | numeric | Space below title |
| `spaceBelowSubTitle` | numeric | Space below subtitle |
| `spaceBelowTitleArea` | numeric | Space below title area |
| `spaceAbovePlotArea` | numeric | Space above plot area |
| `spaceAboveDivider` | numeric | Space above divider |
| `spaceAboveSubtitle` | numeric | Space above subtitle |

## `stylePreset`

| Property | Type | Meaning |
| --- | --- | --- |
| `name` | formatting | Style |

## `subTitle`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `text` | text | Title text: The name of the visual |
| `heading` | enum: `Normal`, `Heading2`, `Heading3`, `Heading4`, `Heading5`, `Heading6` | Title heading: Set the heading tag for your visual titles to help with screen reader accessibility. This won't impact the visual styling of your titles. |
| `titleWrap` | bool | Word wrap |
| `fontColor` | fill | Font color: Font color for the title |
| `alignment` | formatting | Alignment: Alignment position for the title |
| `fontSize` | formatting | Text size: Font size for the title |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `fontFamily` | formatting | Font family |

## `title`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `text` | text | Title text: The name of the visual |
| `heading` | enum: `Normal`, `Heading2`, `Heading3`, `Heading4`, `Heading5`, `Heading6` | Title heading: Set the heading tag for your visual titles to help with screen reader accessibility. This won't impact the visual styling of your titles. |
| `titleWrap` | bool | Word wrap |
| `fontColor` | fill | Font color: Font color for the title |
| `background` | fill | Background color: Background color for the title |
| `alignment` | formatting | Alignment: Alignment position for the title |
| `fontSize` | formatting | Text size: Font size for the title |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `fontFamily` | formatting | Font family |

## `visualHeader`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `background` | fill | Background color: The background color for the visual header |
| `border` | fill | Border |
| `transparency` | numeric | Transparency: Set transparency for visual header background |
| `foreground` | fill | Icon color: The color for the visual header icons |
| `showVisualInformationButton` | bool | Visual information icon: Select to turn on visual information icon. Changes to the visual header icon's visibility will only be applied in reading view. |
| `showVisualWarningButton` | bool | Visual warning icon: Select to turn on visual warning icon. Changes to the visual header icon's visibility will only be applied in reading view. |
| `showVisualErrorButton` | bool | Visual error icon: Select to turn on visual error icon. Changes to the visual header icon's visibility will only be applied in reading view. |
| `showDrillRoleSelector` | bool | Drill on dropdown: Select to turn on drill on dropdown. Changes to the visual header icon's visibility will only be applied in reading view. |
| `showDrillUpButton` | bool | Drill up icon: Select to turn on drill up icon. Changes to the visual header icon's visibility will only be applied in reading view. |
| `showDrillToggleButton` | bool | Drill down icon: Select to turn on drill down icon. Changes to the visual header icon's visibility will only be applied in reading view. |
| `showDrillDownLevelButton` | bool | Show next level icon: Select to turn on show next level icon. Changes to the visual header icon's visibility will only be applied in reading view. |
| `showDrillDownExpandButton` | bool | Expand to next level icon: Select to turn on expand to next level icon. Changes to the visual header icon's visibility will only be applied in reading view. |
| `showPinButton` | bool | Pin icon: Select to turn on pin icon. Changes to the visual header icon's visibility will only be applied in reading view. |
| `showFilterRestatementButton` | bool | Filter icon: Turn on the filter icon to show users a summary of the visual-level filters applied to each visual. |
| `showFocusModeButton` | bool | Focus mode icon: Select to turn on focus mode icon. Changes to the visual header icon's visibility will only be applied in reading view. |
| `showCopyVisualImageButton` | bool | Copy icon: Turn on the copy icon to allow people in reading view to copy visuals and paste them elsewhere |
| `showSeeDataLayoutToggleButton` | bool | See data layout icon: Select to turn on See Data layout icon. Changes to the visual header icon's visibility will only be applied in reading view. |
| `showOptionsMenu` | bool | More options icon: Select to turn on more options icon. Changes to the visual header icon's visibility will only be applied in reading view. |
| `showCommentButton` | bool | Comment button: Select to show comment indicator button. Changes to the visual header icon's visibility will only be applied in reading view. |
| `showTooltipButton` | bool | Visual header tooltip icon: Select to show the visual header tooltip icon |
| `showPersonalizeVisualButton` | bool | Personalize visual: Allow report readers to personalize this visual to suit their needs. |
| `showSmartNarrativeButton` | bool | Smart narrative: Select to turn on smart narrative icon. |
| `showSetAlertButton` | bool | Set alert button: Turn on the set alert icon to allow people to create an alert on a measure in the visual. Changes to the visual header icon's visibility will only be applied in reading view. |
| `showFollowVisualButton` | bool | Follow visual button: Turn on the follow visual icon to allow people to get alerts whenever a measure changes in the visual. Changes to the visual header icon's visibility will only be applied in reading view. |
| `showCopilotSummaryButton` | bool | Copilot summary: Select to show the Copilot summary icon |

## `visualHeaderTooltip`

| Property | Type | Meaning |
| --- | --- | --- |
| `type` | enum: `Default`, `Canvas` | Type |
| `section` | unknown | Page: Choose the page you want to use for your tooltip |
| `text` | text | Tooltip text: Write the custom tooltip that will show up when a report page tooltip hasn't been chosen or isn't supported |
| `titleFontColor` | fill | Color: Font color for the tooltip |
| `fontSize` | formatting | Text size: Font size for the tooltip |
| `fontFamily` | formatting | Font family: Font family for the tooltip |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `background` | fill | Background color: Background color for the tooltip |
| `transparency` | numeric | Transparency: Set transparency for the tooltip background |
| `themedTitleFontColor` | fill | Color: Font color for the tooltip |
| `themedBackground` | fill | Background color: Background color for the tooltip |

## `visualLink`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `type` | enum: `Back`, `Bookmark`, `Drillthrough`, `PageNavigation`, `Qna`, `WebUrl`, `ApplyAllSlicers`, `ClearAllSlicers`, `DataFunction` | Type: Choose what action will occur when this element is selected. |
| `bookmark` | unknown | Bookmark: Choose which bookmark will open when this element is selected. |
| `disabledTooltip` | text | Disabled tooltip |
| `drillthroughSection` | unknown | Destination: Select a single destination or use conditional formatting for custom destination logic, such as multi-destination support. |
| `enabledTooltip` | text | Enabled tooltip |
| `qna` | unknown |  |
| `suppressDefaultTooltip` | bool | No tooltips |
| `showDefaultTooltip` | bool | Show tooltips |
| `navigationSection` | unknown | Destination: Select a single destination or use conditional formatting for custom destination logic, such as multi-destination support. |
| `tooltip` | text | Tooltip: Write the custom tooltip that will show when users hover over this element. |
| `tooltipPlaceholderText` | text | Placeholder for tooltip |
| `webUrl` | unknown | Web URL |
| `dataFunction` | unknown | Data function |

## `visualTooltip`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `type` | enum: `Default`, `Canvas` | Type: Allows report pages to be used as tooltips for this visual |
| `section` | unknown | Page: Choose the page you want to use for your tooltip |
| `showActionsInTooltips` | bool | Actions: Add drill options within tooltips |
| `titleFontColor` | fill | Label text color: Text color for the tooltip label |
| `valueFontColor` | fill | Value text color: Text color for the tooltip value |
| `fontSize` | formatting | Text size: Font size for the tooltip |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `fontFamily` | formatting | Font family: Font family for the tooltip |
| `background` | fill | Background color: Background color for the tooltip |
| `transparency` | numeric | Transparency: Set transparency for the tooltip background |
| `actionFontColor` | fill | Drill text and icon color: Color for drill icon and text |
| `themedTitleFontColor` | fill | Label text color: Text color for the tooltip label |
| `themedBackground` | fill | Background color: Background color for the tooltip |
| `themedValueFontColor` | fill | Value text color: Text color for the tooltip value |
| `showTooltipFieldsOnly` | bool | Tooltip fields only: Include only the fields you've explicitly added to Tooltips in the Build visual pane |
| `showSentenceFormat` | bool | Sentence format only: Display tooltips using your sentence template |
| `sentenceTemplate` | text | Sentence template: A template string with {placeholder} tokens that are replaced with tooltip values |
| `showChartSpecificTooltips` | bool | Chart-specific tooltips: Show chart-specific tooltips |
| `showValuesInBold` | bool | Bold values: Show sentence values in bold |
