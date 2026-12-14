# `aiNarratives`

## Fields (keys under `query.queryState`)

None. This visual takes no data fields.

## Formatting (keys under `visual.objects`)

### `userPrompt`

| Property | Type | Meaning |
| --- | --- | --- |
| `text` | text | Text |
| `selectedVisualsJson` | text | Selected visuals |
| `useAllVisuals` | bool |  |
| `useCurrentLocale` | bool |  |

### `text`

| Property | Type | Meaning |
| --- | --- | --- |
| `fontColor` | fill | Font color |
| `fontSize` | formatting | Text size |
| `fontFamily` | formatting | Font family |
| `textAlignment` | enum: `Auto`, `Left`, `Center`, `Right` | Alignment |

### `narrativeSelection`

| Property | Type | Meaning |
| --- | --- | --- |
| `dismissSelectionScreen` | bool |  |

### `summary`

| Property | Type | Meaning |
| --- | --- | --- |
| `autoRefresh` | bool | Auto refresh |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
