# The semantic model

What a semantic model is, what it's made of, and the choices you make once at the start. Parts marked **Tested** were run in Power BI Desktop 2.160 on 2026-12-13.

| I want to | Go to |
| --- | --- |
| Know what's in a semantic model | [The parts](#the-parts) |
| Know which file holds what | [Files](#files-in-the-semanticmodel-folder) |
| Choose between import, DirectQuery, Dual and Direct Lake | [Storage modes](#storage-modes) |
| Choose a column type | [Column types](#column-types) |
| Know how big a model can be | [Size and limits](#size-and-limits) |
| Look up a property name | [tmdl-properties.md](tmdl-properties.md) |
| Decide which tables to make | [star-schema.md](star-schema.md) |
| Find mistakes before opening Desktop | [Check the model](../project-files/checking-and-tools.md#check-the-semantic-model) |

## What it is

The semantic model is the layer between the raw data and the report. It holds the tables, how they connect, and the formulas, under names people understand. It used to be called a **dataset**, and old file and setting names still say so.

- A report holds only pages and visuals. Every number in it comes from the semantic model.
- One model can feed many reports.
- "Schema" can mean two things. The model's schema is its tables, columns and relationships. A JSON schema is the rule book for a project file; see [json-schemas.md](../project-files/json-schemas.md).

## The parts

| Part | What it is | Example |
| --- | --- | --- |
| **Table** | Rows of data | Orders |
| **Column** | One field, loaded from the source or worked out with DAX | Amount |
| **Measure** | A formula worked out when someone looks at it | Revenue |
| **Partition** | How a table gets its rows, and its storage mode. Most tables have one | The Power Query code |
| **Relationship** | Link between two tables that carries filters | Orders to Product |
| **Hierarchy** | Columns to drill through | Category, Product |
| **Expression** | Shared query or [parameter](data-and-refresh.md#put-the-location-in-a-parameter) | DataFolder |
| **Function** | Your own DAX function | AddTax |
| **Calculation group** | One change applied to any measure | Year to date |
| **Calendar** | Says which columns are year, week and so on | Weeks |
| **Role** | Who sees which rows. See [security.md](../sharing/security.md) | Food only |
| **Perspective** | Shorter field list | Simple |
| **Culture** | Translated names | fr-FR |
| **Annotation** | Note for tools | `PBI_ResultType` |

Every property of each one is in [tmdl-properties.md](tmdl-properties.md).

### Column or measure?

| | Calculated column | Measure |
| --- | --- | --- |
| Worked out | At refresh, for each row | When a visual asks, for what's shown |
| Takes memory | Yes | No |
| Use in a slicer, axis or relationship | Yes | No |
| Use for totals and percentages | No | **Yes** |

If you need a column, make it in the source or in Power Query first. Use a DAX column only when it needs other tables or measures.

## Files in the SemanticModel folder

```
<Name>.SemanticModel/
  definition.pbism           REQUIRED: format version
  .platform                  name and ID for Fabric
  definition/
    database.tmdl            compatibility level
    model.tmdl               language, settings, table order
    relationships.tmdl       all relationships
    expressions.tmdl         parameters and shared queries
    functions.tmdl           DAX functions
    tables/<Table>.tmdl      columns, measures, hierarchies, partitions
    roles/  perspectives/  cultures/
```

Files you don't need can be left out. The other files are explained in [pbip-projects.md](../project-files/pbip-projects.md#semantic-model-folder).

**`definition.pbism`**, complete (Tested):

```json
{
  "$schema": "https://developer.microsoft.com/json-schemas/fabric/item/semanticModel/definitionProperties/1.0.0/schema.json",
  "version": "4.2",
  "settings": {}
}
```

- `version` must be `4.0` or higher for TMDL. With `1.0`, the project didn't open (Tested).
- `settings` can hold two Q&A options. See [the list](../project-files/json-schema-properties.md#definitionpbism).

**`model.tmdl`**, the settings to start with (Tested):

```tmdl
model Model
	culture: en-US
	defaultPowerBIDataSourceVersion: powerBI_V3
	discourageImplicitMeasures
	sourceQueryCulture: en-US

annotation __PBI_TimeIntelligenceEnabled = 0
```

`discourageImplicitMeasures` makes people use your measures instead of summing columns. It can't be turned off while the model has a calculation group (Tested).

## Compatibility level

`compatibilityLevel` in `database.tmdl` decides which features the model may use. Use the [example's](../example/Example.SemanticModel/definition/database.tmdl) 1702 unless you need more. Raising it can't be undone in Desktop.

| Level | Adds |
| --- | --- |
| 1601 | Measure formats worked out with DAX |
| 1603 | Notes on which rows a DirectQuery partition holds |
| 1604 | Direct Lake |
| 1605 | Calculation groups: what to show when nothing or several items are picked |
| 1606, 1609 | Finer control of filters and calculation groups |
| 1701 | Calendars |
| 1702 | Your own DAX functions |
| 1703 | Control over who can read formulas |
| 1706, 1707 | Text indexes |
| 1708 | Text search |

These numbers come from Desktop's own library. Learn's page on compatibility levels only goes up to 1700. If the level is too low, the error names the level you need (Tested).

## Column types

| `dataType` | For | Watch out |
| --- | --- | --- |
| `int64` | Whole numbers, keys | Visuals show numbers above 9,007,199,254,740,991 inexactly |
| `decimal` | Money | Always 4 decimals |
| `double` | Other numbers | About 15 digits, can cause rounding differences |
| `string` | Text | Up to about 32,000 characters. Upper and lower case count as the same |
| `dateTime` | Dates and times | There's no separate date type. A hidden time makes two dates differ, so remove it in Power Query |
| `boolean` | True or false | |

`binary` is in the list but doesn't work in a model. `variant` is only for measures.

## Storage modes

Each table has a storage mode, set with `mode:` in its partition.

| Mode | Where the data is | Use it for |
| --- | --- | --- |
| `import` | Copied into the model at refresh | **Nearly everything** |
| `directQuery` | Stays in the database. Every visual sends a query | Data that's too big to copy, or must be live |
| `dual` | Both. Power BI picks the faster one | Dimension tables next to a DirectQuery fact table |
| `directLake` | Files in Fabric, read straight into memory | Very large data that's already in Fabric |

[Import or DirectQuery?](data-and-refresh.md#import-or-directquery) compares the first two in detail.

- **Composite model:** a model with more than one mode, or with more than one DirectQuery source.
- **Hybrid table:** one table with imported older rows and a live partition for new ones. Needs Premium or Fabric. Use `mode: hybrid` in the [refresh policy](tmdl-properties.md#refreshpolicy).
- **Live connection:** the report uses a model that's online, so the project has no model of its own.
- You can change DirectQuery to Import or Dual. Plan as if you can't go back.

**In TMDL.** Desktop's library accepted all four, but only `import` was run with data. The rest need a server or Fabric.

```tmdl
	partition Orders = m
		mode: directQuery
		source =
				let
					Source = Sql.Database(Server, Database),
					Orders = Source{[Schema = "dbo", Item = "Orders"]}[Data]
				in
					Orders
```

For Dual, write `mode: dual` in the same place. Direct Lake uses an `entity` partition and a shared expression:

```tmdl
	partition Orders = entity
		mode: directLake
		source
			entityName: orders
			schemaName: dbo
			expressionSource: 'DirectLake - Lakehouse'
```

Make the first Direct Lake table in Desktop or Fabric and copy the expression it writes.

### Composite models: what to know

- Links between tables in different sources are **limited**: rows without a match disappear, and `RELATED` doesn't work. See [star-schema.md](star-schema.md#regular-and-limited-relationships).
- Setting dimension tables to `dual` avoids this when they come from the same source.
- For links between sources, use columns with fewer than 50,000 different values.
- Values from one source can be sent to another as part of a query. Don't mix confidential data with a source others can watch.
- You can build on a model that's online, and others on yours, up to three in a row.

### Direct Lake: what to know

- Needs a Fabric capacity. It doesn't work in My Workspace.
- There are two kinds. **On OneLake** can use several Fabric sources and be mixed with import tables. **On SQL** uses one source, can read views, and falls back to DirectQuery when it can't read a table directly.
- Prepare the data in Fabric. There's no Power Query step in the model.
- A refresh only looks up the newest files, so it takes seconds.

## Size and limits

| Where the model runs | Largest model |
| --- | --- |
| Pro | 1 GB |
| Uploading from Desktop | 10 GB |
| Fabric F2 to F8 | 3 GB of memory |
| F16 / F32 | 5 GB / 10 GB |
| F64 / F128 / F256 | 25 GB / 50 GB / 100 GB |
| F512 / F1024 and up | 200 GB / 400 GB |

- To go over 10 GB online, turn on **Large semantic model storage format** in the model's settings.
- A full refresh needs about **twice** the model's memory, because the old copy stays in use meanwhile.
- Imported data usually shrinks to about a tenth of its size.

Limits of the engine itself, rarely reached:

| Thing | Most |
| --- | --- |
| Tables and columns together | 16,000 |
| Different values in one column | 1,999,999,997 |
| Relationships | 8,000 |
| Roles | 1,000 |
| Length of a name | 512 characters |

**What makes a model smaller:** remove columns you don't use, load fewer years, summarise rows, split date and time, use whole numbers as keys, and turn off automatic date tables.

## Names

- A measure can't have the same name as a column in **its own** table, or as any other measure (both Tested).
- It can share a name with a table, or with a column in another table (Tested). It's clearer not to.
- Use names readers understand: `Order Date`, not `ORD_DT`.

## More examples (Tested)

All of these loaded and gave the right results.

**Function**, in `functions.tmdl`, and a measure that uses it:

```tmdl
/// Adds tax to an amount
/// @param {NUMERIC} amount - The amount before tax
function AddTax = (amount : NUMERIC) => amount * 1.1
```

```tmdl
	measure 'Revenue with Tax' = AddTax([Revenue])

		formatStringDefinition = IF([Revenue] >= 200, "$#,##0", "$#,##0.00")
```

**Target and status on a measure:**

```tmdl
	measure 'Revenue Status' = [Revenue]
		formatString: $#,##0

		kpi
			targetExpression = 300
			targetFormatString: $#,##0
			statusGraphic: Three Circles Colored
			statusExpression = IF([Revenue] >= 300, 1, -1)
```

**Calculated column:**

```tmdl
	column 'Product Label' = 'Product'[Category] & ": " & 'Product'[Product]
		summarizeBy: none
```

**Two partitions**, so each can be refreshed by itself:

```tmdl
	partition 2024 = m
		mode: import
		source = #table(type table [Month = text, Units = Int64.Type], {{"2024-12", 5}})

	partition 2025 = m
		mode: import
		source = #table(type table [Month = text, Units = Int64.Type], {{"2025-01", 7}})
```

**Calculation group with an answer for "several picked".** The rest of the table is in [modeling-and-dax.md](modeling-and-dax.md#other-objects):

```tmdl
	calculationGroup
		precedence: 1

		multipleOrEmptySelectionExpression = "Pick one"

		noSelectionExpression = SELECTEDMEASURE()

		calculationItem Current = SELECTEDMEASURE()

		calculationItem 'Year to date' = CALCULATE(SELECTEDMEASURE(), DATESYTD('Date'[Date]))
```

**Query folders:** put `queryGroup Settings` in `model.tmdl`, then `queryGroup: Settings` under an expression or partition.

## Sources (read 2026-12-13)

- [Semantic models](https://learn.microsoft.com/en-us/power-bi/connect-data/service-datasets-understand) and [their modes](https://learn.microsoft.com/en-us/power-bi/connect-data/service-dataset-modes-understand)
- [Table storage modes](https://learn.microsoft.com/en-us/power-bi/transform-model/desktop-storage-mode), [composite models](https://learn.microsoft.com/en-us/power-bi/transform-model/desktop-composite-models) and [Direct Lake](https://learn.microsoft.com/en-us/fabric/fundamentals/direct-lake-overview)
- [Semantic model folder](https://learn.microsoft.com/en-us/power-bi/developer/projects/projects-dataset)
- [Data types](https://learn.microsoft.com/en-us/power-bi/transform-model/desktop-data-types)
- [Capacity sizes](https://learn.microsoft.com/en-us/fabric/enterprise/powerbi/service-premium-what-is), [large models](https://learn.microsoft.com/en-us/fabric/enterprise/powerbi/service-premium-large-models), [engine limits](https://learn.microsoft.com/en-us/analysis-services/multidimensional-models/olap-physical/maximum-capacity-specifications-analysis-services) and [making models smaller](https://learn.microsoft.com/en-us/power-bi/guidance/import-modeling-data-reduction)
- [DAX functions you write yourself](https://learn.microsoft.com/en-us/dax/best-practices/dax-user-defined-functions)
- Compatibility levels: read from `Microsoft.PowerBI.Tabular.dll` in Desktop 2.160
