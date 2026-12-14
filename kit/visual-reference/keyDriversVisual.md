# `keyDriversVisual`

## Fields (keys under `query.queryState`)

| Key | Name in Desktop | Accepts | Required | Max fields | Purpose |
| --- | --- | --- | --- | --- | --- |
| `Target` | Analyze | GroupingOrMeasure | No | 1 | A field you want to analyze. Summarized fields and measures are evaluated at the level set by the 'Explain by' and 'Expand by' fields. |
| `ExplainBy` | Explain by | GroupingOrMeasure | No | no limit listed | Fields to be considered as influencers for 'Analyze'. |
| `Details` | Expand by | Grouping | No | no limit listed | Refine the level at which measures are evaluated when 'Analyze' is a summarized field or a measure. 'Expand by' fields are never considered as influencers for 'Analyze'. |

## Formatting (keys under `visual.objects`)

### `keyDrivers`

| Property | Type | Meaning |
| --- | --- | --- |
| `allowKeyDrivers` | bool | Enable key influencers: Enable key influencers analysis option |
| `allowProfiles` | bool | Enable segments: Enable segment analysis option |
| `selectedNumericAnalysis` | enum: `Continuous`, `Categorical` | Analysis type: Choose whether to treat the field you are analyzing as categorical or continuous |
| `allowKeyDriversCounting` | bool | Enable counts: Show estimated data points for key influencers |
| `countType` | enum: `absolute`, `relative` | Count type: Choose whether the displayed estimated counts will be relative to the maximum key influencer or absolute. |
| `selectedAnalysis` | enum: `keyInfluencers`, `topProfiles` |  |
| `selectedSort` | enum: `impact`, `count` |  |
| `targetValue` | text |  |
| `numericTargetSelectedKind` | numeric |  |

### `keyInfluencersVisual`

| Property | Type | Meaning |
| --- | --- | --- |
| `primaryColor` | fill | Primary color: Primary accent color of the analysis visual |
| `primaryFontColor` | fill | Primary text color: Primary text accent color of the analysis visual |
| `secondaryColor` | fill | Secondary color: Secondary accent color of the analysis visual |
| `secondaryFontColor` | fill | Secondary text color: Secondary text accent color of the analysis visual |
| `canvasColor` | fill | Background color: Background color of the analysis visual |
| `fontColor` | fill | Font color |

### `keyDriversDrillVisual`

| Property | Type | Meaning |
| --- | --- | --- |
| `defaultColor` | fill | Default color |
| `referenceLineColor` | fill | Reference line color: Set reference line color |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
