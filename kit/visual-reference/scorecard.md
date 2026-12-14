# `scorecard`

## Fields (keys under `query.queryState`)

None. This visual takes no data fields.

## Formatting (keys under `visual.objects`)

### `scorecard`

| Property | Type | Meaning |
| --- | --- | --- |
| `scorecardId` | text | URL |
| `scorecardReference` | unknown |  |
| `goalIds` | text | Metrics |
| `displayMode` | enum: `tile`, `list` | Display |
| `backgroundColor` | fill | Background color: Background color of the cells |
| `foregroundColor` | fill | Font color |
| `fontFamily` | formatting | Font family |
| `tableBackgroundColor` | fill | Background color: Background color of the cells |
| `showCommandBar` | bool | Show command bar in reading view |

### `header`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `showTitle` | bool | Show title and subtitle |
| `showToolbar` | bool | Show toolbar |
| `showCards` | bool | Cards |
| `foregroundColor` | fill | Font color |
| `backgroundColor` | fill | Background color: Background color of the cells |

### `columnHeaders`

| Property | Type | Meaning |
| --- | --- | --- |
| `show` | bool | Show |
| `foregroundColor` | fill | Font color |

### `goals`

| Property | Type | Meaning |
| --- | --- | --- |
| `foregroundColor` | fill | Font color |
| `backgroundColor` | fill | Background color: Background color of the cells |

### `detailsPane`

| Property | Type | Meaning |
| --- | --- | --- |
| `foregroundColor` | fill | Font color |
| `backgroundColor` | fill | Background color: Background color of the cells |
| `cardForegroundColor` | fill | Card text color |
| `cardBackgroundColor` | fill | Card background |
| `chartBackgroundColor` | fill | Chart background |
| `chartForegroundColor` | fill | Chart text color |

### `visualization`

| Property | Type | Meaning |
| --- | --- | --- |
| `backgroundColor` | fill | Background color: Background color of the cells |
| `backgroundTransparency` | numeric | Transparency: Background color transparency |
| `showScorecardName` | bool | Scorecard name |
| `scorecardNameFontFamily` | formatting | Font family |
| `scorecardNameFontSize` | formatting | Title text size |
| `scorecardNameFontColor` | fill | Font color |
| `scorecardNameBold` | bool | Bold |
| `scorecardNameItalic` | bool | Italic |
| `scorecardNameUnderline` | bool | Underline |
| `currentValueFontFamily` | formatting | Font family |
| `currentValueFontSize` | formatting | Title text size |
| `currentValueFontColor` | fill | Font color |
| `currentValueBold` | bool | Bold |
| `currentValueItalic` | bool | Italic |
| `currentValueUnderline` | bool | Underline |
| `targetValueFontFamily` | formatting | Font family |
| `targetValueFontSize` | formatting | Title text size |
| `targetValueFontColor` | fill | Font color |
| `targetValueBold` | bool | Bold |
| `targetValueItalic` | bool | Italic |
| `targetValueUnderline` | bool | Underline |
| `showGrowth` | bool | Growth |
| `growthFontFamily` | formatting | Font family |
| `growthFontSize` | formatting | Title text size |
| `growthFontColor` | fill | Font color |
| `growthBold` | bool | Bold |
| `growthItalic` | bool | Italic |
| `growthUnderline` | bool | Underline |
| `showGoalName` | bool | Goal name |
| `goalNameFontFamily` | formatting | Font family |
| `goalNameFontSize` | formatting | Title text size |
| `goalNameFontColor` | fill | Font color |
| `goalNameBold` | bool | Bold |
| `goalNameItalic` | bool | Italic |
| `goalNameUnderline` | bool | Underline |
| `showOwner` | bool | Owner |
| `ownerPhotoSize` | numeric | Size |
| `showDueDate` | bool | Due |
| `dueDateFontFamily` | formatting | Font family |
| `dueDateFontSize` | formatting | Title text size |
| `dueDateFontColor` | fill | Font color |
| `dueDateBold` | bool | Bold |
| `dueDateItalic` | bool | Italic |
| `dueDateUnderline` | bool | Underline |
| `showStatus` | bool | Status |
| `showNotes` | bool | Notes |
| `notesFontSize` | formatting | Title text size |
| `notesFontColor` | fill | Font color |
| `showVisualization` | bool | Visualization |
| `showLegends` | bool | Legend |
| `showTargetLine` | bool | Target line |
| `targetLineColor` | fill | Font color |
| `currentLineColor` | fill | Font color |
| `currentAreaShaded` | bool | Shade area |
| `showXAxis` | bool | X-axis |
| `xAxisFontFamily` | formatting | Font family |
| `xAxisFontSize` | formatting | Title text size |
| `xAxisFontColor` | fill | Font color |
| `xAxisBold` | bool | Bold |
| `xAxisItalic` | bool | Italic |
| `xAxisUnderline` | bool | Underline |
| `showYAxis` | bool | Y-axis |
| `yAxisFontFamily` | formatting | Font family |
| `yAxisFontSize` | formatting | Title text size |
| `yAxisFontColor` | fill | Font color |
| `yAxisBold` | bool | Bold |
| `yAxisItalic` | bool | Italic |
| `yAxisUnderline` | bool | Underline |

Title, background, border and other container settings: [container-settings.md](container-settings.md).
