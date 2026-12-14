# Theme settings for pages and all visuals

Generated from Microsoft's theme schema 2.160, the version that matches Power BI Desktop 2.160 (December 2026). How to use them: [theme-files.md](theme-files.md).

## Pages and the filter pane

Under `visualStyles` > `page` > `*`.

### `background` (Page background)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `color` | colour | Color |
| `image` | object (`image`) |  |
| `transparency` | number | Transparency |

### `displayArea` (Page alignment)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `verticalAlignment` | one of `Top`, `Middle` | Vertical alignment |

### `filterCard` (Filter cards)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `$id` | one of `Available`, `Applied`, or your own id |  |
| `backgroundColor` | colour | Background color |
| `border` | true/false | Border |
| `borderColor` | colour | Border color |
| `fontFamily` | text | Font family |
| `foregroundColor` | colour | Font and icon color |
| `inputBoxColor` | colour | Input box color |
| `textSize` | whole number | Text size |
| `transparency` | whole number | Transparency |

### `outspace` (Wallpaper)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `color` | colour | Color |
| `image` | object (`image`) |  |
| `transparency` | number | Transparency |

### `outspacePane` (Filter pane)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `backgroundColor` | colour | Background color |
| `border` | true/false | Border |
| `borderColor` | colour | Border color |
| `checkboxAndApplyColor` | colour | Checkbox and Apply color |
| `fontFamily` | text | Font family |
| `foregroundColor` | colour | Font and icon color |
| `headerSize` | whole number | Header text size |
| `inputBoxColor` | colour | Input box color |
| `searchTextSize` | whole number | Search text size |
| `titleSize` | whole number | Title text size |
| `transparency` | number | Transparency |
| `width` | whole number | Width |

### `pageInformation` (Page information)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `pageInformationAltName` | text | Add alternate names separated by commas |
| `pageInformationName` | text | Name |
| `pageInformationQnaPodEnabled` | true/false | Q&A |
| `pageInformationType` | true/false | Allow use as tooltip |

### `pageRefresh` (Page refresh)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `duration` | text | Refresh this page every |
| `refreshType` | one of `APR` (Auto page refresh), `CDM` (Change detection) | Refresh type |
| `show` | true/false | Show |

### `pageSize` (Canvas settings)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `pageSizeHeight` | number | Height |
| `pageSizeTypes` | one of `Widescreen` (16:9), `Standard` (4:3), `Letter`, `Tooltip`, `Custom` | Type |
| `pageSizeWidth` | number | Width |

### `personalizeVisual` (Personalize visual)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `perspectiveRef` | text | Report-reader perspective |
| `show` | true/false | Show |

## Report

Under `visualStyles` > `report` > `*`.

### `outspacePane` (Filter pane)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `expanded` | true/false |  |
| `visible` | true/false |  |

### `section` (Page alignment)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `verticalAlignment` | one of `Top`, `Middle` |  |

## Filters

Under `visualStyles` > `filter` > `*`.

### `general`

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `isInvertedSelectionMode` | true/false |  |
| `requireSingleSelect` | true/false |  |

## Groups

Under `visualStyles` > `group` > `*`.

### `background` (Background)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `color` | colour | Color |
| `show` | true/false | Show |
| `transparency` | number | Transparency |

### `general` (General)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `altText` | text | Alt text |
| `height` | number | Height |
| `width` | number | Width |
| `x` | number | X Position |
| `y` | number | Y Position |

### `lockAspect` (Lock aspect)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `show` | true/false | Show |

## Every visual

Under `visualStyles` > `*` (all visuals) or one visual name > `*` or a preset name.

### `actionButtonSection` (Action buttons)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `alignment` | one of `left`, `center`, `right` | Horizontal alignment |
| `backgroundColor` | colour | Color |
| `backgroundShow` | true/false | Show |
| `backgroundTransparency` | number | Transparency |
| `borderColor` | colour | Color |
| `borderShow` | true/false | Show |
| `borderTransparency` | number | Transparency |
| `borderWidth` | number | Width |
| `displayIconOnly` | true/false | Display icon only |
| `dividerColor` | colour | Color |
| `dividerIgnorePadding` | true/false | Ignore padding |
| `dividerShow` | true/false | Show |
| `dividerStyle` | one of `solid`, `dashed`, `dotted` | Line style |
| `dividerTransparency` | number | Transparency |
| `dividerWidth` | number | Width |
| `fillColor` | colour | Color |
| `fillShow` | true/false | Show |
| `fillTransparency` | number | Transparency |
| `glowBlur` | number | Blur |
| `glowColor` | colour | Color |
| `glowOffset` | one of `inside`, `outside` | Shadow position |
| `glowPosition` | one of `topLeft`, `top`, `topRight`, `left`, `center`, `right`, `bottomLeft`, `bottom`, `bottomRight` | Position |
| `glowShow` | true/false | Show |
| `glowTransparency` | number | Transparency |
| `iconColor` | colour | Color |
| `iconIndividualPadding` | true/false | Individual padding |
| `iconPadding` | number | Uniform padding |
| `iconPaddingBottom` | number | Bottom padding |
| `iconPaddingLeft` | number | Left padding |
| `iconPaddingRight` | number | Right padding |
| `iconPaddingTop` | number | Top padding |
| `iconShow` | true/false | Show |
| `iconSize` | number | Icon size |
| `iconTransparency` | number | Transparency |
| `individualPadding` | true/false | Customize padding |
| `labelBold` | true/false | Bold |
| `labelColor` | colour | Color |
| `labelFontFamily` | text | Font family |
| `labelFontSize` | number, 8 to 60 | Text size |
| `labelIndividualPadding` | true/false | Individual padding |
| `labelItalic` | true/false | Italic |
| `labelPadding` | number | Uniform padding |
| `labelPaddingBottom` | number | Bottom padding |
| `labelPaddingLeft` | number | Left padding |
| `labelPaddingRight` | number | Right padding |
| `labelPaddingTop` | number | Top padding |
| `labelTransparency` | number | Transparency |
| `labelUnderline` | true/false | Underline |
| `matchTileBackground` | true/false | Match tile background |
| `padding` | number | Padding |
| `paddingBottom` | number | Bottom padding |
| `paddingLeft` | number | Left padding |
| `paddingRight` | number | Right padding |
| `paddingTop` | number | Top padding |
| `position` | one of `withinTitle`, `aboveTitle`, `belowTitle` | Position |
| `positionShow` | true/false | Show |
| `sectionIndividualPadding` | true/false | Individual padding |
| `sectionPadding` | number | Uniform padding |
| `sectionPaddingBottom` | number | Bottom padding |
| `sectionPaddingLeft` | number | Left padding |
| `sectionPaddingRight` | number | Right padding |
| `sectionPaddingTop` | number | Top padding |
| `shadowBlur` | number | Blur |
| `shadowColor` | colour | Color |
| `shadowOffset` | one of `inside`, `outside` | Shadow position |
| `shadowPosition` | one of `topLeft`, `top`, `topRight`, `left`, `center`, `right`, `bottomLeft`, `bottom`, `bottomRight` | Position |
| `shadowShow` | true/false | Show |
| `shadowTransparency` | number | Transparency |
| `show` | true/false | Show |
| `spaceAboveTitle` | number | Space above title |

### `background` (Background)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `color` | colour | Color |
| `show` | true/false | Show |
| `transparency` | number | Transparency |

### `border` (Border)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `color` | colour | Color |
| `radius` | number | Radius |
| `show` | true/false | Show |
| `width` | number | Width |

### `divider` (Divider)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `color` | colour | Color |
| `ignorePadding` | true/false | Ignore padding |
| `show` | true/false | Show |
| `style` | one of `solid`, `dashed`, `dotted` | Line style |
| `width` | number | Width |

### `dropShadow` (Shadow)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `angle` | number | Angle |
| `color` | colour | Color |
| `position` | one of `Outer` (Outside), `Inner` (Inside) | Shadow position |
| `preset` | one of `BottomRight`, `Bottom`, `BottomLeft`, `CenterRight` (Right), `Center`, `CenterLeft` (Left), `TopRight`, `Top`, `TopLeft`, `Custom` | Preset |
| `shadowBlur` | number | Blur |
| `shadowDistance` | number | Distance |
| `shadowSpread` | number | Size |
| `show` | true/false | Show |
| `transparency` | number | Transparency |

### `general` (General)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `allowBinnedLineSample` | true/false | High density sampling |
| `allowOverlappingPointsSample` | true/false | High density sampling |
| `altText` | text | Alt text |
| `height` | number | Height |
| `keepLayerOrder` | true/false | Maintain layer order |
| `width` | number | Width |
| `x` | number | X Position |
| `y` | number | Y Position |

### `lockAspect` (Lock aspect)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `show` | true/false | Show |

### `padding` (Padding)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `bottom` | number | Bottom padding |
| `left` | number | Left padding |
| `right` | number | Right padding |
| `top` | number | Top padding |

### `spacing`

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `customizeSpacing` | true/false | Customize spacing |
| `spaceAboveDivider` | number | Space above divider |
| `spaceAbovePlotArea` | number | Space above plot area |
| `spaceAboveSubtitle` | number | Space above subtitle |
| `spaceBelowSubTitle` | number | Space below subtitle |
| `spaceBelowTitle` | number | Space below title |
| `spaceBelowTitleArea` | number | Space below title area |
| `verticalSpacing` | number | Space between label and value |

### `stylePreset` (Style)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `name` | text | Style |
| `presetName` | text | Save current formatting as |

### `subTitle` (Subtitle)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `alignment` | one of `left`, `center`, `right` | Alignment |
| `bold` | true/false | Bold |
| `fontColor` | colour | Font color |
| `fontFamily` | text | Font family |
| `fontSize` | number, 8 to 60 | Text size |
| `heading` | one of `Normal`, `Heading2`, `Heading3`, `Heading4`, `Heading5`, `Heading6` | Title heading |
| `italic` | true/false | Italic |
| `show` | true/false | Show |
| `text` | text | Title text |
| `titleWrap` | true/false | Word wrap |
| `underline` | true/false | Underline |

### `title` (Title)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `alignment` | one of `left`, `center`, `right` | Alignment |
| `background` | colour | Background color |
| `bold` | true/false | Bold |
| `fontColor` | colour | Font color |
| `fontFamily` | text | Font family |
| `fontSize` | number, 8 to 60 | Text size |
| `heading` | one of `Normal`, `Heading2`, `Heading3`, `Heading4`, `Heading5`, `Heading6` | Title heading |
| `italic` | true/false | Italic |
| `show` | true/false | Show |
| `text` | text | Title text |
| `titleWrap` | true/false | Word wrap |
| `underline` | true/false | Underline |

### `visualHeader` (Visual header)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `background` | colour | Background color |
| `border` | colour | Border |
| `foreground` | colour | Icon color |
| `show` | true/false | Show |
| `showCommentButton` | true/false | Comment button |
| `showCopilotSummaryButton` | true/false | Copilot summary |
| `showCopyVisualImageButton` | true/false | Copy icon |
| `showDrillDownExpandButton` | true/false | Expand to next level icon |
| `showDrillDownLevelButton` | true/false | Show next level icon |
| `showDrillRoleSelector` | true/false | Drill on dropdown |
| `showDrillToggleButton` | true/false | Drill down icon |
| `showDrillUpButton` | true/false | Drill up icon |
| `showFilterRestatementButton` | true/false | Filter icon |
| `showFocusModeButton` | true/false | Focus mode icon |
| `showFollowVisualButton` | true/false | Follow visual button |
| `showOptionsMenu` | true/false | More options icon |
| `showPersonalizeVisualButton` | true/false | Personalize visual |
| `showPinButton` | true/false | Pin icon |
| `showSeeDataLayoutToggleButton` | true/false | See data layout icon |
| `showSetAlertButton` | true/false | Set alert button |
| `showSmartNarrativeButton` | true/false | Smart narrative |
| `showTooltipButton` | true/false | Visual header tooltip icon |
| `showVisualErrorButton` | true/false | Visual error icon |
| `showVisualInformationButton` | true/false | Visual information icon |
| `showVisualWarningButton` | true/false | Visual warning icon |
| `transparency` | number | Transparency |

### `visualHeaderTooltip` (Visual header tooltip)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `background` | colour | Background color |
| `bold` | true/false | Bold |
| `fontFamily` | text | Font family |
| `fontSize` | number, 8 to 60 | Text size |
| `italic` | true/false | Italic |
| `section` | text | Page |
| `text` | text | Tooltip text |
| `themedBackground` | colour | Background color |
| `themedTitleFontColor` | colour | Color |
| `titleFontColor` | colour | Color |
| `transparency` | number | Transparency |
| `type` | one of `Default` (Text), `Canvas` (Report page) | Type |
| `underline` | true/false | Underline |

### `visualLink` (Action)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `bookmark` | text | Bookmark |
| `dataFunction` | object (`itemLocation`) | Data function |
| `disabledTooltip` | text | Disabled tooltip |
| `drillthroughSection` | text | Destination |
| `enabledTooltip` | text | Enabled tooltip |
| `navigationSection` | text | Destination |
| `show` | true/false | Show |
| `showDefaultTooltip` | true/false | Show tooltips |
| `suppressDefaultTooltip` | true/false | No tooltips |
| `tooltip` | text | Tooltip |
| `tooltipPlaceholderText` | text | Placeholder for tooltip |
| `type` | one of `Back`, `Bookmark`, `Drillthrough`, `PageNavigation`, `Qna` (Q&A (retiring Feb 2027)), `WebUrl`, `ApplyAllSlicers`, `ClearAllSlicers`, `DataFunction` | Type |
| `webUrl` | text | Web URL |

### `visualTooltip` (Tooltip)

| Setting | Value | Name in Desktop |
| --- | --- | --- |
| `actionFontColor` | colour | Drill text and icon color |
| `background` | colour | Background color |
| `bold` | true/false | Bold |
| `fontFamily` | text | Font family |
| `fontSize` | number, 8 to 60 | Text size |
| `italic` | true/false | Italic |
| `section` | text | Page |
| `sentenceTemplate` | text | Sentence template |
| `show` | true/false | Show |
| `showActionsInTooltips` | true/false | Actions |
| `showChartSpecificTooltips` | true/false | Chart-specific tooltips |
| `showSentenceFormat` | true/false | Sentence format only |
| `showTooltipFieldsOnly` | true/false | Tooltip fields only |
| `showValuesInBold` | true/false | Bold values |
| `themedBackground` | colour | Background color |
| `themedTitleFontColor` | colour | Label text color |
| `themedValueFontColor` | colour | Value text color |
| `titleFontColor` | colour | Label text color |
| `transparency` | number | Transparency |
| `type` | one of `Default`, `Canvas` (Report page) | Type |
| `underline` | true/false | Underline |
| `valueFontColor` | colour | Value text color |
