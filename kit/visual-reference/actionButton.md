# `actionButton`

## Fields (keys under `query.queryState`)

None. This visual takes no data fields.

## Formatting (keys under `visual.objects`)

### `fill`

Needs an entry with `"selector": { "id": "default" }`.

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `fillColor` | fill | Fill color |
| `transparency` | numeric | Transparency: Background color transparency |
| `image` | image |  |

### `outline`

Needs an entry with `"selector": { "id": "default" }`.

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `lineColor` | fill | Outline color: Color of the outline |
| `transparency` | numeric | Transparency: Set transparency for line color |
| `weight` | numeric | Outline weight: Thickness of the outline in pixels |

### `text`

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
| `text` | text | Text |
| `verticalAlignment` | formatting | Vertical alignment |
| `horizontalAlignment` | formatting | Horizontal alignment |
| `leftMargin` | integer | Left margin |
| `rightMargin` | integer | Right margin |
| `topMargin` | integer | Top margin |
| `bottomMargin` | integer | Bottom margin |

### `icon`

Needs an entry with `"selector": { "id": "default" }`.

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `shapeType` | enum: `blank`, `leftArrow`, `rightArrow`, `back`, `reset`, `help`, `information`, `qna`, `bookmarks`, `applyAllSlicers`, `clearAllSlicers`, `custom`, `spinner` | Icon |
| `image` | image |  |
| `lineColor` | fill | Line color |
| `lineTransparency` | numeric | Transparency: Set transparency for line color |
| `lineWeight` | integer | Weight |
| `placement` | enum: `custom`, `left`, `right`, `above`, `below` | Icon placement |
| `verticalAlignment` | formatting | Vertical alignment |
| `horizontalAlignment` | formatting | Horizontal alignment |
| `leftMargin` | integer | Left margin |
| `rightMargin` | integer | Right margin |
| `topMargin` | integer | Top margin |
| `bottomMargin` | integer | Bottom margin |
| `iconSize` | numeric | Icon size |

### `shape`

| Property | Type | Meaning |
| --- | --- | --- |
| `tileShape` | enum: `arrow`, `arrowChevron`, `arrowPentagon`, `heart`, `hexagon`, `line`, `octagon`, `oval`, `parallelogram`, `pentagon`, `pill`, `rectangle`, `rectangleRounded`, `rectangleRoundedByPixel`, `tabCutCorner`, `tabCutTopCorners`, `tabCutTopCornersByPixel`, `tabRoundCorner`, `tabRoundTopCorners`, `speechbubbleRectangle`, `trapezoid`, `triangleIsoc`, `triangleRight` | Shape |
| `roundEdge` | integer | Round edges |
| `arrowheadSize` | integer | Arrowhead size |
| `arrowStemWidth` | integer | Stem width |
| `chevronAngle` | integer | Angle |
| `isocelesTriangleTipPosition` | integer | Tip position |
| `parallelogramSlant` | integer | Slant |
| `trapezoidSlant` | integer | Slant |
| `hexagonSlant` | integer | Slant |
| `octagonSnipSize` | integer | Size of snips |
| `speechBubbleHeight` | integer | Chat bubble height |
| `speechBubbleTailPosition` | enum: `bottomLeft`, `bottomRight`, `rightDown`, `rightUp`, `topRight`, `topLeft`, `leftUp`, `leftDown` | Tail position |
| `speechBubbleTailAngle` | integer | Tail angle |
| `rectangleRoundedCurve` | integer | Rounded corners |
| `tabCutCornerSnipSizeTopRight` | integer | Size of top right snip |
| `tabCutCornerSnipSizeTop` | integer | Size of top snips |
| `tabCutCornerSnipSizeBottom` | integer | Size of bottom snips |
| `tabRoundCornerTopRight` | integer | Rounded top right corner |
| `tabRoundCornerTop` | integer | Rounded top corners |
| `tabRoundCornerBottom` | integer | Rounded bottom corners |

### `shadow`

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

### `glow`

Needs an entry with `"selector": { "id": "default" }`.

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `color` | fill | Color |
| `transparency` | numeric | Transparency |
| `shadowBlur` | numeric | Blur |

### `rotation`

| Property | Type | Meaning |
| --- | --- | --- |
| `angle` | numeric | Rotation |
| `shapeAngle` | integer | Shape rotation |
| `textAngle` | integer | Text rotation |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
