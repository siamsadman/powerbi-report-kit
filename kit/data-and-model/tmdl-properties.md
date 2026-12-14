# TMDL objects and properties: the semantic model's schema

Every object you can write in a [semantic model](semantic-model.md), with its properties and allowed values. Use it to look up a name. To learn how to write TMDL, read [tmdl.md](../project-files/tmdl.md).

**Where it comes from:** these tables were made by script on 2026-12-13 from the TMDL schema built into Power BI Desktop 2.160, so the names, values and starting values are exact. The explanations are ours, based on Microsoft's object model pages.

## How to read the tables

| Column | Meaning |
| --- | --- |
| Values | `code` values are the only ones allowed. "Block" means it has its own lines under it |
| If left out | The starting value. Empty means none, or that Desktop works it out |
| Level | Lowest [compatibility level](semantic-model.md#compatibility-level) needed. Empty means 1600 or lower |

Properties use `:`. DAX, Power Query and JSON use `=`. True/false properties can be written as just the name, such as `isHidden`.

**Most objects also accept these:**

| Property | What it's for |
| --- | --- |
| `///` above the object | Description, shown to report authors. Works on: database, model, table, column, measure, partition, hierarchy, level, expression, function, calculationGroup, calculationItem, calendar, role, perspective, kpi, variation, queryGroup. On anything else, such as a relationship, the model doesn't load (Tested on a relationship) |
| `lineageTag` | ID that keeps reports linked when something is renamed. Desktop adds it. Never copy one to another object |
| `sourceLineageTag` | The same, for the source object |
| `annotation`, `extendedProperty` | Extra notes. See [below](#annotation) |
| `changedProperty` | Marks what was changed on an object that comes from another model |

## Objects

| Object | Written as | Where |
| --- | --- | --- |
| [database](#database) | `database <Name>` | `database.tmdl` |
| [model](#model) | `model Model` | `model.tmdl` |
| [table](#table) | `table <Name>` | `tables/<Name>.tmdl` |
| [column](#column) | `column <Name>` from the source, or `column <Name> = <DAX>` for a calculated one | In its table |
| [measure](#measure) | `measure <Name> = <DAX>` | In any table |
| [partition](#partition) | `partition <Name> = <type>` | In its table. Each table needs at least one |
| [relationship](#relationship) | `relationship <Name>` | `relationships.tmdl` |
| [hierarchy](#hierarchy) | `hierarchy <Name>` | In its table |
| [level](#level) | `level <Name>` | In a hierarchy |
| [expression](#expression) | `expression <Name> = <M>` | `expressions.tmdl` |
| [function](#function) | `function <Name> = (<inputs>) => <DAX>` | `functions.tmdl` |
| [calculationGroup](#calculationgroup) | `calculationGroup` | In a table of its own |
| [calculationItem](#calculationitem) | `calculationItem <Name> = <DAX>` | In a calculation group |
| [calendar](#calendar) | `calendar <Name>` | In the date table |
| [role](#role) | `role <Name>` | `roles/<Name>.tmdl` |
| [tablePermission](#tablepermission) | `tablePermission <Table> = <DAX>` | In a role |
| [perspective](#perspective) | `perspective <Name>` | `perspectives/<Name>.tmdl` |
| [perspectiveTable](#perspectivetable) | `perspectiveTable <Table>` | In a perspective |
| [cultureInfo](#cultureinfo) | `cultureInfo <code>` | `cultures/<code>.tmdl` |
| [kpi](#kpi) | `kpi` | Under a measure |
| [refreshPolicy](#refreshpolicy) | `refreshPolicy` | In a table, right after the table's own line |
| [alternateOf](#alternateof) | `alternateOf` | Under a column of an aggregation table |
| [variation](#variation) | `variation <Name>` | Under a date column |
| [queryGroup](#querygroup) | `queryGroup <Folder>` | `model.tmdl` |
| [annotation](#annotation) | `annotation <Name> = <value>` | Under almost anything |
| [extendedProperty](#extendedproperty) | `extendedProperty <Name> = <JSON or text>` | Under almost anything |

## database

`database <Name>`. `database.tmdl`.

| Property | Values | If left out | What it does |
| --- | --- | --- | --- |
| `id` | Text |  | Fixed identifier. Leave out |
| `compatibilityLevel` | Whole number |  | Which features the model may use. See [the list](semantic-model.md#compatibility-level) |
| `compatibilityMode` | `analysisServices`, `powerBI`, `excel` |  | `powerBI` for these projects |
| `language` | Whole number |  | Number of the default language |
| `storageLocation` | Text |  | Server setting. Leave out |
| `readWriteMode` | `readWrite`, `readOnly`, `readOnlyExclusive` | `readWrite` | Server setting. Leave out |
| `unicodeCharacterBehavior` | `codeUnits`, `codePoints` | `codeUnits` | How special characters such as emoji are counted in text: as code units or as whole characters |

The name after `database` can be left out.

## model

`model Model`. `model.tmdl`.

| Property | Values | If left out | Level | What it does |
| --- | --- | --- | --- | --- |
| `storageLocation` | Text |  |  | Server setting. Leave out |
| `defaultMode` | `import`, `directQuery`, `dual`, `directLake` | `import` |  | Storage mode for partitions that say `default` |
| `defaultDataView` | `full`, `sample`, `default` | `full` |  | Full data, or a sample while designing DirectQuery |
| `culture` | Text |  |  | Language used for formatting and sorting, such as `en-US` |
| `collation` | Text |  |  | Sort and comparison rules |
| `defaultPowerBIDataSourceVersion` | `powerBI_V1`, `powerBI_V2`, `powerBI_V3` |  |  | Always `powerBI_V3` in new projects |
| `forceUniqueNames` | True/false | false |  | `true` stops a measure from sharing a name with any column |
| `discourageImplicitMeasures` | True/false | false |  | Stops readers from summing plain columns. **Required when there is a calculation group** |
| `dataSourceVariablesOverrideBehavior` | `disallow`, `allow` | `disallow` |  | Whether queries may override source variables |
| `dataSourceDefaultMaxConnections` | Whole number | 10 |  | Most connections to one source at once |
| `sourceQueryCulture` | Text |  |  | Language Power Query uses when it reads dates and numbers |
| `mAttributes` | Text |  |  | Extra Power Query attributes |
| `discourageCompositeModels` | True/false | false |  | Asks others not to build on top of this model |
| `disableAutoExists` | Whole number |  |  | Obsolete |
| `maxParallelismPerRefresh` | Whole number |  |  | Most refresh tasks at once |
| `maxParallelismPerQuery` | Whole number |  |  | Most parallel work inside one query |
| `directLakeBehavior` | `automatic`, `directLakeOnly`, `directQueryOnly` | `automatic` | 1604 | What Direct Lake on SQL does when it can't read a table directly: fall back to DirectQuery, fail, or always use DirectQuery |
| `valueFilterBehavior` | `automatic`, `independent`, `coalesced` | `automatic` | 1606 | How `SUMMARIZECOLUMNS` applies several filters on one table: separately, or combined first |
| `selectionExpressionBehavior` | `automatic`, `visual`, `nonVisual` | `automatic` | 1609 | What calculation groups show for subtotals and several picks |
| `metadataAccessPolicy` | `inherited`, `basic`, `calculationDefinitions` | `inherited` | 1703 | Whether people with read access can see formulas |
| `defaultDirectLakeIndexingBehavior` | `auto`, `explicit`, `full`, `default` | `auto` | Preview | Preview |
| `defaultMeasure` | Name of a measure |  |  | Default measure |
| `dataAccessOptions` | Block |  |  | Power Query options: `fastCombine` ignores privacy levels, `legacyRedirects` allows https to http, `returnErrorValuesAsNull` turns cell errors into blanks |
| `automaticAggregationOptions` | Block |  |  | Settings for automatic aggregations |

## table

`table <Name>`. `tables/<Name>.tmdl`.

| Property | Values | If left out | Level | What it does |
| --- | --- | --- | --- | --- |
| `isHidden` | True/false | false |  | Hides it from the field list. Formulas can still use it |
| `showAsVariationsOnly` | True/false | false |  | Used by automatic date tables |
| `isPrivate` | True/false | false |  | Hides it from client tools completely |
| `alternateSourcePrecedence` | Whole number |  |  | Which aggregation table wins if several match. Higher first |
| `excludeFromModelRefresh` | True/false | false |  | A refresh of the whole model skips this table once it has data |
| `systemManaged` | True/false | false |  | Made and removed by the system. Don't set |
| `excludeFromAutomaticAggregations` | True/false | false |  | Keep it out of automatic aggregations |
| `directLakeIndexingBehavior` | `auto`, `explicit`, `full`, `default` | `default` | Preview | Preview |
| `dataCategory` | Text |  |  | `Time` marks a date table |
| `defaultDetailRowsDefinition` | DAX |  |  | Rows shown by "see records" for every measure here |
| `refreshPolicy` | Block |  |  | Incremental refresh. See [below](#refreshpolicy) |
| `calculationGroup` | Block |  |  | Makes this table a calculation group. See [below](#calculationgroup) |

## column

`column <Name>` from the source, or `column <Name> = <DAX>` for a calculated one. In its table.

| Property | Values | If left out | Level | What it does |
| --- | --- | --- | --- | --- |
| `type` | `data`, `calculated`, `calculatedTableColumn` |  |  | Leave out. It's worked out from the rest |
| `dataType` | `string`, `int64`, `double`, `dateTime`, `decimal`, `boolean`, `binary`, `variant` |  |  | See [column types](semantic-model.md#column-types) |
| `isHidden` | True/false | false |  | Hides it from the field list. Formulas can still use it |
| `isUnique` | True/false | false |  | Says the values are unique |
| `isKey` | True/false | false |  | Unique ID of the table. Needed on the date column of a date table |
| `isNullable` | True/false | true |  | `false` makes refresh fail on empty values |
| `formatString` | Text |  |  | How values look, such as `#,##0` |
| `isAvailableInMdx` | True/false | true |  | `false` saves memory on columns never used in Excel |
| `keepUniqueRows` | True/false | false |  | Groups by the table key instead of by the value |
| `displayOrdinal` | Whole number |  |  | Position in a list |
| `sourceProviderType` | Text |  |  | Type in the source database, for DirectQuery |
| `displayFolder` | Text |  |  | Folder in the field list. Use `\` for a folder inside a folder |
| `encodingHint` | `default`, `hash`, `value` | `default` |  | How to compress it. `value` suits numbers you add up, `hash` suits keys |
| `stringIndexingBehavior` | `off`, `auto`, `explicit`, `full` | `auto` | 1706 | Search index for text |
| `fullTextIndexingBehavior` | `off`, `auto`, `explicit`, `full` | `off` | 1708 | Index for [text search](../project-files/tmdl.md#detail-rows-calendars-and-text-search-tested) |
| `dataCategory` | Text |  |  | What it holds, such as `City`, `WebUrl` or `ImageUrl` |
| `alignment` | `default`, `left`, `right`, `center` | `default` |  | Text alignment |
| `tableDetailPosition` | Whole number |  |  | Place in the default set of columns |
| `isDefaultLabel` | True/false | false |  | Use as the row's label |
| `isDefaultImage` | True/false | false |  | Use as the row's picture |
| `summarizeBy` | `default`, `none`, `sum`, `min`, `max`, `count`, `average`, `distinctCount` |  |  | What happens when a number is dropped on a visual. Use `none` for IDs and years. If left out, whole and decimal numbers are summed |
| `isDataTypeInferred` | True/false |  |  | Desktop sets this |
| `sourceColumn` | Text |  |  | Name of the column in the query. In a DAX table, `[Name]` |
| `sortByColumn` | Name of a column |  |  | Sort by another column, such as month name by month number |
| `relatedColumnDetails` | Block |  |  | Holds `groupByColumn`, as in a [field parameter](modeling-and-dax.md#other-objects) |
| `alternateOf` | Block |  |  | Marks a column of an aggregation table. See [below](#alternateof) |
| `variation` | One or more |  |  | Links a date column to a date hierarchy. See [below](#variation) |
| `isNameInferred` | True/false |  |  | Desktop sets this, in DAX tables |
| `columnOrigin` | Name of a column |  |  | Column a DAX table column came from |
| `expression` | DAX |  |  | The DAX, for a calculated column. Written after `=` |
| `expressionContext` | `standard`, `userContext` | `standard` |  | `userContext` lets a calculated column depend on the reader, such as their language |

## measure

`measure <Name> = <DAX>`. In any table.

| Property | Values | If left out | Level | What it does |
| --- | --- | --- | --- | --- |
| `expression` | DAX |  |  | The DAX. Written after `=` |
| `dataType` | `string`, `int64`, `double`, `dateTime`, `decimal`, `boolean`, `binary`, `variant` |  |  | Worked out by the model. Leave out |
| `formatString` | Text |  |  | How the number looks |
| `isHidden` | True/false | false |  | Hides it from the field list. Formulas can still use it |
| `isSimpleMeasure` | True/false | false |  | Made automatically by a tool. Leave out |
| `displayFolder` | Text |  |  | Folder in the field list. Use `\` for a folder inside a folder |
| `dataCategory` | Text |  |  | Such as `ImageUrl` or `WebUrl` |
| `kpi` | Block |  |  | Target and status. See [below](#kpi) |
| `detailRowsDefinition` | DAX |  |  | Rows shown by "see records" |
| `formatStringDefinition` | DAX |  | 1601 | DAX that returns the format, written `formatStringDefinition = <DAX>`. Use it instead of `formatString` |

## partition

`partition <Name> = <type>`. In its table. Each table needs at least one.

| Property | Values | If left out | Level | What it does |
| --- | --- | --- | --- | --- |
| `sourceType` | `query`, `calculated`, `m`, `entity`, `policyRange`, `calculationGroup`, `inferred` |  |  | Written after `=`. Use `m` for Power Query, `calculated` for a DAX table, `calculationGroup`, `entity` for Direct Lake, `policyRange` for incremental refresh |
| `mode` | `import`, `directQuery`, `default`, `dual`, `directLake` | `default` |  | [Storage mode](semantic-model.md#storage-modes) |
| `dataView` | `full`, `sample`, `default` | `default` |  | Full data or a design sample |
| `queryGroup` | Name of a query group |  |  | Folder in Power Query Editor |
| `source` | Block |  |  | What it loads. See the next table |
| `dataCoverageDefinition` | DAX |  | 1603 | DAX that says which rows a DirectQuery partition holds, so others can be skipped |

**What goes under `source`, by type:**

| Type | Write |
| --- | --- |
| `m` | `source =` and the Power Query code |
| `calculated` | `source =` and the DAX table |
| `calculationGroup` | Nothing |
| `entity` | `source`, then `entityName`, `schemaName` and `expressionSource` under it |
| `policyRange` | `source`, then `start`, `end` and `granularity` under it. Power BI makes these after publishing |
| `query` | `query` and `dataSource`. Older models only |

## relationship

`relationship <Name>`. `relationships.tmdl`.

| Property | Values | If left out | What it does |
| --- | --- | --- | --- |
| `type` | `singleColumn` |  | Only one value. Leave out |
| `isActive` | True/false | true | Only one active path between two tables |
| `crossFilteringBehavior` | `oneDirection`, `bothDirections`, `automatic` | `oneDirection` | Which way filters flow. `oneDirection` is from the `to` table to the `from` table |
| `joinOnDateBehavior` | `dateAndTime`, `datePartOnly` | `dateAndTime` | Whether times count when two date columns are matched |
| `relyOnReferentialIntegrity` | True/false | false | Desktop's "Assume referential integrity". Faster DirectQuery, but unmatched rows vanish. Not tested; Microsoft's object page calls it unused |
| `securityFilteringBehavior` | `oneDirection`, `bothDirections`, `none` | `oneDirection` | Which way [role](../sharing/security.md) filters flow |
| `fromCardinality` | `none`, `one`, `many` | `many` | Many or one |
| `toCardinality` | `none`, `one`, `many` | `one` | Many or one |
| `fromColumn` | Name of a column |  | Required. The many side, `Table.Column` |
| `toColumn` | Name of a column |  | Required. The one side |

## hierarchy

`hierarchy <Name>`. In its table.

| Property | Values | If left out | What it does |
| --- | --- | --- | --- |
| `isHidden` | True/false | false | Hides it from the field list. Formulas can still use it |
| `displayFolder` | Text |  | Folder in the field list. Use `\` for a folder inside a folder |
| `hideMembers` | `default`, `hideBlankMembers` | `default` | Hides blank levels in an uneven hierarchy |
| `level` | One or more |  | One per level, top first |

## level

`level <Name>`. In a hierarchy.

| Property | Values | What it does |
| --- | --- | --- |
| `ordinal` | Whole number | Position. Leave out; the written order is used |
| `column` | Name of a column | Column from the same table |

## expression

`expression <Name> = <M>`. `expressions.tmdl`.

| Property | Values | What it does |
| --- | --- | --- |
| `expression` | Power Query | The Power Query code. Written after `=` |
| `kind` | `m` | Only one value. Leave out |
| `mAttributes` | Text | Extra Power Query attributes |
| `remoteParameterName` | Text | Parameter name in a model this one builds on |
| `queryGroup` | Name of a query group | Folder in Power Query Editor |
| `parameterValuesColumn` | Name of a column | Lets a slicer on this column change the parameter (DirectQuery) |
| `expressionSource` | Name of an expression | Expression that points to that model |

## function

`function <Name> = (<inputs>) => <DAX>`. `functions.tmdl`.

| Property | Values | If left out | What it does |
| --- | --- | --- | --- |
| `expression` | DAX |  | Inputs and DAX. Written after `=` |
| `isHidden` | True/false | false | Hides it from the field list. Formulas can still use it |

Needs level 1702.

## calculationGroup

`calculationGroup`. In a table of its own.

| Property | Values | Level | What it does |
| --- | --- | --- | --- |
| `precedence` | Whole number |  | Order, when there are several groups. The highest number is evaluated first |
| `multipleOrEmptySelectionExpression` | DAX | 1605 | DAX used when several items are picked. Written after `=` |
| `noSelectionExpression` | DAX | 1605 | DAX used when nothing is picked. Written after `=` |
| `calculationItem` | One or more |  | One per choice |

## calculationItem

`calculationItem <Name> = <DAX>`. In a calculation group.

| Property | Values | What it does |
| --- | --- | --- |
| `expression` | DAX | The DAX, usually with `SELECTEDMEASURE()` |
| `ordinal` | Whole number | Order, from 0. Leave out to use the written order |
| `formatStringDefinition` | DAX | DAX that returns a format |

## calendar

`calendar <Name>`. In the date table.

| Property | Values | What it does |
| --- | --- | --- |
| `calendarColumnGroup` | One or more | `calendarColumnGroup = <unit>`, with `primaryColumn` and any `associatedColumn` under it |

Needs level 1701.

**Units:** `year`, `semester`, `semesterOfYear`, `quarter`, `quarterOfYear`, `quarterOfSemester`, `month`, `monthOfYear`, `monthOfSemester`, `monthOfQuarter`, `week`, `weekOfYear`, `weekOfSemester`, `weekOfQuarter`, `weekOfMonth`, `date`, `dayOfYear`, `dayOfSemester`, `dayOfQuarter`, `dayOfMonth`, `dayOfWeek`.

For columns that go with time but aren't a unit, such as "Is holiday", write `calendarColumnGroup` without `=` and list them with `column`.

## role

`role <Name>`. `roles/<Name>.tmdl`.

| Property | Values | If left out | What it does |
| --- | --- | --- | --- |
| `modelPermission` | `none`, `read`, `readRefresh`, `refresh`, `administrator` | `none` | Use `read` |
| `member` | One or more |  | Who is in it. Usually added online, not here |
| `tablePermission` | One or more |  | Rule for one table |

`member 'name@company.com'` can be followed by `= user`, `= group`, `= auto` or `= activeDirectory`.

## tablePermission

`tablePermission <Table> = <DAX>`. In a role.

| Property | Values | If left out | What it does |
| --- | --- | --- | --- |
| `filterExpression` | DAX |  | True for rows to show. Written after `=` |
| `metadataPermission` | `default`, `none`, `read` | `default` | `none` hides the whole table |
| `columnPermission` | One or more |  | `columnPermission <Column> = none` hides one column |

## perspective

`perspective <Name>`. `perspectives/<Name>.tmdl`.

| Property | Values | What it does |
| --- | --- | --- |
| `perspectiveTable` | One or more | One per table to include |

## perspectiveTable

`perspectiveTable <Table>`. In a perspective.

| Property | Values | If left out | What it does |
| --- | --- | --- | --- |
| `includeAll` | True/false | false | Include everything in the table |
| `perspectiveColumn` | One or more |  | One per column |
| `perspectiveHierarchy` | One or more |  | One per hierarchy |
| `perspectiveMeasure` | One or more |  | One per measure |

## cultureInfo

`cultureInfo <code>`. `cultures/<code>.tmdl`.

| Property | Values | What it does |
| --- | --- | --- |
| `translations` | Block | Translated names. See [the example](../sharing/translations-and-perspectives.md#names-tested) |
| `linguisticMetadata` | Block | Synonyms for Q&A and Copilot, as JSON. Written by Desktop |

## kpi

`kpi`. Under a measure.

| Property | Values | What it does |
| --- | --- | --- |
| `targetDescription` | Text | Note about the goal |
| `targetExpression` | DAX | DAX for the goal. Written after `=` |
| `targetFormatString` | Text | How the goal looks |
| `statusGraphic` | Text | Icon set, such as `Three Circles Colored` |
| `statusDescription` | Text | Note |
| `statusExpression` | DAX | DAX that returns -1, 0 or 1 |
| `trendGraphic` | Text | Icon set |
| `trendDescription` | Text | Note |
| `trendExpression` | DAX | DAX for the trend |

## refreshPolicy

`refreshPolicy`. In a table, right after the table's own line.

| Property | Values | If left out | What it does |
| --- | --- | --- | --- |
| `policyType` | `basic` |  | Use `basic` |
| `mode` | `import`, `hybrid` | `import` | `hybrid` adds a live DirectQuery partition (Premium or Fabric) |
| `rollingWindowGranularity` | `day`, `month`, `quarter`, `year` |  | Unit for how much to keep |
| `rollingWindowPeriods` | Whole number |  | How many to keep |
| `incrementalGranularity` | `day`, `month`, `quarter`, `year` |  | Unit for how much to reload |
| `incrementalPeriods` | Whole number |  | How many to reload |
| `incrementalPeriodsOffset` | Whole number |  | Shift, such as -1 to skip the unfinished day |
| `pollingExpression` | Power Query |  | Power Query code that returns a "last changed" value. Unchanged periods are skipped |
| `sourceExpression` | Power Query |  | The query, with `RangeStart` and `RangeEnd` |

## alternateOf

`alternateOf`. Under a column of an aggregation table.

| Property | Values | If left out | What it does |
| --- | --- | --- | --- |
| `summarization` | `groupBy`, `sum`, `count`, `min`, `max` | `groupBy` | How the column was summarised |
| `baseColumn` | Name of a column |  | Column in the detailed table |
| `baseTable` | Name of a table |  | For row counts, the detailed table. Use one of the two |

## variation

`variation <Name>`. Under a date column.

| Property | Values | If left out | What it does |
| --- | --- | --- | --- |
| `isDefault` | True/false | false | The one used by default |
| `relationship` | Name of a relationship |  | Relationship to the date table |
| `defaultHierarchy` | Name of a hierarchy |  | Hierarchy shown |
| `defaultColumn` | Name of a column |  | Column shown |

## queryGroup

`queryGroup <Folder>`. `model.tmdl`.

It has no settings of its own besides the name and description.

## annotation

`annotation <Name> = <value>`. Under almost anything.

| Property | Values | What it does |
| --- | --- | --- |
| `value` | Text | Any text. Power BI and other tools store their own notes here |

## extendedProperty

`extendedProperty <Name> = <JSON or text>`. Under almost anything.

| Property | Values | What it does |
| --- | --- | --- |
| `value` | Text | The value. Written after `=` |
| `type` | `string`, `json` | Worked out from the value |

## Rarely needed

| Object | What it is |
| --- | --- |
| `dataSource` | Connection settings in models made for Analysis Services. Power BI projects put the connection in Power Query instead. Never store a password in one |
| `bindingInfo` | Hint that ties a source to a Fabric connection. Level 1608 |
| `analyticsAIMetadata`, `excludedArtifact`, `package` | Preview features. Don't write them by hand |

## Sources (read 2026-12-13)

- The schema printed by Desktop's own library: `TmdlSerializer.GenerateSchema()` in `Microsoft.PowerBI.Tabular.dll`, version 2.160
- [Object model reference](https://learn.microsoft.com/en-us/dotnet/api/microsoft.analysisservices.tabular?view=analysisservices-dotnet) and [TMDL objects](https://learn.microsoft.com/en-us/analysis-services/tmdl/tmdl-reference-tabular-object)
