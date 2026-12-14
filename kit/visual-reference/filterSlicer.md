# `filterSlicer`

## Fields (keys under `query.queryState`)

| Key | Name in Desktop | Accepts | Required | Max fields | Purpose |
| --- | --- | --- | --- | --- | --- |
| `Values` | Field | Grouping | **Yes** | no limit listed | The field to display |

## Formatting (keys under `visual.objects`)

### `general`

| Property | Type | Meaning |
| --- | --- | --- |
| `responsive` | bool | Responsive: The visual will adapt to size changes |
| `filter` | unknown |  |
| `selfFilter` | unknown |  |
| `defaultValue` | unknown |  |
| `formatString` | formatting |  |
| `outlineColor` | fill | Outline color: Color of the outline |
| `outlineWeight` | numeric | Outline weight: Thickness of the outline in pixels |
| `orientation` | enum: `0`, `1` | Orientation |
| `count` | integer |  |
| `selfFilterEnabled` | unknown |  |

### `dropdown`

| Property | Type | Meaning |
| --- | --- | --- |
| `borderColor` | fill | Color |
| `borderRadius` | integer | Rounded corners |
| `borderIndividualCorners` | bool | Individual corners |
| `borderTopLeftCorner` | integer | Top left corner |
| `borderTopRightCorner` | integer | Top right corner |
| `borderBottomLeftCorner` | integer | Bottom left corner |
| `borderBottomRightCorner` | integer | Bottom right corner |
| `iconTransparency` | numeric | Transparency |
| `iconColor` | fill | Color |
| `accentBarShow` | bool | Show |
| `accentBarColor` | fill | Color |
| `accentBarWidth` | numeric | Width |
| `accentBarTransparency` | numeric | Transparency |
| `accentBarPosition` | enum: `Left`, `Right`, `Bottom`, `Top` | Position |

### `data`

| Property | Type | Meaning |
| --- | --- | --- |
| `startDate` | unknown |  |
| `endDate` | unknown |  |
| `numericStart` | numeric |  |
| `numericEnd` | numeric |  |
| `relativeRange` | enum: `Last`, `Next`, `This` |  |
| `relativePeriod` | enum: `None`, `Days`, `Weeks`, `Calendar Weeks`, `Months`, `Calendar Months`, `Years`, `Calendar Years` |  |
| `relativeTimePeriod` | enum: `None`, `Minutes`, `Hours` |  |
| `relativeDuration` | numeric |  |
| `mode` | enum: `VerticalList`, `HorizontalList`, `Between`, `Before`, `After`, `Basic`, `Dropdown`, `Relative`, `Single`, `RelativeTime`, `RelativeDatePicker` | Style |
| `isInvertedSelectionMode` | bool |  |

### `selection`

| Property | Type | Meaning |
| --- | --- | --- |
| `selectAllCheckboxEnabled` | bool | Show "Select all" option: Show "Select all" as an option in the slicer. This selects all the values in the slicer so you can unselect them one by one to create an "is not" type filter. |
| `singleSelect` | bool | Multi-select with CTRL: Allow multiple selections in check boxes only when CTRL or Command + click is used |
| `strictSingleSelect` | bool | Single select: Force Selection ensures only one item can be chosen at a time. If no item is selected, the first available will be automatically chosen. |
| `singleDate` | bool | Single date: Limit the selection to a single date. Range selection is disabled and relative options are restricted to whole days. |

### `selectionIcon`

| Property | Type | Meaning |
| --- | --- | --- |
| `color` | fill | Color |

### `header`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `text` | text | Title text: The name of the visual |
| `fontFamily` | formatting | Font family |
| `textSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `fontColor` | fill | Font color |
| `background` | fill | Background color |
| `outlineStyle` | unknown | Outline |
| `showRestatement` | bool | Show summary |

### `pendingChangesIcon`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `color` | fill | Color |
| `transparency` | numeric | Transparency: Background color transparency |
| `position` | enum: `custom`, `left`, `right`, `above`, `below` | Position |
| `size` | numeric | Size |
| `showTooltip` | bool | Show tooltip |
| `tooltipText` | text | Tooltip text |
| `tooltipLabel` | text | Label text |

### `searchBox`

| Property | Type | Meaning |
| --- | --- | --- |
| `outlineStyle` | unknown | Outline |
| `borderColor` | fill | Outline color: Color of the outline |
| `background` | fill | Background |

### `items`

| Property | Type | Meaning |
| --- | --- | --- |
| `fontFamily` | formatting | Font family |
| `textSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `fontColor` | fill | Font color |
| `background` | fill | Background color |
| `outlineStyle` | unknown | Outline |
| `expandCollapseToggleType` | enum: `0`, `1`, `2` | Expand/collapse icon |
| `expandCollapseIconColor` | fill | Color |
| `steppedLayoutIndentation` | numeric | Stepped layout indentation |
| `padding` | numeric | Padding |
| `accessibilityContrastProperties` | bool |  |

### `date`

| Property | Type | Meaning |
| --- | --- | --- |
| `fontFamily` | formatting | Font family |
| `textSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `fontColor` | fill | Font color |
| `background` | fill | Background color |
| `hideDatePickerButton` | bool |  |

### `numericInputStyle`

| Property | Type | Meaning |
| --- | --- | --- |
| `fontFamily` | formatting | Font family |
| `textSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `fontColor` | fill | Font color |
| `background` | fill | Background color |

### `slider`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `color` | fill | Color |
| `handleFillColor` | fill | Fill color: Fill color for slider handles |
| `handleBorderColor` | fill | Border: Border color for slider handles |
| `handleSize` | numeric | Size: Size of slider handles |
| `handleWidth` | numeric | Width: Width of slider handles |
| `handleHeight` | numeric | Height: Height of slider handles |
| `secondaryLineColor` | fill | Color: Color for the full track, non-selected bar behind the selected range |

### `dateRange`

| Property | Type | Meaning |
| --- | --- | --- |
| `includeToday` | bool | Include today |
| `anchorDate` | unknown | Anchor date: Select a date to reference when filtering visuals by a relative range of time. If an anchor date isn't specified, we'll use the current date. |

### `calendarButton`

| Property | Type | Meaning |
| --- | --- | --- |
| `iconColor` | fill | Color |
| `iconTransparency` | numeric | Transparency |
| `iconSize` | formatting | Icon size |
| `cornerRadius` | integer | Rounded corners |
| `individualCorners` | bool | Individual corners |
| `cornerTopLeft` | integer | Top left corner |
| `cornerTopRight` | integer | Top right corner |
| `cornerBottomLeft` | integer | Bottom left corner |
| `cornerBottomRight` | integer | Bottom right corner |
| `backgroundShow` | bool | Show |
| `backgroundColor` | fill | Color: Background color |
| `backgroundTransparency` | numeric | Transparency: Background color transparency |
| `strokeShow` | bool | Show |
| `strokeColor` | fill | Color |
| `strokeTransparency` | numeric | Transparency |
| `strokeWidth` | numeric | Outline weight: Thickness of the outline in pixels |
| `strokePattern` | enum: `solid`, `dashed`, `dotted` | Line style |

### `dateRangeText`

| Property | Type | Meaning |
| --- | --- | --- |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `color` | fill | Color |
| `transparency` | numeric | Transparency |

### `relativeText`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `color` | fill | Color |
| `transparency` | numeric | Transparency |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
