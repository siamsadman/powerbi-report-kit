# DAX: table manipulation functions

Where no limits are noted, a function works in calculated columns, calculated tables, measures and visual calculations. Each "Page" link opens the Microsoft page, with examples and full details.

### ADDCOLUMNS

Adds calculated columns to a table.

```dax
ADDCOLUMNS(<table>, <name>, <expression>[, <name>, <expression>]…)
```

**Example:**

```dax
ADDCOLUMNS(VALUES('Product'[Category]), "Revenue", [Revenue])
```

Returns a table, 2 rows: `Drinks, 188498.25`; `Food, 330852.75`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/addcolumns-function-dax)

### ADDMISSINGITEMS

Puts back rows that SUMMARIZECOLUMNS dropped for being blank. Mostly written by Power BI.

```dax
ADDMISSINGITEMS ( [<showAll_columnName> [, <showAll_columnName> [, … ] ] ], <table> [, <groupBy_columnName> [, [<filterTable>] [, <groupBy_columnName> [, [<filterTable>] [, … ] ] ] ] ] ] )
```

**Example:**

```dax
ADDMISSINGITEMS('Product'[Product], SUMMARIZECOLUMNS('Product'[Product], "Big", IF([Revenue] > 100000, [Revenue])), 'Product'[Product])
```

Returns a table, 6 rows: `Cheese, 109849.25`; `Cake, 126310`; `Tea, blank`; `Coffee, blank`; `Juice, blank`; `Bread, blank`.

- Doesn't work in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/addmissingitems-function-dax)

### CROSSJOIN

Every combination of rows from two or more tables.

```dax
CROSSJOIN(<table>, <table>[, <table>]…)
```

**Example:**

```dax
CROSSJOIN(VALUES('Product'[Category]), VALUES('Calendar'[Year]))
```

Returns a table, 4 rows: `Drinks, 2024`; `Food, 2024`; `Drinks, 2025`; `Food, 2025`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/crossjoin-function-dax)

### CURRENTGROUP

Inside GROUPBY, the rows of the current group.

```dax
CURRENTGROUP ( )
```

**Example:**

```dax
GROUPBY(Sales, 'Product'[Category], "Units", SUMX(CURRENTGROUP(), Sales[Quantity]))
```

Returns a table, 2 rows: `Drinks, 8773`; `Food, 8795`.

- Not recommended in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/currentgroup-function-dax)

### DATATABLE

Types a small table directly into DAX, with data types.

```dax
DATATABLE (ColumnName1, DataType1, ColumnName2, DataType2..., {{Value1, Value2...}, {ValueN, ValueN+1...}...})
```

**Example:**

```dax
DATATABLE("Size", STRING, "Order", INTEGER, {{"Small", 1}, {"Large", 2}})
```

Returns a table, 2 rows: `Small, 1`; `Large, 2`.

- **Options:** Data types: BOOLEAN, CURRENCY, DATETIME, DOUBLE, INTEGER, STRING.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/datatable-function-dax)

### DETAILROWS

Returns the rows set as a measure's detail rows.

```dax
DETAILROWS([Measure])
```

**Example:**

```dax
DETAILROWS([Revenue])
```

Returns a table, 4386 rows: the date and amount of each sale. The measure had `detailRowsDefinition = SELECTCOLUMNS(Sales, "Date", Sales[Date], "Amount", Sales[Amount])`, written **after** its `formatString`.

- Doesn't work in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/detailrows-function-dax)

### DISTINCT (column)

Different values in a column, without the blank row added for unmatched keys.

```dax
DISTINCT(<column>)
```

**Example:**

```dax
DISTINCT('Product'[Category])
```

Returns a table, 2 rows: `Drinks`; `Food`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/distinct-function-dax)

### DISTINCT (table)

Table with duplicate rows removed.

```dax
DISTINCT(<table>)
```

**Example:**

```dax
DISTINCT({1, 1, 2})
```

Returns a table, 2 rows: `1`; `2`.

- [Page](https://learn.microsoft.com/en-us/dax/distinct-table-function-dax)

### EXCEPT

Rows in the first table that aren't in the second.

```dax
EXCEPT(<tableExpression1>, <tableExpression2>)
```

**Example:**

```dax
EXCEPT({1, 2, 3}, {2})
```

Returns a table, 2 rows: `1`; `3`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/except-function-dax)

### FILTERS

Values directly filtered on a column.

```dax
FILTERS(<columnName>)
```

**Example:**

```dax
CALCULATETABLE(FILTERS('Product'[Category]), 'Product'[Category] = "Food")
```

Result: `Food`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/filters-function-dax)

### GENERATE

For each row of one table, joins the rows of a second table expression. Drops rows with no match.

```dax
GENERATE(<table1>, <table2>)
```

**Example:**

```dax
GENERATE(VALUES('Product'[Category]), CALCULATETABLE(TOPN(1, VALUES('Product'[Product]), [Revenue])))
```

Returns a table, 2 rows: `Drinks, Juice`; `Food, Cake`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/generate-function-dax)

### GENERATEALL

Like GENERATE, but keeps rows with no match.

```dax
GENERATEALL(<table1>, <table2>)
```

**Example:**

```dax
GENERATEALL(VALUES('Product'[Category]), CALCULATETABLE(FILTER(VALUES('Product'[Product]), [Revenue] > 120000)))
```

Returns a table, 2 rows: `Drinks, blank`; `Food, Cake`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/generateall-function-dax)

### GENERATESERIES

One-column table of numbers from start to end. Used for what-if parameters.

```dax
GENERATESERIES(<startValue>, <endValue>[, <incrementValue>])
```

**Example:**

```dax
GENERATESERIES(0, 10, 5)
```

Returns a table, 3 rows: `0`; `5`; `10`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/generateseries-function-dax)

### GROUPBY

Groups rows and totals with CURRENTGROUP. Useful for grouping a table built in the same formula.

```dax
GROUPBY (<table> [, <groupBy_columnName> [, <groupBy_columnName> [, …]]] [, <name>, <expression> [, <name>, <expression> [, …]]])
```

**Example:**

```dax
GROUPBY(Sales, 'Product'[Category], "Largest sale", MAXX(CURRENTGROUP(), Sales[Quantity]))
```

Returns a table, 2 rows: `Drinks, 7`; `Food, 7`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/groupby-function-dax)

### IGNORE

Inside SUMMARIZECOLUMNS, stops an expression from keeping a row just because it isn't blank.

```dax
IGNORE(<expression>)

SUMMARIZECOLUMNS(<groupBy_columnName>[, < groupBy_columnName >]…, [<filterTable>]…[, <name>, IGNORE(…)]…)
```

**Example:**

```dax
SUMMARIZECOLUMNS('Product'[Product], "Units", CALCULATE([Units Sold], KEEPFILTERS('Product'[Product] = "Tea")), "Always 1", IGNORE(1 + 0))
```

Returns a table, 1 row: `Tea, 2932, 1`.

- Doesn't work in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/ignore-function-dax)

### INTERSECT

Rows that appear in both tables. Keeps duplicates.

```dax
INTERSECT(<tableExpression1>, <tableExpression2>)
```

**Example:**

```dax
INTERSECT({1, 2, 3}, {2, 3, 4})
```

Returns a table, 2 rows: `2`; `3`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/intersect-function-dax)

### NATURALINNERJOIN

Joins two tables on shared columns, keeping matches only.

```dax
NATURALINNERJOIN(<LeftTable>, <RightTable>)
```

**Example:**

```dax
NATURALINNERJOIN(SELECTCOLUMNS({("Tea", 1), ("Cake", 2)}, "Item", [Value1], "Qty", [Value2]), SELECTCOLUMNS({("Tea", 5)}, "Item", [Value1], "Price", [Value2]))
```

Returns a table, 1 row: `Tea, 1, 5`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/naturalinnerjoin-function-dax)

### NATURALLEFTOUTERJOIN

Joins two tables on shared columns, keeping every row from the left.

```dax
NATURALLEFTOUTERJOIN(<LeftTable>, <RightTable>)
```

**Example:**

```dax
NATURALLEFTOUTERJOIN(SELECTCOLUMNS({("Tea", 1), ("Cake", 2)}, "Item", [Value1], "Qty", [Value2]), SELECTCOLUMNS({("Tea", 5)}, "Item", [Value1], "Price", [Value2]))
```

Returns a table, 2 rows: `Tea, 1, 5`; `Cake, 2, blank`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/naturalleftouterjoin-function-dax)

### ROLLUP

Inside SUMMARIZE, adds subtotal rows.

```dax
ROLLUP ( <groupBy_columnName> [, <groupBy_columnName> [, … ] ] )

SUMMARIZE(<table>, <groupBy_columnName>[, <groupBy_columnName>]…[, ROLLUP(<groupBy_columnName>[,< groupBy_columnName>…])][, <name>, <expression>]…)
```

**Example:**

```dax
SUMMARIZE('Product', ROLLUP('Product'[Category]), "Products", COUNTROWS('Product'))
```

Returns a table, 3 rows: `Drinks, 3`; `Food, 3`; `blank, 6`.

- Doesn't work in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/rollup-function-dax)

### ROLLUPADDISSUBTOTAL

Inside SUMMARIZECOLUMNS, adds subtotal rows and a column marking them.

```dax
ROLLUPADDISSUBTOTAL ( [<grandtotalFilter>], <groupBy_columnName>, <name> [, [<groupLevelFilter>] [, <groupBy_columnName>, <name> [, [<groupLevelFilter>] [, … ] ] ] ] )
```

**Example:**

```dax
SUMMARIZECOLUMNS(ROLLUPADDISSUBTOTAL('Product'[Category], "Is total"), "Units", [Units Sold])
```

Returns a table, 3 rows: `Drinks, FALSE, 8773`; `Food, FALSE, 8795`; `blank, TRUE, 17568`.

- Doesn't work in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/rollupaddissubtotal-function-dax)

### ROLLUPGROUP

Groups columns so they share one subtotal.

```dax
ROLLUPGROUP ( <groupBy_columnName> [, <groupBy_columnName> [, … ] ] )
```

**Example:**

```dax
SUMMARIZECOLUMNS(ROLLUPADDISSUBTOTAL(ROLLUPGROUP('Product'[Category], 'Calendar'[Year]), "Is total"), "Units", [Units Sold])
```

Returns a table, 5 rows: `Drinks, 2024, FALSE, 4404`; `Food, 2024, FALSE, 4410`; `Drinks, 2025, FALSE, 4369`; `Food, 2025, FALSE, 4385`; `blank, blank, TRUE, 17568`.

- Doesn't work in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/rollupgroup-function-dax)

### ROLLUPISSUBTOTAL

Inside ADDMISSINGITEMS, links groups to their subtotal marker.

```dax
ROLLUPISSUBTOTAL ( [<grandTotalFilter>], <groupBy_columnName>, <isSubtotal_columnName> [, [<groupLevelFilter>] [, <groupBy_columnName>, <isSubtotal_columnName> [, [<groupLevelFilter>] [, … ] ] ] ] )
```

**Example:**

```dax
ADDMISSINGITEMS('Product'[Category], SUMMARIZECOLUMNS(ROLLUPADDISSUBTOTAL('Product'[Category], "Is total"), "Units", [Units Sold]), ROLLUPISSUBTOTAL('Product'[Category], [Is total]))
```

Returns a table, 3 rows: `Drinks, FALSE, 8773`; `Food, FALSE, 8795`; `blank, TRUE, 17568`.

- Doesn't work in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/rollupissubtotal-function-dax)

### ROW

Table with a single row.

```dax
ROW(<name>, <expression>[[,<name>, <expression>]…])
```

**Example:**

```dax
ROW("Units", [Units Sold], "Revenue", [Revenue])
```

Returns a table, 1 row: `17568, 519351`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/row-function-dax)

### SELECTCOLUMNS

Table with only the columns you name or calculate.

```dax
SELECTCOLUMNS(<Table>, [<Name>], <Expression>, [<Name>], …)
```

**Example:**

```dax
SELECTCOLUMNS('Product', "Name", UPPER('Product'[Product]))
```

Returns a table, 6 rows: `TEA`; `COFFEE`; `JUICE`; `BREAD`; `CHEESE`; `CAKE`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/selectcolumns-function-dax)

### SUBSTITUTEWITHINDEX

Swaps shared columns for an index number. Mostly written by Power BI.

```dax
SUBSTITUTEWITHINDEX(<table>, <indexColumnName>, <indexColumnsTable>, [<orderBy_expression>, [<order>][, <orderBy_expression>, [<order>]]…])
```

**Example:**

```dax
SUBSTITUTEWITHINDEX(ADDCOLUMNS(VALUES('Product'[Category]), "Units", [Units Sold]), "Row", VALUES('Product'[Category]), 'Product'[Category], ASC)
```

Returns a table, 2 rows: `8773, 0`; `8795, 1`.

- Doesn't work in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/substitutewithindex-function-dax)

### SUMMARIZE

Groups a table by columns. Use it for grouping only; add totals with ADDCOLUMNS.

```dax
SUMMARIZE (<table>, <groupBy_columnName>[, <groupBy_columnName>]…[, <name>, <expression>]…)
```

**Example:**

```dax
SUMMARIZE(Sales, 'Product'[Category], 'Calendar'[Year])
```

Returns a table, 4 rows: `Drinks, 2024`; `Food, 2024`; `Drinks, 2025`; `Food, 2025`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/summarize-function-dax)

### SUMMARIZECOLUMNS

Groups and totals in one step. The main function in queries Power BI writes.

```dax
SUMMARIZECOLUMNS( <groupBy_columnName> [, < groupBy_columnName >]…, [<filterTable>]…[, <name>, <expression>]…)
```

**Example:**

```dax
SUMMARIZECOLUMNS('Calendar'[Year], TREATAS({"Food"}, 'Product'[Category]), "Revenue", [Revenue])
```

Returns a table, 2 rows: `2024, 154345`; `2025, 176507.75`.

- Doesn't work in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/summarizecolumns-function-dax)

### Table constructor

Types a small table directly, using { }.

```dax
{ <scalarExpr1>, <scalarExpr2>, … } 
{ ( <scalarExpr1>, <scalarExpr2>, … ), ( <scalarExpr1>, <scalarExpr2>, … ), … }
```

**Example:**

```dax
{("Small", 1), ("Large", 2)}
```

Returns a table, 2 rows: `Small, 1`; `Large, 2`.

- [Page](https://learn.microsoft.com/en-us/dax/table-constructor)

### TOPN

Top rows by an expression. Can return more than asked for if there are ties.

```dax
TOPN(<N_Value>, <Table>, <OrderBy_Expression>, [<Order>[, <OrderBy_Expression>, [<Order>]]…])
```

**Example:**

```dax
TOPN(2, VALUES('Product'[Product]), [Revenue], DESC)
```

Returns a table, 2 rows: `Cheese`; `Cake`.

- **Options:** `order`: 0 or DESC = largest first (default); 1 or ASC = smallest first.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/topn-function-dax)

### TREATAS

Applies a list of values as a filter on columns with no relationship.

```dax
TREATAS(tableExpression, <column>[, <column>[, <column>[,…]]])
```

**Example:**

```dax
CALCULATE([Units Sold], TREATAS({"Tea", "Juice"}, 'Product'[Product]))
```

Result: `5851`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/treatas-function-dax)

### UNION

Stacks tables on top of each other. Keeps duplicates and matches columns by position.

```dax
UNION(<tableExpression1>, <tableExpression2> [,<tableExpression>]…)
```

**Example:**

```dax
UNION({1, 2}, {2, 3})
```

Returns a table, 4 rows: `1`; `2`; `2`; `3`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/union-function-dax)

### VALUES

Different values in a column, or a table's rows. Includes the blank row added for unmatched keys.

```dax
VALUES(<TableNameOrColumnName>)
```

**Example:**

```dax
VALUES('Product'[Category])
```

Returns a table, 2 rows: `Drinks`; `Food`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/values-function-dax)

### TOPNSKIP

Like TOPN, but skips a number of rows first. Mostly used for paging.

```dax
TOPNSKIP(<N_Value>, <Skip_Rows_Value>, <Table>, <OrderBy_Expression>, [<Order>[, <OrderBy_Expression>, [<Order>]]…])
```

**Example:**

```dax
TOPNSKIP(2, 1, 'Product', 'Product'[Product Key], ASC)
```

Returns a table, 2 rows: `2, Coffee, Drinks`; `3, Juice, Drinks`.

- [Page](https://learn.microsoft.com/en-us/dax/topnskip-function-dax)

### SAMPLEAXISWITHLOCALMINMAX

Thins out points on a line chart while keeping the highs and lows. Mostly written by Power BI.

```dax
SAMPLEAXISWITHLOCALMINMAX(<Size>, <Table>, <Axis>, <Measure>, [<Measure> [, ...] ], <MinResolution> [, <DynamicSeries> [, <DynamicSeries [, ...] ] ] [, <DynamicSeriesSelectionCriteria] [, <DynamicSeriesSelectionOrder] [, <Max Resolution>] [, <MaxDynamicSeries>] [, <MaxIterations>])
```

**Example:**

```dax
COUNTROWS(SAMPLEAXISWITHLOCALMINMAX(50, SUMMARIZECOLUMNS('Calendar'[Date], "Units", [Units Sold]), 'Calendar'[Date], [Units], 10))
```

Result: `50`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/sampleaxiswithlocalminmax-function-dax)
