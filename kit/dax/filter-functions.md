# DAX: filter functions

Where no limits are noted, a function works in calculated columns, calculated tables, measures and visual calculations. Each "Page" link opens the Microsoft page, with examples and full details.

### ALL

Returns a table or column with every filter ignored. Inside CALCULATE it removes filters.

```dax
ALL( [<table> | <column>[, <column>[, <column>[,…]]]] )
```

**Example:**

```dax
CALCULATE([Units Sold], ALL('Product'))
```

Result: `17568`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/all-function-dax)

### ALLCROSSFILTERED

Removes every filter reaching a table, including those coming from related tables. Only for use as a CALCULATE filter.

```dax
ALLCROSSFILTERED(<table>)
```

**Example:**

```dax
CALCULATE([Units Sold], 'Product'[Product] = "Tea", ALLCROSSFILTERED(Sales))
```

Result: `2932`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/allcrossfiltered-function-dax)

### ALLEXCEPT

Removes all filters from a table except those on the columns you list.

```dax
ALLEXCEPT(<table>,<column>[,<column>[,…]])
```

**Example:**

```dax
ADDCOLUMNS(VALUES('Product'[Product]), "Category units", CALCULATE([Units Sold], ALLEXCEPT('Product', 'Product'[Category])))
```

Returns a table, 6 rows: `Tea, 17568`; `Coffee, 17568`; `Juice, 17568`; `Bread, 17568`; `Cheese, 17568`; `Cake, 17568`.

- Doesn't work in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/allexcept-function-dax)

### ALLNOBLANKROW

Like ALL, but leaves out the blank row added for unmatched keys.

```dax
ALLNOBLANKROW( {<table> | <column>[, <column>[, <column>[,…]]]} )
```

**Example:**

```dax
COUNTROWS(ALLNOBLANKROW('Product'))
```

Result: `6`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/allnoblankrow-function-dax)

### ALLSELECTED

Ignores filters from the visual's own rows and columns but keeps slicers and outside filters. Good for share of the visible total.

```dax
ALLSELECTED([<tableName> | <columnName>[, <columnName>[, <columnName>[,…]]]] )
```

**Example:**

```dax
CALCULATE([Units Sold], ALLSELECTED('Product'))
```

Result: `17568`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/allselected-function-dax)

### CALCULATE

Works out an expression after changing the filters. The most important DAX function.

```dax
CALCULATE(<expression>[, <filter1> [, <filter2> [, …]]])
```

**Example:**

```dax
CALCULATE([Revenue], 'Product'[Category] = "Food")
```

Result: `330852.75`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/calculate-function-dax)

### CALCULATETABLE

Same as CALCULATE, but returns a table.

```dax
CALCULATETABLE(<expression>[, <filter1> [, <filter2> [, …]]])
```

**Example:**

```dax
CALCULATETABLE(VALUES('Product'[Product]), 'Product'[Category] = "Food")
```

Returns a table, 3 rows: `Bread`; `Cheese`; `Cake`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/calculatetable-function-dax)

### EARLIER

Reads a column from an outer row loop. A variable (VAR) is usually clearer.

```dax
EARLIER(<column>, <number>)
```

**Example:**

```dax
SELECTCOLUMNS('Product', "Product", 'Product'[Product], "Keys up to this one", COUNTROWS(FILTER('Product', 'Product'[Product Key] <= EARLIER('Product'[Product Key]))))
```

Returns a table, 6 rows: `Tea, 1`; `Coffee, 2`; `Juice, 3`; `Bread, 4`; `Cheese, 5`; `Cake, 6`.

- Doesn't work in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/earlier-function-dax)

### EARLIEST

Reads a column from the outermost row loop. A variable is usually clearer.

```dax
EARLIEST(<column>)
```

**Example:**

```dax
SELECTCOLUMNS('Product', "Product", 'Product'[Product], "Keys up to this one", COUNTROWS(FILTER('Product', 'Product'[Product Key] <= EARLIEST('Product'[Product Key]))))
```

Returns a table, 6 rows: `Tea, 1`; `Coffee, 2`; `Juice, 3`; `Bread, 4`; `Cheese, 5`; `Cake, 6`.

- Doesn't work in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/earliest-function-dax)

### FILTER

Returns only the rows of a table that meet a condition.

```dax
FILTER(<table>,<filter>)
```

**Example:**

```dax
FILTER(VALUES('Product'[Product]), [Revenue] > 100000)
```

Returns a table, 2 rows: `Cheese`; `Cake`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/filter-function-dax)

### FIRSTNONBLANK

First value in a column where the expression isn't blank.

```dax
FIRSTNONBLANK(<column>,<expression>)
```

**Example:**

```dax
FIRSTNONBLANK('Calendar'[Date], [Revenue])
```

Result: `2024-01-01`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/firstnonblank-function-dax)

### FIRSTNONBLANKVALUE

The expression's first non-blank result, going through a column in order.

```dax
FIRSTNONBLANKVALUE(<column>, <expression>)
```

**Example:**

```dax
FIRSTNONBLANKVALUE('Calendar'[Date], [Units Sold])
```

Result: `26`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/firstnonblankvalue-function-dax)

### INDEX

Returns the row at a fixed position, such as first or last, in a sorted group.

```dax
INDEX(<position>[, <relation> or <axis>][, <orderBy>][, <blanks>][, <partitionBy>][, <matchBy>][, <reset>] )
```

**Example:**

```dax
INDEX(1, ALL('Product'[Product]), ORDERBY([Revenue], DESC))
```

Result: `Cake`.

- **Options:** `position`: 1 = first row, -1 = last row.
- [Page](https://learn.microsoft.com/en-us/dax/index-function-dax)

### KEEPFILTERS

Makes a CALCULATE filter add to existing filters rather than replace them.

```dax
KEEPFILTERS(<expression>)
```

**Example:**

```dax
CALCULATE([Units Sold], 'Product'[Category] = "Food", KEEPFILTERS('Product'[Product] = "Cake"))
```

Result: `2938`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/keepfilters-function-dax)

### LASTNONBLANK

Last value in a column where the expression isn't blank.

```dax
LASTNONBLANK(<column>,<expression>)
```

**Example:**

```dax
LASTNONBLANK('Calendar'[Date], [Revenue])
```

Result: `2025-12-31`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/lastnonblank-function-dax)

### LASTNONBLANKVALUE

The expression's last non-blank result, going through a column in order. Good for stock balances.

```dax
LASTNONBLANKVALUE(<column>, <expression>)
```

**Example:**

```dax
LASTNONBLANKVALUE('Calendar'[Date], [Units Sold])
```

Result: `22`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/lastnonblankvalue-function-dax)

### LOOKUP

Reads a value from another cell of the visual by naming its position.

```dax
LOOKUP(<expression>, <colref>, <expression>[, <colref>, <expression>]...[, <AssociatedColumnsBehavior>])
```

**Example:**

```dax
LOOKUP([Revenue], [Year], 2025, [Category], "Food")
```

Result: `2024: 176507.75`; `2024 Drinks: 176507.75`; `2024 Food: 176507.75`; `2025: 176507.75`; `2025 Drinks: 176507.75`; `2025 Food: 176507.75`; `Total: 176507.75`.

- Only works in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/lookup-function-dax)

### LOOKUPVALUE

Finds a value in a table by matching one or more columns. Use RELATED if a relationship exists.

```dax
LOOKUPVALUE (
    <result_columnName>,
    <search_columnName>,
    <search_value>
    [, <search2_columnName>, <search2_value>]…
    [, <alternateResult>]
)
```

**Example:**

```dax
LOOKUPVALUE('Product'[Category], 'Product'[Product], "Tea")
```

Result: `Drinks`.

- **Options:** Gives blank if nothing matches, and an error if several different values match, unless you set `alternateResult`.
- Doesn't work in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/lookupvalue-function-dax)

### LOOKUPWITHTOTALS

Like LOOKUP, but axes you don't name are read at their total.

```dax
LOOKUPWITHTOTALS(<expression>, <colref>, <expression>[, <colref>, <expression>]...)
```

**Example:**

```dax
LOOKUPWITHTOTALS([Revenue], [Year], 2025)
```

Result: `2024: 276966`; `2024 Drinks: 276966`; `2024 Food: 276966`; `2025: 276966`; `2025 Drinks: 276966`; `2025 Food: 276966`; `Total: 276966`.

- Only works in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/lookupwithtotals-function-dax)

### MATCHBY

Inside window functions, says which columns identify the current row.

```dax
MATCHBY ( [<matchBy_columnName>[, matchBy_columnName [, …]]] )
```

**Example:**

```dax
SELECTCOLUMNS(FILTER('Product', 'Product'[Product Key] < 3), "Product", 'Product'[Product], "Next", SELECTCOLUMNS(OFFSET(1, ALL('Product'), ORDERBY('Product'[Product Key]), MATCHBY('Product'[Product Key])), "n", 'Product'[Product]))
```

Returns a table, 2 rows: `Tea, Coffee`; `Coffee, Juice`.

- [Page](https://learn.microsoft.com/en-us/dax/matchby-function-dax)

### MOVINGAVERAGE

Average over the last few points along an axis of the visual.

```dax
MOVINGAVERAGE ( <column>, <windowSize>[, <includeCurrent>][, <axis>][, <orderBy>][, <blanks>][, <reset>] )
```

**Example:**

```dax
MOVINGAVERAGE([Revenue], 2)
```

Result: `2024: 242385`; `2024 Drinks: 88040`; `2024 Food: 121192.5`; `2025: 259675.5`; `2025 Drinks: 127401.625`; `2025 Food: 138483`; `Total: 519351`.

- Only works in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/movingaverage-function-dax)

### OFFSET

Returns the row a set number of places before or after the current one, such as the previous month.

```dax
OFFSET ( <delta>[, <relation> or <axis>][, <orderBy>][, <blanks>][, <partitionBy>][, <matchBy>][, <reset>] )
```

**Example:**

```dax
ADDCOLUMNS(VALUES('Calendar'[Year]), "Year before", CALCULATE([Revenue], OFFSET(-1, ALL('Calendar'[Year]), ORDERBY('Calendar'[Year]))))
```

Returns a table, 2 rows: `2024, blank`; `2025, 242385`.

- **Options:** `delta`: negative = earlier rows, positive = later rows.
- [Page](https://learn.microsoft.com/en-us/dax/offset-function-dax)

### ORDERBY

Sets the sort order inside window functions.

```dax
ORDERBY ( [<orderBy_expression>[, <order>[, <orderBy_expression>[, <order>]] …]] )
```

**Example:**

```dax
INDEX(-1, ALL('Product'[Product]), ORDERBY('Product'[Product], ASC))
```

Result: `Tea`.

- **Options:** `order`: ASC (default) or DESC. Add BLANKS FIRST or BLANKS LAST to place blanks.
- [Page](https://learn.microsoft.com/en-us/dax/orderby-function-dax)

### PARTITIONBY

Splits rows into separate groups inside window functions.

```dax
PARTITIONBY ( [<partitionBy_columnName>[, partitionBy_columnName [, …]]] )
```

**Example:**

```dax
INDEX(1, ALL('Product'[Category], 'Product'[Product]), ORDERBY([Revenue], DESC), PARTITIONBY('Product'[Category]))
```

Returns a table, 2 rows: `Drinks, Juice`; `Food, Cake`.

- [Page](https://learn.microsoft.com/en-us/dax/partitionby-function-dax)

### RANGE

Returns a run of rows before or after the current one along an axis of the visual.

```dax
RANGE ( <step>[, <includeCurrent>][, <axis>][, <orderBy>][, <blanks>][, <reset>] )
```

**Example:**

```dax
SUMX(RANGE(2), [Revenue])
```

Result: `2024: 519351`; `2024 Drinks: 342843.25`; `2024 Food: 431311`; `2025: 276966`; `2025 Drinks: 276966`; `2025 Food: 176507.75`; `Total: 519351`.

- Only works in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/range-function-dax)

### RANK

Rank of the current row within a sorted group. Ties can share a rank.

```dax
RANK ( [<ties>][, <relation> or <axis>][, <orderBy>][, <blanks>][, <partitionBy>][, <matchBy>][, <reset>] )
```

**Example:**

```dax
ADDCOLUMNS(VALUES('Product'[Product]), "Rank", RANK(DENSE, ALL('Product'[Product]), ORDERBY([Revenue], DESC)))
```

Returns a table, 6 rows: `Tea, 6`; `Coffee, 5`; `Juice, 4`; `Bread, 3`; `Cheese, 2`; `Cake, 1`.

- **Options:** `ties`: SKIP (default) or DENSE, which leaves no gaps.
- [Page](https://learn.microsoft.com/en-us/dax/rank-function-dax)

### REMOVEFILTERS

Clears filters from tables or columns. Only works as a CALCULATE filter.

```dax
REMOVEFILTERS([<table> | <column>[, <column>[, <column>[,…]]]])
```

**Example:**

```dax
CALCULATE([Units Sold], 'Product'[Product] = "Tea", REMOVEFILTERS('Product'[Product]))
```

Result: `2932`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/removefilters-function-dax)

### ROWNUMBER

Unique position of the current row within a sorted group. Gives an error if rows can't be told apart.

```dax
ROWNUMBER ( [<relation> or <axis>][, <orderBy>][, <blanks>][, <partitionBy>][, <matchBy>][, <reset>] )
```

**Example:**

```dax
ADDCOLUMNS(VALUES('Product'[Product]), "Row", ROWNUMBER(ALL('Product'[Product]), ORDERBY('Product'[Product])))
```

Returns a table, 6 rows: `Tea, 6`; `Coffee, 4`; `Juice, 5`; `Bread, 1`; `Cheese, 3`; `Cake, 2`.

- [Page](https://learn.microsoft.com/en-us/dax/rownumber-function-dax)

### RUNNINGSUM

Running total along an axis of the visual.

```dax
RUNNINGSUM ( <column>[, <axis>][, <orderBy>][, <blanks>][, <reset>] )
```

**Example:**

```dax
RUNNINGSUM([Revenue])
```

Result: `2024: 242385`; `2024 Drinks: 88040`; `2024 Food: 242385`; `2025: 519351`; `2025 Drinks: 342843.25`; `2025 Food: 519351`; `Total: 519351`.

- Only works in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/runningsum-function-dax)

### SELECTEDVALUE

The single value currently selected in a column, or a fallback if there isn't exactly one.

```dax
SELECTEDVALUE(<columnName>[, <alternateResult>])
```

**Example:**

```dax
CALCULATE(SELECTEDVALUE('Product'[Product], "Several"), 'Product'[Category] = "Food")
```

Result: `Several`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/selectedvalue-function-dax)

### WINDOW

Returns a range of rows around the current one or between fixed positions. Good for running totals and moving averages.

```dax
WINDOW ( from[, from_type], to[, to_type][, <relation> or <axis>][, <orderBy>][, <blanks>][, <partitionBy>][, <matchBy>][, <reset>] )
```

**Example:**

```dax
ADDCOLUMNS(VALUES('Calendar'[Year]), "Running", CALCULATE([Revenue], WINDOW(1, ABS, 0, REL, ALL('Calendar'[Year]), ORDERBY('Calendar'[Year]))))
```

Returns a table, 2 rows: `2024, 242385`; `2025, 519351`.

- **Options:** `from_type`, `to_type`: REL = counted from the current row (default); ABS = counted from the start, or from the end if negative.
- [Page](https://learn.microsoft.com/en-us/dax/window-function-dax)
