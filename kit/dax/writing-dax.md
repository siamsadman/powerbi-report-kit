# Writing DAX

Every function is in [index.md](index.md). This page covers the rules around them. Examples use the tables in the [sample project](../example/Example.pbip).

## Names and text

- Column: `Sales[Amount]`. Measure: `[Revenue]`, with no table name.
- Put single quotes around a table name with spaces or special characters, or one that clashes with a DAX word: `'Sales Order'[Date]`. Quoting every table name is also fine.
- Names ignore upper and lower case.
- Text goes in double quotes. Write a quote inside text twice: `"He said ""yes"""`.
- A date: `DATE(2025, 12, 31)` or `dt"2025-12-31"`.
- Comments: `// one line` or `/* several lines */`.

## Operators

From first to last in calculation order:

| Operator | Meaning |
| --- | --- |
| `^` | Power |
| `-5` | Negative |
| `*` `/` | Multiply, divide |
| `+` `-` | Add, subtract |
| `&` | Join text |
| `=` `==` `<>` `<` `<=` `>` `>=` `IN` | Compare |
| `NOT` | Not |
| `&&` then `\|\|` | And, or |

**Blank trap:** `=` treats blank as equal to 0, `""` and false. Use `==` or `ISBLANK` when the difference matters.

## The two contexts

- **Filter context:** the filters on a number from slicers, rows, columns and so on. Measures work in this.
- **Row context:** the current row. It exists in calculated columns and inside functions ending in X (such as `SUMX`), `FILTER` and `ADDCOLUMNS`.
- A row doesn't filter anything by itself. Calling a measure, or using `CALCULATE`, turns the current row into a filter.

## Patterns that were run

These ran against the sample project on 2026-12-13.

**Compare with a total**

```dax
EVALUATE
SUMMARIZECOLUMNS(
    'Product'[Product],
    "Revenue", [Revenue],
    "Share", DIVIDE([Revenue], CALCULATE([Revenue], REMOVEFILTERS('Product')))
)
ORDER BY [Revenue] DESC
```

**Filter in CALCULATE.** Use a condition on a column, not `FILTER` on a whole table. `KEEPFILTERS` respects what the reader has already picked.

```dax
EVALUATE
{
    ( "Food", CALCULATE([Revenue], 'Product'[Category] = "Food") ),
    ( "Two products", CALCULATE([Revenue], KEEPFILTERS('Product'[Product] IN { "Tea", "Cake" })) )
}
```

**Running total, previous month and 3-month average**

```dax
EVALUATE
VAR _months =
    ADDCOLUMNS(VALUES('Calendar'[Month Start]), "@Revenue", [Revenue])
RETURN
    ADDCOLUMNS(
        _months,
        "Running total", SUMX(WINDOW(1, ABS, 0, REL, _months, ORDERBY('Calendar'[Month Start])), [@Revenue]),
        "Previous month", SUMX(OFFSET(-1, _months, ORDERBY('Calendar'[Month Start])), [@Revenue]),
        "3-month average", AVERAGEX(WINDOW(-2, REL, 0, REL, _months, ORDERBY('Calendar'[Month Start])), [@Revenue])
    )
ORDER BY 'Calendar'[Month Start]
```

**Time calculations.** They need a date table with no gaps.

```dax
EVALUATE
CALCULATETABLE(
    ROW(
        "Year to date", TOTALYTD([Revenue], 'Calendar'[Date]),
        "Last year", CALCULATE([Revenue], SAMEPERIODLASTYEAR('Calendar'[Date])),
        "Month before", CALCULATE([Revenue], DATEADD('Calendar'[Date], -1, MONTH)),
        "Last 12 months", CALCULATE([Revenue], DATESINPERIOD('Calendar'[Date], MAX('Calendar'[Date]), -12, MONTH))
    ),
    'Calendar'[Month Start] = DATE(2025, 6, 1)
)
```

**Rank and top few**

```dax
EVALUATE
TOPN(
    3,
    ADDCOLUMNS(
        VALUES('Product'[Product]),
        "Revenue", [Revenue],
        "Rank", RANKX(ALL('Product'[Product]), [Revenue], , DESC, DENSE)
    ),
    [Revenue], DESC
)
ORDER BY [Rank]
```

**Choose a result by range**

```dax
EVALUATE
ADDCOLUMNS(
    VALUES('Product'[Product]),
    "Band",
        VAR _m = [Profit Margin]
        RETURN SWITCH(TRUE(), _m >= 0.4, "High", _m >= 0.3, "Medium", "Low")
)
```

**Text built from the selection**

```dax
EVALUATE
{
    "Showing " & SELECTEDVALUE('Product'[Category], "all categories") & ": "
        & CONCATENATEX(VALUES('Product'[Product]), 'Product'[Product], ", ", 'Product'[Product], ASC)
        & ", " & FORMAT([Revenue], "$#,##0")
}
```

**Apply a list as a filter without a relationship**

```dax
EVALUATE
VAR _list = { "Tea", "Coffee" }
RETURN { CALCULATE([Revenue], TREATAS(_list, 'Product'[Product])) }
```

## Wrong numbers without an error

**Tested** on 2026-12-14 on the sample project.

| You write | What happens | Write this |
| --- | --- | --- |
| `1 - DIVIDE([Cost], [Revenue])` | Shows 100% where there is no revenue | `DIVIDE([Revenue] - [Cost], [Revenue])`, which stays blank |
| `REMOVEFILTERS('Calendar'[Month])` to get the whole year | Nothing changes: Month is sorted by Month Number, and that filter stays | Clear both: `REMOVEFILTERS('Calendar'[Month], 'Calendar'[Month Number])` |
| `IF(HASONEVALUE('Product'[Product]), …)` to hide a total | The total comes back when a slicer picks one product | `IF(ISINSCOPE('Product'[Product]), …)` in a table or matrix. In a card, where nothing is grouped, `HASONEVALUE` is right |
| `RANKX(VALUES('Product'[Product]), [Revenue])` | Every row ranks 1, because each row only sees itself | `RANKX(ALLSELECTED('Product'[Product]), [Revenue])` |
| `TOPN(2, …, [Revenue], DESC)` | Gives 3 rows when second place is shared, and in no fixed order | Add a tie-breaker: `TOPN(2, …, [Revenue], DESC, 'Product'[Product], ASC)`. Sort separately with `ORDER BY` |

From Microsoft's guidance, not tested here:

- **Two rows that are exactly the same:** calling a measure in a calculated column adds both up on each of them. Use the row's own column, `Sales[Amount]`.
- **`FORMAT` or a text label next to a number** in `SUMMARIZECOLUMNS` keeps rows that have no data, because the text isn't blank. Wrap it in `IGNORE`.
- **`TREATAS` ignores values that don't exist.** A typing mistake gives blank or too little, not an error. For months in two years, pass pairs: `TREATAS({ (2024, 12), (2025, 1) }, 'Calendar'[Year], 'Calendar'[Month Number])`.

## Queries

Run these in Desktop's DAX query view to test a measure without building a visual.

- A query needs `EVALUATE` and a table. Put a single value in braces: `EVALUATE { [Revenue] }`.
- Put `DEFINE` first to add measures or variables for that query only.
- Sort with `ORDER BY`. The model's "sort by column" setting isn't used in queries.

```dax
DEFINE
    MEASURE Sales[Average Price] = DIVIDE([Revenue], [Units Sold])
EVALUATE
    SUMMARIZECOLUMNS('Product'[Category], "Average price", [Average Price])
ORDER BY 'Product'[Category]
```

## Your own functions

Reusable DAX functions need compatibility level 1702 or higher, which the sample project has. In a project they're stored in `definition/functions.tmdl`.

```dax
DEFINE
    /// Adds tax to an amount
    FUNCTION AddTax = ( amount : NUMERIC, rate : NUMERIC = 0.1 ) => amount * ( 1 + rate )
EVALUATE
    { AddTax(100), AddTax(100, 0.2) }
```

In `functions.tmdl` the same function is `function AddTax = (amount : NUMERIC) => amount * 1.1`, with a `///` description above it. Names can use letters, digits, underscores and dots, but not spaces.

**A function that changes a filter needs a `MEASUREREF`.** With an ordinary value, the measure is worked out before the function starts, so the filter does nothing and there's no error (Tested: last year showed this year's 276,966 instead of 242,385).

```dax
DEFINE
    FUNCTION LastYear = ( metric : MEASUREREF ) =>
        CALCULATE ( metric, SAMEPERIODLASTYEAR ( 'Calendar'[Date] ) )
EVALUATE
    SUMMARIZECOLUMNS ( 'Calendar'[Year], "Last year", LastYear ( [Revenue] ) )
```

## Format codes for FORMAT

`FORMAT` gives text, so a chart can't plot it. To change only how a number looks, set the measure's `formatString` instead.

| Want | Code | Want | Code |
| --- | --- | --- | --- |
| 1,235 | `#,##0` | Day 5 / 05 | `d` / `dd` |
| 1,234.50 | `#,##0.00` | Thu / Thursday | `ddd` / `dddd` |
| 45.0% | `0.0%` | 6 / 06 | `m` / `mm` |
| Negatives in brackets | `#,##0;(#,##0)` | Jun / June | `mmm` / `mmmm` |
| Separate text for zero | `#,##0;-#,##0;"none"` | Quarter | `q` |
| Thousands | `#,##0,` | 25 / 2025 | `yy` / `yyyy` |
| Millions | `#,##0,,` | Hour, minute, second | `hh:nn:ss` |

Use `n` for minutes. `m` means month unless it comes straight after the hour. Built-in names also work, such as `"Currency"`, `"Percent"`, `"Short Date"` and `"Long Date"`.

## Data types

`INTEGER`, `DOUBLE`, `CURRENCY` (4 fixed decimals), `STRING`, `BOOLEAN` and `DATETIME`. Use these names in `CONVERT` and `DATATABLE`.

## Common mistakes

| Mistake | Do this |
| --- | --- |
| `FILTER(Sales, …)` as a CALCULATE filter | Filter the column: `Sales[Quantity] > 5` |
| `a / b` | `DIVIDE(a, b)` |
| Turning blanks into 0 | Leave them blank, or visuals show rows with no data |
| `VALUES` to read one selection | `SELECTEDVALUE` |
| `COUNT(Table[Column])` to count rows | `COUNTROWS(Table)` |
| `IFERROR` around everything | Prevent the error, for example with `DIVIDE` |
| Repeating a calculation | Store it with `VAR` |
| Shifting dates and picking the period in one `CALCULATE`: `CALCULATE([Revenue], SAMEPERIODLASTYEAR(…), Calendar[Month] = …)` gives blank | Pick the period outside: `CALCULATE(CALCULATE([Revenue], SAMEPERIODLASTYEAR(…)), …)`. In a report, slicers already do that |
| Expecting a `VAR` to change inside `CALCULATE` | It doesn't: a variable keeps the value it had where it was defined |

## Sources

[DAX syntax](https://learn.microsoft.com/en-us/dax/dax-syntax-reference) · [Operators](https://learn.microsoft.com/en-us/dax/dax-operator-reference) · [Queries](https://learn.microsoft.com/en-us/dax/dax-queries) · [FORMAT](https://learn.microsoft.com/en-us/dax/format-function-dax) · [User-defined functions](https://learn.microsoft.com/en-us/dax/best-practices/dax-user-defined-functions) · [Variables](https://learn.microsoft.com/en-us/dax/best-practices/dax-variables) · [Microsoft's Power BI authoring guidance](https://github.com/microsoft/skills-for-fabric), version 0.3.25
