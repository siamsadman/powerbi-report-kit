# `rdlVisual`

## Fields (keys under `query.queryState`)

| Key | Name in Desktop | Accepts | Required | Max fields | Purpose |
| --- | --- | --- | --- | --- | --- |
| `parameterValues` | Parameters | GroupingOrMeasure | No | no limit listed | Add field to bind to RDL report parameters |

## Formatting (keys under `visual.objects`)

### `toolbar`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `pageNavigation` | bool | Page navigation |
| `paramButton` | bool | Parameters |
| `openReportButton` | bool | Open report |
| `useFloatingToolbar` | bool | Floating |
| `position` | enum: `0`, `1` | Toolbar position |

### `export`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `exportExcel` | bool | Microsoft Excel (.xlsx) |
| `exportPDF` | bool | PDF (.pdf) |
| `exportAccessiblePDF` | bool | Accessible PDF (.pdf) |
| `exportCSV` | bool | Comma Separated Values (.csv) |
| `exportPPTX` | bool | Microsoft PowerPoint (.pptx) |
| `exportWord` | bool | Microsoft Word (.docx) |
| `exportMHTML` | bool | Web Archive (.mhtml) |
| `exportXML` | bool | XML (.xml) |

### `autoFilter`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |

### `reportInfo`

| Property | Type | Meaning |
| --- | --- | --- |
| `reportId` | text |  |
| `workspaceId` | text |  |
| `reference` | unknown |  |

### `parameterMapping`

| Property | Type | Meaning |
| --- | --- | --- |
| `mappings` | text |  |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
