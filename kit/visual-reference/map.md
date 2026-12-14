# `map`

> **Don't use in new reports.** Use instead: azureMap.

## Fields (keys under `query.queryState`)

| Key | Name in Desktop | Accepts | Required | Max fields | Purpose |
| --- | --- | --- | --- | --- | --- |
| `Category` | Location | Grouping | **Yes** | no limit listed | The locations to plot |
| `Series` | Legend | Grouping | No | 1 | The categorical field to show for color |
| `Y` | Latitude | GroupingOrMeasure | No | 1 | Use to override the latitude of locations |
| `X` | Longitude | GroupingOrMeasure | No | 1 | Use to override the longitude of locations |
| `Size` | Bubble size | Measure | No | 1 | The measure to use for relative bubble sizing |
| `Tooltips` | Tooltips | Measure | No | no limit listed | Add additional data fields that people can see in the tooltip when they hover on part of this visualization. |

## Formatting (keys under `visual.objects`)

### `general`

| Property | Type | Meaning |
| --- | --- | --- |
| `formatString` | formatting |  |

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

### `dataPoint`

| Property | Type | Meaning |
| --- | --- | --- |
| `defaultColor` | fill | Default color |
| `showAllDataPoints` | bool | Show all |
| `fill` | fill | Default color |
| `fillRule` | unknown | Color saturation |
| `transparency` | numeric | Transparency |

### `categoryLabels`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `fontFamily` | formatting | Font family |
| `fontSize` | formatting | Text size |
| `bold` | bool | Bold |
| `italic` | bool | Italic |
| `underline` | bool | Underline |
| `color` | fill | Color: Select color for category labels |
| `enableBackground` | bool | Show background |
| `backgroundColor` | fill | Color: Background color |
| `backgroundTransparency` | numeric | Transparency: Background color transparency |

### `bubbles`

| Property | Type | Meaning |
| --- | --- | --- |
| `bubbleSize` | integer | Size |
| `markerRangeType` | enum: `magnitude`, `dataRange`, `auto` | Range scaling |

### `mapControls`

| Property | Type | Meaning |
| --- | --- | --- |
| `autoZoom` | bool | Auto zoom |
| `zoomLevel` | numeric |  |
| `centerLatitude` | numeric |  |
| `centerLongitude` | numeric |  |
| `showZoomButtons` | bool | Zoom buttons |
| `showLassoButton` | bool | Lasso button |
| `minZoom` | numeric | Min zoom level |
| `maxZoom` | numeric | Max zoom level |
| `geocodingCulture` | enum: ``, `de-de`, `en-GB`, `en-US`, `es-ES`, `fr-FR`, `it-it`, `ja`, `ko`, `nl-BE`, `pt-BR`, `ru`, `zh-Hans`, `zh-Hant` | Geocoding culture |

### `mapStyles`

| Property | Type | Meaning |
| --- | --- | --- |
| `mapTheme` | enum: `aerial`, `canvasDark`, `canvasLight`, `grayscale`, `road` | Theme |
| `showLabels` | bool | Show labels |

### `heatMap`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `filterRadius` | numeric | Radius |
| `transparency` | numeric | Transparency: Background color transparency |
| `unit` | enum: `pixels`, `meters` | Units |
| `color0` | fill | 0% gradient stop |
| `color50` | fill | 50% gradient stop |
| `color100` | fill | 100% gradient stop |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
