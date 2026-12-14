# `azureMap`

## Fields (keys under `query.queryState`)

| Key | Name in Desktop | Accepts | Required | Max fields | Purpose |
| --- | --- | --- | --- | --- | --- |
| `Category` | Location | Grouping | **Yes** | no limit listed | The locations to plot |
| `Y` | Latitude | GroupingOrMeasure | No | 1 | Use to override the latitude of locations |
| `X` | Longitude | GroupingOrMeasure | No | 1 | Use to override the longitude of locations |
| `Series` | Legend | Grouping | No | 1 | The categorical field to show for color |
| `Size` | Size | Measure | No | 1 | The measure to use for relative sizing of data points |
| `Tooltips` | Tooltips | Measure | No | no limit listed | Add additional data fields that people can see in the tooltip when they hover on part of this visualization. |
| `PathID` | Path ID | Grouping | No | 1 | A group of location data points that belong to the same path. |
| `PointOrder` | Point Order | Grouping | No | 1 | The order of the data points in each path. |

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
| `showAllDataPoints` | bool | Show all |
| `fill` | fill | Color |

### `labels`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `color` | fill | Color: Select color for data labels |
| `labelDisplayUnits` | formatting | Display units: Select the units (millions, billions, etc.) |
| `labelPrecision` | integer | Value decimal places: Select the number of decimal places to display for the values |

### `mapControls`

| Property | Type | Meaning |
| --- | --- | --- |
| `defaultStyle` | enum: `road`, `satellite`, `satellite_road_labels`, `grayscale_dark`, `night`, `grayscale_light`, `road_shaded_relief`, `blank`, `blank_accessible`, `high_contrast_dark`, `high_contrast_light` | Default style: Default style in which the map is displayed |
| `showStylePicker` | bool | Style picker: Allow report readers to change the map style |
| `showLabels` | bool | Labels: Display labels for map elements such as streets and region names. |
| `showNavigationControls` | bool | Navigation: Allow report readers to zoom, rotate and change the pitch of the map |
| `zoom` | numeric | Zoom level: Controls the default zoom level of the map. Lower values show a wider area; higher values zoom in closer. |
| `centerLatitude` | numeric | Center latitude: Default latitude at the center of the map |
| `centerLongitude` | numeric | Center longitude: Default longitude at the center of the map |
| `heading` | numeric | Orientation: Default orientation of the map in degrees, where 0 is north, 90 is east, 180 is south, and 270 is west |
| `pitch` | numeric | Pitch: Default tilt of the map in degrees between 0 and 60, where 0 is looking straight down at the map |
| `autoZoom` | bool | Auto zoom: Allow the map to automatically zoom over the data as the visual updates |
| `autoZoomIncludesReferenceLayer` | bool | Include reference layer: Include reference layer data when the map automatically zooms. |
| `worldWrap` | bool | World wrap: Allow the user to pan the map horizontally infinitively |
| `showSelectionControl` | bool | Selection: This control lets you draw polygon areas on the map and retrieve all the data points that are within that area. |
| `geocodingCulture` | enum: ``, `de-de`, `en-GB`, `en-US`, `es-ES`, `fr-FR`, `it-it`, `ja`, `ko`, `nl-BE`, `pt-BR`, `ru`, `zh-Hans`, `zh-Hant` | Geocoding culture |
| `showCountryRegionBorders` | bool | Country/Region boundary: Display country/region boundaries on the map. |
| `showAdminDistrictBorders` | bool | State/Province boundary: Display the borders for the first-level administrative divisions, such as state or province boundaries, on the map. |
| `showAdminDistrict2Borders` | bool | County boundary: Display the borders for the second-level administrative divisions, such as county boundaries, on the map. |
| `showBuildingFootprints` | bool | Buildings: Display building footprints on the map. |
| `showRoadDetails` | bool | Road details: Adjust the level of detail for visible roads. Turning this off will reduce the number of roads shown on the map. |

### `filledMap`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `defaultColor` | fill | Fill color |
| `mapTransparency` | numeric | Fill transparency |
| `strokeColor` | fill | Color |
| `autoStrokeColor` | bool | High contrast: Makes the outline color contrast with the fill color for better accessibility |
| `matchFillColor` | bool | Match fill color: Makes the outline color align with fill color |
| `strokeTransparency` | numeric | Transparency |
| `strokeWidth` | integer | Width |
| `minZoom` | integer | Filed map layer from: Minimum zoom level where layer is visible |
| `maxZoom` | integer | Filled map layer to: Maximum zoom level where layer is visible |
| `layerPosition` | enum: ``, `labels`, `transit` | Layer position: Specifies the position of the layer relative to other map layers |
| `borderShow` | bool | Show |

### `bubbleLayer`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `mapTransparency` | numeric | Transparency: Transparency of each bubble |
| `bubbleRadius` | integer | Size: Size of each bubble |
| `minBubbleRadius` | integer | Min size: Min size of each bubble |
| `markerRangeType` | enum: `magnitude`, `dataRange`, `auto` | Range scaling |
| `radiusScalingMethod` | enum: `0`, `1`, `2` | Size scaling method: Scaling algorithm used to determine bubble size |
| `maxRadius` | integer | Max size: Maximum bubble size when scaling the data |
| `logScale` | integer | Log Scale: Range of input data logarithmically mapped to the minimum and maximum size |
| `x1` | numeric | X1: X1 parameter of a cubic bezier curve |
| `x2` | numeric | X2: X2 parameter of a cubic bezier curve |
| `y1` | numeric | Y1: Y1 parameter of a cubic bezier curve |
| `y2` | numeric | Y2: Y2 parameter of a cubic bezier curve |
| `strokeColor` | fill | Color: Color that outlines the bubble |
| `autoStrokeColor` | bool | High contrast: Makes the outline color contrast with the fill color for better accessibility |
| `strokeTransparency` | numeric | Transparency: Transparency of the outline |
| `bubbleStrokeWidth` | integer | Width: Width of the outline |
| `blur` | numeric | Blur: Amount of blur applied to the outline |
| `pitchAlignment` | enum: `map`, `viewport` | Pitch alignment: How the bubble looks when the map is pitched |
| `zoomScaleFactor` | integer | Zoom scale: Amount the bubbles should scale relative to the zoom level. A zoom scale of one means no scaling. Large values will make bubbles smaller when zoomed out and larger when zoomed in |
| `minZoom` | integer | Markers layer from: Minimum zoom level where layer is visible |
| `maxZoom` | integer | Markers layer to: Maximum zoom level where layer is visible |
| `layerPosition` | enum: ``, `labels`, `transit` | Layer position: Specifies the position of the layer relative to other map layers |
| `clusteredBubbleFontSize` | formatting | Text size |
| `clusteredBubbleStrokeColor` | fill | Color |
| `clusteringEnabled` | bool | Cluster bubbles: Cluster nearby data points into one bubble to display their aggregate. |
| `clusteredBubbleRadius` | integer | Cluster size |
| `clusteredBubbleFillColor` | fill | Cluster color |
| `clusteredBubbleTransparency` | numeric | Transparency |
| `clusteredBubbleFontColor` | fill | Text color |
| `clusteredBubbleStrokeWidth` | integer | Width |
| `clusteredBubbleAutoStrokeColor` | bool | High contrast: Makes the outline color contrast with the fill color for better accessibility |
| `clusteredBubbleMatchFillColor` | bool | Match fill color: Makes the outline color align with fill color |
| `clusteredBubbleStrokeTransparency` | numeric | Transparency |
| `fillColor` | fill | Color |
| `matchFillColor` | bool | Match fill color: Makes the outline color align with fill color |
| `scale` | integer | Scale: Scale of the public URL marker relative to its original size |
| `minScale` | integer | Minimum: Minimum scale public URL marker relative to its original size |
| `maxScale` | integer | Maximum: Maximum scale of the public URL marker relative to its original size |
| `markerType` | enum: `icon`, `image` | Marker type: The source of the marker |
| `imageSourceType` | enum: `image`, `imageUrl` | Image type: Specifies the source of marker images |
| `imageData` | image | Upload a file |
| `imageUrl` | unknown | Enter a URL: Accepted file formats for marker images sourced from URLs include PNG, JPEG, GIF, and SVG. |
| `iconId` | text | Icon |
| `markerRotation` | numeric | Rotation: Specifies the rotation angle of markers. |
| `rotationAlignment` | enum: `map`, `viewport` | Rotation alignment: How the bubble looks when the map is rotated |
| `clusteredBubbleBorderShow` | bool | Show |
| `borderShow` | bool | Show |
| `sizeByValue` | bool | Size by value: Use data from the 'Size' field well to determine marker size. |
| `minDataScalingRange` | numeric | Minimum |
| `maxDataScalingRange` | numeric | Maximum |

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

### `heatMapLayer`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `heatMapRadius` | numeric | Radius: The radius of each data point in the heat map |
| `heatMapRadiusUnit` | enum: `pixels`, `meters` | Radius units: Use meters or pixels as units to visualize the data |
| `mapTransparency` | numeric | Transparency: Sets the transparency of the heat map layer |
| `heatMapIntensity` | numeric | Intensity: Set the baseline intensity level for all data points. |
| `heatMapColorLow` | fill | 0% gradient stop: The color used on the low end of the color gradient |
| `heatMapColorCenter` | fill | 50% gradient stop: The color used in the center of the color gradient |
| `heatMapColorHigh` | fill | 100% gradient stop: The color used on the high end of the color gradient |
| `heatMapUseSize` | bool | Intensity by value: Use data from the 'Size' field well to determine heat intensity. |
| `minZoom` | integer | Heat map layer from: Minimum zoom level where layer is visible |
| `maxZoom` | integer | Heat map layer to: Maximum zoom level where layer is visible |
| `layerPosition` | enum: ``, `labels`, `transit` | Layer position: Specifies the position of the layer relative to other map layers |
| `minDataScalingRange` | numeric | Minimum |
| `maxDataScalingRange` | numeric | Maximum |

### `barChart`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `showModern` | bool | Show |
| `barShape` | enum: `0`, `1` | Style: The shape of the 3D bar |
| `barHeight` | integer | Height: A relative height value |
| `heightPixels` | integer | Height: A relative height value |
| `heightMeters` | integer | Height: A relative height value |
| `scaleHeightOnZoom` | bool | Scale height on zoom: Specifies if the height of the bars should scale relative to the zoom level |
| `thickness` | integer | Width: The width of the bars |
| `widthPixels` | integer | Width: The width of the bars |
| `widthMeters` | integer | Width: The width of the bars |
| `scaleThicknessOnZoom` | bool | Scale width on zoom: Specifies if the width of the bars should scale relative to the zoom level |
| `defaultColor` | fill | Fill color: Color of each column |
| `mapTransparency` | numeric | Transparency: Transparency of each bar |
| `minZoom` | integer | 3D column layer from: Minimum zoom level where layer is visible |
| `maxZoom` | integer | 3D column layer to: Maximum zoom level where layer is visible |
| `layerPosition` | enum: ``, `labels`, `transit` | Layer position: Specifies the position of the layer relative to other map layers |
| `heightUnit` | enum: `pixels`, `meters` | Height unit |
| `widthUnit` | enum: `pixels`, `meters` | Width unit |
| `minimumHeightPixels` | integer | Minimum height |
| `maximumHeightPixels` | integer | Maximum height |
| `minimumHeightMeters` | integer | Minimum height |
| `maximumHeightMeters` | integer | Maximum height |
| `heightByValue` | bool | Height by value: Use data from the 'Size' field well to determine column height. |
| `widthByValue` | bool | Width by value: Use data from the 'Size' field well to determine column width. |
| `minimumWidthPixels` | numeric | Minimum thickness |
| `maximumWidthPixels` | numeric | Maximum thickness |
| `minimumWidthMeters` | numeric | Minimum thickness |
| `maximumWidthMeters` | numeric | Maximum thickness |
| `minDataScalingRange` | numeric | Minimum |
| `maxDataScalingRange` | numeric | Maximum |

### `commonDataOptions`

| Property | Type | Meaning |
| --- | --- | --- |
| `unselectedTransparency` | numeric | Unselected data transparency: Transparency of unselected data points on the map |
| `showZeros` | bool | Show zeros: Specifies if points that have a size value of zero should be shown on the map using the minimum radius |
| `showNegatives` | bool | Show negatives: Specifies if absolute value of negative size values should be plotted |
| `minDataValue` | numeric | Minimum: The minimum value of the input data to scale against |
| `maxDataValue` | numeric | Maximum: The maximum value of the input data to scale against |

### `referenceLayer`

| Property | Type | Meaning |
| --- | --- | --- |
| `additionalDatasource` | unknown |  |
| `bubbleFillColor` | fill | Fill color |
| `bubbleStrokeColor` | fill | Border color |
| `bubbleStrokeWidth` | integer | Border width |
| `bubbleStrokeTransparency` | numeric | Border transparency |
| `polygonFillColor` | fill | Fill color |
| `polygonStrokeColor` | fill | Border color |
| `polygonStrokeWidth` | integer | Border width |
| `polygonStrokeTransparency` | numeric | Border transparency |
| `lineStrokeColor` | fill | Color |
| `lineStrokeWidth` | integer | Width |
| `lineStrokeTransparency` | numeric | Transparency |
| `unmappedObjectVisibility` | bool | Show |
| `unmappedObjectUseCustomColors` | bool | Use custom colors |
| `unmappedObjectFillColor` | fill | Fill color |
| `unmappedObjectStrokeColor` | fill | Border color |
| `datasourceType` | enum: `url`, `file_upload` | Type: Specifies the type of the reference layer data source |
| `referenceLayerUrl` | unknown | Enter a URL: Accepted file formats include GeoJSON, KML, WKT, and shapefiles that are uploaded within a zip file. |
| `show` | bool | Show |

### `traffic`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Traffic: Show live traffic data on the map |
| `showIncidents` | bool | Traffic incidents: Show traffic incidents on the map |
| `showTrafficControl` | bool | Traffic: Allow report readers to turn the traffic layer on or off |

### `tileLayer`

| Property | Type | Meaning |
| --- | --- | --- |
| `tileLayerUrl` | text | Tile URL: Formatted URL to the tile layer service or TileJSON resource |
| `tileSize` | numeric | Tile size: An integer value that specifies both the width and height dimensions of the map tiles |
| `northBounds` | numeric | North boundary: Northern latitude of the bounding box where this tile is available |
| `southBounds` | numeric | South boundary: Southern latitude of the bounding box where this tile is available |
| `eastBounds` | numeric | East boundary: Eastern longitude of the bounding box where this tile is available |
| `westBounds` | numeric | West boundary: Western longitude of the bounding box where this tile is available |
| `mapTransparency` | numeric | Transparency: Transparency of tile layer |
| `isTMS` | bool | TMS: Use Tile Map Service (TMS) protocol, which reverses Y-axis numbering. Turn this on if your tiles appear upside-down. |
| `minZoom` | integer | Tile layer from: Minimum zoom level where layer is visible |
| `maxZoom` | integer | Tile layer to: Maximum zoom level where layer is visible |
| `layerPosition` | enum: ``, `labels`, `transit` | Layer position: Specifies the position of the layer relative to other map layers |
| `show` | bool | Show |
| `tileSizeDropdown` | enum: `preset-256`, `preset-512`, `custom` | Tile size: An integer value that specifies both the width and height dimensions of the map tiles |

### `pathLayer`

| Property | Type | Meaning |
| --- | --- | --- |
| `color` | fill | Color |
| `strokeWidth` | integer | Width |
| `strokeTransparency` | numeric | Transparency |
| `minZoom` | integer | Path layer from: Minimum zoom level where layer is visible |
| `maxZoom` | integer | Path layer to: Maximum zoom level where layer is visible |
| `show` | bool | Show |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
