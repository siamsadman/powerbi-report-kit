# `shapeMap`

## Fields (keys under `query.queryState`)

| Key | Name in Desktop | Accepts | Required | Max fields | Purpose |
| --- | --- | --- | --- | --- | --- |
| `Category` | Location | Grouping | **Yes** | 1 | The locations to plot |
| `Series` | Legend | Grouping | No | 1 | The categorical field to show for color |
| `Value` | Color saturation | Measure | No | 1 | The value used to determine saturation of the data points |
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
| `fillRule` | unknown | Values: The numeric amounts to plot |

### `shape`

| Property | Type | Meaning |
| --- | --- | --- |
| `datasourceType` | enum: `url`, `file_upload` | Type: Specifies the type of the reference layer data source |
| `mapUrl` | unknown | Enter a URL |
| `map` | unknown |  |
| `projectionEnum` | enum: `albersUsa`, `equirectangular`, `mercator`, `orthographic` | Projection |

### `defaultColors`

| Property | Type | Meaning |
| --- | --- | --- |
| `defaultShow` | bool | Show: Show shapes with no data |
| `defaultColor` | fill | Color: Color of shapes with no data |
| `borderColor` | fill | Border color |
| `borderThickness` | numeric | Border thickness |

### `zoom`

| Property | Type | Meaning |
| --- | --- | --- |
| `autoZoom` | bool | Auto zoom: Zoom in on shapes with available data |
| `selectionZoom` | bool | Zoom on selection: Zoom in on selected shapes |
| `manualZoom` | bool | Manual zoom: Allow user to zoom and pan |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
