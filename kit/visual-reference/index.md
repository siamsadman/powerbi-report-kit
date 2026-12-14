# Visual reference

Exact field and setting names for every visual type in Microsoft's report tool (`powerbi-report-author` 0.5.0). Generated on 2026-12-13, not typed by hand.

Settings shared by all visuals, such as title and background: [container-settings.md](container-settings.md). How to write them: [writing-visuals.md](../report/writing-visuals.md).

"Tested" means it is in the [example project](../example/Example.pbip) and drew correctly in Desktop.

| Visual | `visualType` | Required fields | Optional fields | Tested |
| --- | --- | --- | --- | --- |
| Stacked bar | [`barChart`](barChart.md) | `Category`, `Y` | `Series`, `Rows`, `Tooltips` | Yes |
| Stacked column | [`columnChart`](columnChart.md) | `Category`, `Y` | `Series`, `Rows`, `Tooltips` | Yes |
| Clustered bar | [`clusteredBarChart`](clusteredBarChart.md) | `Category`, `Y` | `Series`, `Rows`, `Tooltips` | Yes |
| Clustered column | [`clusteredColumnChart`](clusteredColumnChart.md) | `Category`, `Y` | `Series`, `Rows`, `Tooltips` | Yes |
| 100% stacked bar | [`hundredPercentStackedBarChart`](hundredPercentStackedBarChart.md) | `Y` | `Category`, `Series`, `Rows`, `Tooltips` | No |
| 100% stacked column | [`hundredPercentStackedColumnChart`](hundredPercentStackedColumnChart.md) | `Category`, `Y` | `Series`, `Rows`, `Tooltips` | Yes |
| Line | [`lineChart`](lineChart.md) | `Category`, `Y` | `Series`, `Y2`, `Rows`, `Tooltips` | Yes |
| Area | [`areaChart`](areaChart.md) | `Category`, `Y` | `Series`, `Y2`, `Rows`, `Tooltips` | Yes |
| Stacked area | [`stackedAreaChart`](stackedAreaChart.md) | `Category`, `Y` | `Series`, `Rows`, `Tooltips` | Yes |
| 100% stacked area | [`hundredPercentStackedAreaChart`](hundredPercentStackedAreaChart.md) | `Category`, `Y` | `Series`, `Rows`, `Tooltips` | No |
| Line and stacked column | [`lineStackedColumnComboChart`](lineStackedColumnComboChart.md) | `Category` | `Series`, `Y`, `Y2`, `Rows`, `Tooltips` | No |
| Line and clustered column | [`lineClusteredColumnComboChart`](lineClusteredColumnComboChart.md) | `Category` | `Series`, `Y`, `Y2`, `Rows`, `Tooltips` | Yes |
| Ribbon | [`ribbonChart`](ribbonChart.md) | `Category`, `Y` | `Series`, `Rows`, `Tooltips` | Yes |
| Waterfall | [`waterfallChart`](waterfallChart.md) | `Category`, `Y` | `Breakdown`, `Tooltips` | Yes |
| Funnel | [`funnel`](funnel.md) | `Category`, `Y` | `Tooltips` | Yes |
| Scatter, bubble | [`scatterChart`](scatterChart.md) | `X`, `Y` | `Category`, `Series`, `Size`, `Play`, `Tooltips` | Yes |
| Pie | [`pieChart`](pieChart.md) | `Category`, `Y` | `Series`, `Tooltips` | Yes |
| Donut | [`donutChart`](donutChart.md) | `Category`, `Y` | `Series`, `Tooltips` | Yes |
| Treemap | [`treemap`](treemap.md) | `Values` | `Group`, `Details`, `Tooltips` | Yes |
| Table | [`tableEx`](tableEx.md) | `Values` | none | Yes |
| Matrix | [`pivotTable`](pivotTable.md) | `Values` | `Rows`, `Columns` | Yes |
| Card | [`cardVisual`](cardVisual.md) | `Data` | `Rows`, `Tooltips`, `TrendVisualCategory` | Yes |
| KPI | [`kpi`](kpi.md) | `Indicator` | `TrendLine`, `Goal` | Yes |
| Gauge | [`gauge`](gauge.md) | `Y` | `MinValue`, `MaxValue`, `TargetValue`, `Tooltips` | Yes |
| Slicer | [`slicer`](slicer.md) | `Values` | none | Yes |
| List slicer | [`listSlicer`](listSlicer.md) | `Values` | `Tooltips` | Yes |
| Button slicer | [`advancedSlicerVisual`](advancedSlicerVisual.md) | `Values` | `Label`, `Tooltips` | Yes |
| Input slicer | [`textSlicer`](textSlicer.md) | `Values` | none | Yes |
| Azure Maps | [`azureMap`](azureMap.md) | `Category` | `Y`, `X`, `Series`, `Size`, `Tooltips`, `PathID`, `PointOrder` | No |
| Shape map | [`shapeMap`](shapeMap.md) | `Category` | `Series`, `Value`, `Tooltips` | No |
| Decomposition tree | [`decompositionTreeVisual`](decompositionTreeVisual.md) | `Analyze` | `ExplainBy`, `Tooltips` | No |
| Key influencers | [`keyDriversVisual`](keyDriversVisual.md) | none | `Target`, `ExplainBy`, `Details` | No |
| Narrative | [`aiNarratives`](aiNarratives.md) | none | none | No |
| Text box | [`textbox`](textbox.md) | none | none | Yes |
| Shape | [`shape`](shape.md) | none | none | Yes |
| Image | [`image`](image.md) | none | none | No |
| Button | [`actionButton`](actionButton.md) | none | none | Yes |
| Page navigator | [`pageNavigator`](pageNavigator.md) | none | none | No |
| Bookmark navigator | [`bookmarkNavigator`](bookmarkNavigator.md) | none | none | No |
| Paginated report | [`rdlVisual`](rdlVisual.md) | none | `parameterValues` | No |
| Goals (scorecard) | [`scorecard`](scorecard.md) | none | none | No |

## Don't use in new reports

| `visualType` | Use instead |
| --- | --- |
| [`filledMap`](filledMap.md) | azureMap |
| [`map`](map.md) | azureMap |
| [`qnaVisual`](qnaVisual.md) | nothing; Q&A is going away |
| [`card`](card.md) | cardVisual |
| [`multiRowCard`](multiRowCard.md) | cardVisual |
| [`table`](table.md) | tableEx |
| [`matrix`](matrix.md) | pivotTable |
| [`scriptVisual`](scriptVisual.md) | a built-in visual; R and Python visuals retire May 2027 |
| [`pythonVisual`](pythonVisual.md) | a built-in visual; R and Python visuals retire May 2027 |

## Other names in the tool

Listed by the tool without saying what they are for. Avoid unless you find one in an existing report: [`accessibleTable`](accessibleTable.md), [`animatedNumber`](animatedNumber.md), [`basicShape`](basicShape.md), [`dataQueryVisual`](dataQueryVisual.md), [`filterSlicer`](filterSlicer.md), [`heatMap`](heatMap.md), [`realTimeLineChart`](realTimeLineChart.md).

## Not listed by the tool

Copied from files saved by Desktop. `validate` warns that it doesn't know them.

| Visual | `visualType` | Field key |
| --- | --- | --- |
| Gantt | [`ganttChart`](ganttChart.md) | See its page |
| Power Apps | `PowerApps_PBI_CV_C29F1DCC_81F5_4973_94AD_0517D44CC06A` | `table` |
| Power Automate | `FlowVisual_C29F1DCC_81F5_4973_94AD_0517D44CC06A` | `table` |

**ArcGIS** is still missing. It asks you to accept Esri's terms before it can be added. After accepting them, add it once, save, and copy its name from `visual.json`.
