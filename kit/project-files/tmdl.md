# TMDL: writing the semantic model

How to write the files. What the parts are for: [semantic-model.md](../data-and-model/semantic-model.md). Every object, property and allowed value: [tmdl-properties.md](../data-and-model/tmdl-properties.md). Which tables to make: [star-schema.md](../data-and-model/star-schema.md).

## Files in `definition/`

```
database.tmdl   model.tmdl   relationships.tmdl
expressions.tmdl (parameters, shared queries)   functions.tmdl   dataSources.tmdl
tables/<Table>.tmdl   roles/<Role>.tmdl   cultures/<xx-XX>.tmdl   perspectives/<Name>.tmdl
```

A table's columns, measures, hierarchies and partitions all live in that table's file.

## Example

```tmdl
/// One row per order line
table Sales

	/// Total sales value
	measure 'Sales Amount' = SUMX('Sales', 'Sales'[Quantity] * 'Sales'[Net Price])
		formatString: $ #,##0

	measure 'Sales LY' =
			VAR ly = CALCULATE([Sales Amount], SAMEPERIODLASTYEAR('Calendar'[Date]))
			RETURN ly
		formatString: $ #,##0

	column 'Product Key'
		dataType: int64
		isHidden
		summarizeBy: none
		sourceColumn: ProductKey

	partition Sales-Partition = m
		mode: import
		source =
				let
					Source = Sql.Database(Server, Database)
				in
					Source
```

In `relationships.tmdl`:

```tmdl
relationship cdb6e6a9-c9d1-42b9-b9e0-484a1bc7e123
	fromColumn: Sales.'Product Key'
	toColumn: Product.'Product Key'
```

In `expressions.tmdl`:

```tmdl
expression Server = "localhost" meta [IsParameterQuery=true, Type="Text", IsParameterQueryRequired=true]
```

## Syntax rules

| Rule | Detail |
| --- | --- |
| Indentation | One **tab** per level: object, then its properties, then multi-line expressions one level deeper. Wrong indentation is a parsing error |
| `=` | Default properties and expressions (DAX, M) |
| `:` | Every other property; the value stays on one line |
| True/false | `isHidden` alone means true; or `isHidden: false` |
| Quoting names | Single quotes if the name has a space, `.`, `=`, `:` or `'`. Double any `'` inside |
| Text values | Double quotes only needed for leading or trailing spaces. Double any `"` inside |
| Full references | `'Table 1'.'Column 1'` |
| Descriptions | `///` directly above the object, with no blank line between. Not allowed on relationships |
| Verbatim expressions | Wrap in three backticks to keep exact spacing |
| Duplicates | Declaring the same property or measure twice is an error, even across files |
| Case | Reading ignores case; written files use camelCase |

## Table order and adding a table

`model.tmdl` lists items in order with `ref table Calendar`, `ref role X` and so on.

- A file without a `ref` still loads, at the end.
- A `ref` without a file is ignored.

## Roles

```tmdl
role 'Store Role'
	modelPermission: read
	tablePermission Store = 'Store'[Store Code] IN {1, 10, 20}
```

Members are added as `member 'user@company.com'`, or with `= group`. Roles per person, hidden columns and testing are in [security.md](../sharing/security.md).

## Translations and perspectives

`cultures/fr-FR.tmdl` and `perspectives/<Name>.tmdl`. Tested examples: [translations-and-perspectives.md](../sharing/translations-and-perspectives.md).

## Detail rows, calendars and text search (Tested)

**Detail rows**, read by `DETAILROWS([Revenue])`. This line must come **after** `formatString`, or loading fails with an indentation error:

```tmdl
	measure Revenue = SUM(Sales[Amount])
		formatString: $#,##0

		detailRowsDefinition = SELECTCOLUMNS(Sales, "Date", Sales[Date], "Amount", Sales[Amount])
```

**Calendar**, needed for week functions such as `TOTALWTD([Revenue], 'Weeks')`. It goes inside the date table and needs compatibility level 1701 or higher:

```tmdl
	calendar Weeks
		calendarColumnGroup = year
			primaryColumn: Year

		calendarColumnGroup = week
			primaryColumn: 'Week Start'

		calendarColumnGroup = date
			primaryColumn: Date
```

**Text search**, for `TEXTCONTAINS` and `TEXTSIMILARITY`: put `fullTextIndexingBehavior: full` on the text column, with compatibility level 1708.

The level is `compatibilityLevel` in `database.tmdl`. Raising it can't be undone in Desktop, so only raise it when you need one of these.

## TMDL scripts

A script is different from a model file. It starts with one command, such as `createOrReplace`, and runs in Desktop's TMDL view. It replaces the named objects **and everything under them**. To add one measure without replacing its table, put it under `ref table Sales`.

## Errors

- `TmdlFormatException`: bad syntax, such as a wrong keyword or indentation.
- `TmdlSerializationException`: valid syntax, but it breaks a model rule, such as a wrong value type.
- Both give the file, line number and line text. Desktop shows the location too.
- To find them without opening Desktop, use the [model check](checking-and-tools.md#check-the-semantic-model).

## Sources (read 2026-12-13)

- [TMDL overview](https://learn.microsoft.com/en-us/analysis-services/tmdl/tmdl-overview)
- [Get started and errors](https://learn.microsoft.com/en-us/analysis-services/tmdl/tmdl-how-to)
- [Objects, translations, role members](https://learn.microsoft.com/en-us/analysis-services/tmdl/tmdl-reference-tabular-object)
- [TMDL scripts](https://learn.microsoft.com/en-us/analysis-services/tmdl/tmdl-scripts)
