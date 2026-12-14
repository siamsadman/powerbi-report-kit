# `textSlicer`

## Fields (keys under `query.queryState`)

| Key | Name in Desktop | Accepts | Required | Max fields | Purpose |
| --- | --- | --- | --- | --- | --- |
| `Values` | Field | Grouping | **Yes** | 1 | The field to display |

## Formatting (keys under `visual.objects`)

### `general`

| Property | Type | Meaning |
| --- | --- | --- |
| `formatString` | formatting |  |
| `filter` | unknown |  |
| `selectedValues` | unknown |  |

### `slicerSettings`

| Property | Type | Meaning |
| --- | --- | --- |
| `multiselect` | bool | Accept multiple values |
| `numericInputOnly` | bool | Numeric input only |

### `dropdown`

| Property | Type | Meaning |
| --- | --- | --- |
| `filterMode` | enum: `Filter_Contains_All`, `Filter_Contains_Any`, `Filter_Does_Not_Contain_Any`, `Filter_Starts_With_Any`, `Filter_Does_Not_Start_With_Any`, `Filter_Is_Any`, `Filter_Is_Not_Any` |  |

### `filterOperator`

| Property | Type | Meaning |
| --- | --- | --- |
| `showText` | bool | Show |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `fontColor` | fill | Color |
| `fontTransparency` | numeric | Transparency |
| `iconColor` | fill | Color |
| `iconTransparency` | numeric | Transparency |
| `iconSize` | formatting | Icon size |
| `backShow` | bool | Show |
| `backColor` | fill | Color |
| `backTransparency` | numeric | Transparency |
| `borderShow` | bool | Show |
| `borderColor` | fill | Color |
| `borderTransparency` | numeric | Transparency |
| `borderWidth` | numeric | Width |
| `cornerRadius` | integer | Rounded corners |
| `individualCorners` | bool | Individual corners |
| `cornerTopLeft` | integer | Top left corner |
| `cornerTopRight` | integer | Top right corner |
| `cornerBottomLeft` | integer | Bottom left corner |
| `cornerBottomRight` | integer | Bottom right corner |

### `inputText`

| Property | Type | Meaning |
| --- | --- | --- |
| `placeholder` | text | Placeholder |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `fontColor` | fill | Color |
| `fontTransparency` | numeric | Transparency |
| `dismissColor` | fill | Color |
| `dismissTransparency` | numeric | Transparency |
| `dismissSize` | formatting | Icon size |
| `dismissSpacing` | integer | Spacing |
| `pillHorizontalPosition` | enum: `left`, `right` | Horizontal position: Set the horizontal position for the reference line data label |
| `dismissPosition` | enum: `left`, `right` | Horizontal position: Set the horizontal position for the reference line data label |
| `paddingTop` | integer | Top margin |
| `paddingRight` | integer | Right margin |
| `paddingBottom` | integer | Bottom margin |
| `paddingLeft` | integer | Left margin |
| `backShow` | bool | Show |
| `backColor` | fill | Color |
| `backTransparency` | numeric | Transparency |
| `borderShow` | bool | Show |
| `borderColor` | fill | Color |
| `borderTransparency` | numeric | Transparency |
| `borderWidth` | numeric | Width |
| `pillCornerRadius` | integer | Rounded corners |
| `pillIndividualCorners` | bool | Individual corners |
| `pillCornerTopLeft` | integer | Top left corner |
| `pillCornerTopRight` | integer | Top right corner |
| `pillCornerBottomLeft` | integer | Bottom left corner |
| `pillCornerBottomRight` | integer | Bottom right corner |

### `applyButton`

| Property | Type | Meaning |
| --- | --- | --- |
| `iconColor` | fill | Color |
| `iconTransparency` | numeric | Transparency |
| `iconSize` | formatting | Icon size |
| `paddingTop` | integer | Top margin |
| `paddingRight` | integer | Right margin |
| `paddingBottom` | integer | Bottom margin |
| `paddingLeft` | integer | Left margin |
| `backShow` | bool | Show |
| `backColor` | fill | Color |
| `backTransparency` | numeric | Transparency |
| `borderShow` | bool | Show |
| `borderColor` | fill | Color |
| `borderTransparency` | numeric | Transparency |
| `borderWidth` | numeric | Width |
| `spacing` | integer | Spacing |

### `inputTextBox`

| Property | Type | Meaning |
| --- | --- | --- |
| `paddingTop` | integer | Top margin |
| `paddingRight` | integer | Right margin |
| `paddingBottom` | integer | Bottom margin |
| `paddingLeft` | integer | Left margin |
| `backShow` | bool | Show |
| `backColor` | fill | Color |
| `backTransparency` | numeric | Transparency |
| `borderShow` | bool | Show |
| `borderColor` | fill | Color |
| `borderTransparency` | numeric | Transparency |
| `borderWidth` | numeric | Width |
| `accentBarShow` | bool | Show |
| `accentBarPosition` | enum: `--accent-bar-top`, `--accent-bar-right`, `--accent-bar-bottom`, `--accent-bar-left` | Position |
| `accentBarColor` | fill | Color |
| `accentBarTransparency` | numeric | Transparency |
| `accentBarWidth` | numeric | Width |
| `containerCornerRadius` | integer | Rounded corners |
| `containerIndividualCorners` | bool | Individual corners |
| `containerCornerTopLeft` | integer | Top left corner |
| `containerCornerTopRight` | integer | Top right corner |
| `containerCornerBottomLeft` | integer | Bottom left corner |
| `containerCornerBottomRight` | integer | Bottom right corner |
| `placeholder` | text | Placeholder |
| `placeholderFontFamily` | formatting | Font family |
| `placeholderFontSize` | formatting | Text size |
| `placeholderBold` | bool | Bold |
| `placeholderItalic` | bool | Italic |
| `placeholderUnderline` | bool | Underline |
| `placeholderFontColor` | fill | Color |
| `placeholderFontTransparency` | numeric | Transparency |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
