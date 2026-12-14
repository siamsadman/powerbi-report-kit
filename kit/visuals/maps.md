# Maps

## Which one?

| Map | Use for | Status |
| --- | --- | --- |
| **Azure Maps** | Almost everything: bubbles, filled areas, heat, columns, paths | Current choice |
| **Shape map** | Colouring regions, floor plans or your own shapes | The maps overview still labels it preview |
| **ArcGIS** | Esri layers, drive times, demographics | Made by Esri; first use asks you to accept its terms |
| **Map** and **Filled map** | Older Bing maps | Will be deprecated, no date yet |

Keep Bing maps only if you or your readers are in China, Korea or a government cloud, where Azure Maps isn't supported yet.

## Azure Maps

- **Fields:** Location, Latitude, Longitude, Legend, Size, Tooltips.
- **Layers:** marker/bubble, 3D column, filled, heat map, path, pie, plus reference (your GeoJSON), tile and traffic.
- **Watch out:**
  - An administrator must allow it for the organisation.
  - Doesn't work in report export or subscriptions.
  - Filled areas need a region such as a state or postcode, not a street address.
  - Location values may be sent to Azure to find coordinates.

### Layers

Switch each one on under `visual.objects`. All setting names are in [azureMap](../visual-reference/azureMap.md).

**Not drawn here:** Azure Maps needs a signed-in account in Desktop. The files loaded, but every map only said "To display Azure Maps visuals, sign in."

| Layer | Object, setting | Fields it needs | Good to know |
| --- | --- | --- | --- |
| Marker (bubble) | `bubbleLayer`, `show` | Location, or latitude and longitude. Size and Legend optional | On by default. Can use your own SVG icons |
| Pie | `bubbleLayer` | Location, Legend **and** Size | Appears by itself when all three are filled |
| Cluster | In the marker settings | Location | Groups nearby points until you zoom in |
| 3D column | `barChart`, `showModern` | Location, Size | Very thin columns vanish when zoomed out |
| Heat map | `heatMapLayer`, `show` | Location. Size optional | Radius from 1 to 200 pixels. Turn on `heatMapUseSize` to weight by Size |
| Filled | `filledMap`, `show` | A region in Location. Leave Size empty | Colour it with conditional formatting |
| Path | `pathLayer`, `show` | `PathID` and `PointOrder`, plus the points | One row per stop. Split origin and destination into two rows first. Can't be combined with the other layers |
| Reference | `referenceLayer` | None | Your own GeoJSON, KML, WKT, SHP or CSV, from a file or a web address |
| Tile | `tileLayer` | None | Pictures from a map server. The address needs `{x}`, `{y}` and `{z}` |
| Traffic | `traffic`, `show` | None | Live traffic |

- Field keys: `Category` is Location, `Y` is Latitude, `X` is Longitude, `Series` is Legend, then `Size`, `PathID`, `PointOrder` and `Tooltips`.
- Use Location **or** latitude and longitude, not both: that makes the visual show an error. The tool reports a missing `Category` when you only use latitude and longitude.
- Turn the marker layer off when you use another one, or the bubbles cover it.
- **Never put a map key in a tile address.** It would be saved as plain text in the report.

A heat map without bubbles:

```json
"objects": {
  "bubbleLayer": [
    {
      "properties": {
        "show": {
          "expr": {
            "Literal": {
              "Value": "false"
            }
          }
        }
      }
    }
  ],
  "heatMapLayer": [
    {
      "properties": {
        "show": {
          "expr": {
            "Literal": {
              "Value": "true"
            }
          }
        },
        "heatMapRadius": {
          "expr": {
            "Literal": {
              "Value": "40D"
            }
          }
        },
        "heatMapRadiusUnit": {
          "expr": {
            "Literal": {
              "Value": "'pixels'"
            }
          }
        },
        "heatMapUseSize": {
          "expr": {
            "Literal": {
              "Value": "true"
            }
          }
        }
      }
    }
  ]
}
```

## Shape map

- **Fields:** Location, Color saturation, Legend.
- Built-in maps, or your own TopoJSON or GeoJSON from a file or URL.
- **Watch out:** location values must match the map's region keys (listed on the Learn page). Legend only works properly if Color saturation is set. 1,500 points at most.

## ArcGIS

- **Fields:** Location, Latitude, Longitude, Size.
- The free version finds 3,500 locations per map and 10,000 a month. No embedding.

## Map and filled map (Bing)

- **Fields:** Location, Latitude, Longitude, Legend, Size (map only), Tooltips.
- Filled maps always need Location. Location data goes to Bing, except on a bubble map that uses latitude and longitude.
- Desktop can convert them to Azure Maps; some bubbles may look smaller.

## Getting places right

- Set each column's data category (City, State, Country and so on; `dataCategory` in TMDL).
- Keep one kind of place per column: `Southampton`, not `Southampton, New York`.
- Add state and country columns to settle duplicate names.
- Best of all, use latitude and longitude, stored as decimal numbers.

## Sources (read 2026-12-13)

[Maps overview](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-map-visualizations-overview) ·
[Azure Maps](https://learn.microsoft.com/en-us/azure/azure-maps/power-bi-visual-get-started) ·
[Azure Maps layers](https://learn.microsoft.com/en-us/azure/azure-maps/power-bi-visual-understanding-layers) ·
[Markers](https://learn.microsoft.com/en-us/azure/azure-maps/power-bi-visual-add-marker-layer) ·
[3D columns](https://learn.microsoft.com/en-us/azure/azure-maps/power-bi-visual-add-3d-column-layer) ·
[Heat map](https://learn.microsoft.com/en-us/azure/azure-maps/power-bi-visual-add-heat-map-layer) ·
[Paths](https://learn.microsoft.com/en-us/azure/azure-maps/power-bi-visual-add-path-layer) ·
[Pies](https://learn.microsoft.com/en-us/azure/azure-maps/power-bi-visual-add-pie-chart-layer) ·
[Clusters](https://learn.microsoft.com/en-us/azure/azure-maps/power-bi-visual-cluster-bubbles) ·
[Reference layer](https://learn.microsoft.com/en-us/azure/azure-maps/power-bi-visual-add-reference-layer) ·
[Tiles](https://learn.microsoft.com/en-us/azure/azure-maps/power-bi-visual-add-tile-layer) ·
[Traffic](https://learn.microsoft.com/en-us/azure/azure-maps/power-bi-visual-show-real-time-traffic) ·
[Azure filled map](https://learn.microsoft.com/en-us/azure/azure-maps/power-bi-visual-filled-map) ·
[Convert to Azure Maps](https://learn.microsoft.com/en-us/azure/azure-maps/power-bi-visual-conversion) ·
[Shape map](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-shape-map) ·
[ArcGIS](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualizations-arcgis) ·
[Filled map](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-filled-maps-choropleths) ·
[Map tips](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-map-tips-and-tricks)
