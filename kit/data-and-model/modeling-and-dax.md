# Designing the model and writing DAX

A working model is in [example/](../example/Example.SemanticModel/definition/model.tmdl). Syntax rules are in [tmdl.md](../project-files/tmdl.md). New to this? Start with [the semantic model](semantic-model.md) and [star schema](star-schema.md).

## Tables and relationships

- Use a **star schema**: fact tables hold events (sales), dimension tables hold descriptions (product, date). Relationships go from fact to dimension. Full guide with a worked example: [star-schema.md](star-schema.md).
- `fromColumn` is the many side (fact); `toColumn` is the one side (dimension).
- Both key columns need the same data type. Whole numbers are fastest.
- Keep filters flowing one way. Use `bothDirections` only when there's no other option.
- Relationships use one column only.
- For a second date, such as ship date, add a relationship with `isActive: false` and switch it on in a measure with `USERELATIONSHIP`, or [copy the date table](star-schema.md#two-dates-role-playing-tested).

## Columns

- Hide key columns, and numbers that a measure already totals.
- Set `summarizeBy: none` on years, IDs and codes so they aren't added up.
- Use `decimal` or `int64` rather than `double`, which can cause rounding errors.
- Split date and time into two columns if you need both. Remove columns you don't use.
- Each text must have one sort value. "Jan 2024" and "Jan 2025" can't both sort by month number 1. Sort year and month labels by a number such as 202401.
- Set `dataCategory` on places, web links and image links.

## Date table

**Not a normal year?** Financial years, years in weeks and holidays have [their own guide](calendars.md).

- One row per day, no gaps, covering every date in the data.
- Set `dataCategory: Time` on the table and `isKey` on the date column.
- Sort month names by month number with `sortByColumn`.
- Turn off automatic date tables. The example does it with `annotation __PBI_TimeIntelligenceEnabled = 0` in `model.tmdl`.

## Measures

- Write a measure for every number you show, and give each a `formatString`.
- Refer to columns as `'Table'[Column]` and to measures as `[Measure]`.
- Say in the `///` description what's in the number: the rule, the unit, and how it differs from a similar measure. People and Copilot both read it. Microsoft says Copilot uses only about the first 200 characters, so put the difference first.
- Use `DIVIDE(a, b)` rather than `a / b`, so dividing by zero gives a blank.
- Break long formulas into steps with `VAR`.
- In `CALCULATE`, filter columns, not whole tables.

| Need | DAX |
| --- | --- |
| Last year | `CALCULATE([Revenue], SAMEPERIODLASTYEAR('Calendar'[Date]))` |
| Year to date | `TOTALYTD([Revenue], 'Calendar'[Date])` |
| Last 12 months | `CALCULATE([Revenue], DATESINPERIOD('Calendar'[Date], MAX('Calendar'[Date]), -12, MONTH))` |
| Share of total | `DIVIDE([Revenue], CALCULATE([Revenue], REMOVEFILTERS('Product')))` |
| Rank | `RANKX(ALLSELECTED('Product'[Product]), [Revenue])` |
| Growth | `DIVIDE([Revenue] - [Revenue LY], [Revenue LY])` |

These were all run against the example, except that the rank test used `ALL` instead of `ALLSELECTED`. More patterns are in [dax/writing-dax.md](../dax/writing-dax.md), and every function is in [dax/](../dax/index.md).

| Format | `formatString` |
| --- | --- |
| Whole number | `#,##0` |
| Money | `$#,##0` |
| Percent | `0.0%` |
| Thousands | `#,##0,K` |
| Millions | `#,##0,,M` |

**Totals trap:** over two years, "last year" only covers the year that has one before it. In the example, the gauge compares $519K for both years with a target based on 2024 alone. Filter to one year when showing a target.

## Other objects

**Calculation group** (apply year to date, last year and so on to any measure):

```tmdl
table 'Time View'

	calculationGroup

		calculationItem Current = SELECTEDMEASURE()

		calculationItem YTD = CALCULATE(SELECTEDMEASURE(), DATESYTD('Calendar'[Date]))

	column 'Time View'
		dataType: string

	partition 'Time View' = calculationGroup
```

**Field parameter** (lets readers pick which field a chart shows):

```tmdl
table 'Show by'

	column 'Show by'
		dataType: string
		summarizeBy: none
		sourceColumn: [Value1]
		sortByColumn: 'Show by Order'

		relatedColumnDetails
			groupByColumn: 'Show by Fields'

	column 'Show by Fields'
		dataType: string
		isHidden
		summarizeBy: none
		sourceColumn: [Value2]
		sortByColumn: 'Show by Order'

		extendedProperty ParameterMetadata = {"version":3,"kind":2}

	column 'Show by Order'
		dataType: int64
		isHidden
		formatString: 0
		summarizeBy: sum
		sourceColumn: [Value3]

	partition 'Show by' = calculated
		mode: import
		source =
				{
					("Product", NAMEOF('Product'[Product]), 0),
					("Category", NAMEOF('Product'[Category]), 1)
				}
```

Without the `ParameterMetadata` line, Desktop treats it as an ordinary table.

Both were tested in Desktop. To use the field parameter in a chart, see [page-features.md](../report/page-features.md#field-picker).

## Sources

- [Microsoft's Power BI authoring guidance](https://github.com/microsoft/skills-for-fabric) (version 0.3.25, MIT licence)
- [Star schema](https://learn.microsoft.com/en-us/power-bi/guidance/star-schema)
- [DAX reference](https://learn.microsoft.com/en-us/dax/)
