# DAX: information functions

Where no limits are noted, a function works in calculated columns, calculated tables, measures and visual calculations. Each "Page" link opens the Microsoft page, with examples and full details.

### COLUMNSTATISTICS

Table of basic statistics for every column in the model.

```dax
COLUMNSTATISTICS ()
```

**Example:**

```dax
SELECTCOLUMNS(FILTER(COLUMNSTATISTICS(), [Table Name] = "Product" && LEFT([Column Name], 3) <> "Row"), "Column", [Column Name], "Min", [Min], "Max", [Max], "Different values", [Cardinality])
```

Returns a table, 3 rows: `Product Key, 1, 6, 6`; `Product, Bread, Tea, 6`; `Category, Drinks, Food, 2`.

- Not recommended in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/columnstatistics-function-dax)

### CONTAINS

True if a table has a row matching the column values you give.

```dax
CONTAINS(<table>, <columnName>, <value>[, <columnName>, <value>]…)
```

**Example:**

```dax
CONTAINS('Product', 'Product'[Product], "Tea")
```

Result: `TRUE`.

- Doesn't work in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/contains-function-dax)

### CONTAINSROW

True if a table has a row with these values. Same as the IN operator.

```dax
CONTAINSROW(<Table>, <Value> [, <Value> [, …] ] )
```

**Example:**

```dax
CONTAINSROW({"Tea", "Cake"}, "Tea")
```

Result: `TRUE`.

- [Page](https://learn.microsoft.com/en-us/dax/containsrow-function-dax)

### CONTAINSSTRING

True if text contains other text. Ignores case; allows ? and * wildcards.

```dax
CONTAINSSTRING(<within_text>, <find_text>)
```

**Example:**

```dax
CONTAINSSTRING("Green tea", "TEA")
```

Result: `TRUE`.

- [Page](https://learn.microsoft.com/en-us/dax/containsstring-function-dax)

### CONTAINSSTRINGEXACT

True if text contains other text, matching case.

```dax
CONTAINSSTRINGEXACT(<within_text>, <find_text>)
```

**Example:**

```dax
CONTAINSSTRINGEXACT("Green tea", "TEA")
```

Result: `FALSE`.

- [Page](https://learn.microsoft.com/en-us/dax/containsstringexact-function-dax)

### CUSTOMDATA

Reads the CustomData value from the connection string. Used in security rules for embedded reports.

```dax
CUSTOMDATA()
```

**Example:**

```dax
CUSTOMDATA()
```

Result: `blank`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/customdata-function-dax)

### HASONEFILTER

True if exactly one value is directly filtered on a column.

```dax
HASONEFILTER(<columnName>)
```

**Example:**

```dax
CALCULATE(HASONEFILTER('Product'[Product]), 'Product'[Product] = "Tea")
```

Result: `TRUE`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/hasonefilter-function-dax)

### HASONEVALUE

True if only one value is left in a column after filtering.

```dax
HASONEVALUE(<columnName>)
```

**Example:**

```dax
HASONEVALUE('Product'[Category])
```

Result: `FALSE`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/hasonevalue-function-dax)

### ISAFTER

True for rows that come after given values in a sort order. Mostly written by Power BI for paging.

```dax
ISAFTER(<scalar_expression>, <scalar_expression>[, sort_order [, <scalar_expression>, <scalar_expression>[, sort_order]]…)
```

**Example:**

```dax
FILTER(ALL('Product'[Product]), ISAFTER('Product'[Product], "Coffee", ASC))
```

Returns a table, 2 rows: `Tea`; `Juice`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/isafter-function-dax)

### ISBLANK

True if a value is blank.

```dax
ISBLANK(<value>)
```

**Example:**

```dax
ISBLANK(BLANK())
```

Result: `TRUE`.

- [Page](https://learn.microsoft.com/en-us/dax/isblank-function-dax)

### ISBOOLEAN

True if a value is true/false. Same as ISLOGICAL.

```dax
ISBOOLEAN(<value>)
```

**Example:**

```dax
ISBOOLEAN(TRUE())
```

Result: `TRUE`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/isboolean-function-dax)

### ISCROSSFILTERED

True if a column or table is filtered directly or through a related one.

```dax
ISCROSSFILTERED(<TableNameOrColumnName>)
```

**Example:**

```dax
CALCULATE(ISCROSSFILTERED('Product'[Product]), 'Product'[Category] = "Food")
```

Result: `TRUE`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/iscrossfiltered-function-dax)

### ISCURRENCY

True if a value is a fixed decimal number. Same as ISDECIMAL.

```dax
ISCURRENCY(<value>)
```

**Example:**

```dax
ISCURRENCY(CURRENCY(5))
```

Result: `TRUE`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/iscurrency-function-dax)

### ISDATETIME

True if a value is a date or time.

```dax
ISDATETIME(<value>)
```

**Example:**

```dax
ISDATETIME(TODAY())
```

Result: `TRUE`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/isdatetime-function-dax)

### ISDECIMAL

True if a value is a fixed decimal number.

```dax
ISDECIMAL(<value>)
```

**Example:**

```dax
ISDECIMAL(CURRENCY(5))
```

Result: `TRUE`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/isdecimal-function-dax)

### ISDOUBLE

True if a value is a floating-point number.

```dax
ISDOUBLE(<value>)
```

**Example:**

```dax
ISDOUBLE(1.5)
```

Result: `TRUE`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/isdouble-function-dax)

### ISEMPTY

True if a table has no rows.

```dax
ISEMPTY(<tableExpression>)
```

**Example:**

```dax
ISEMPTY(FILTER(Sales, Sales[Quantity] > 100))
```

Result: `TRUE`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/isempty-function-dax)

### ISERROR

True if an expression gives an error.

```dax
ISERROR(<value>)
```

**Example:**

```dax
ISERROR(1 / 0)
```

Result: `TRUE`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/iserror-function-dax)

### ISEVEN

True if a number is even.

```dax
ISEVEN(number)
```

**Example:**

```dax
ISEVEN(4)
```

Result: `TRUE`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/iseven-function-dax)

### ISFILTERED

True if a column or table is filtered directly.

```dax
ISFILTERED(<TableNameOrColumnName>)
```

**Example:**

```dax
CALCULATE(ISFILTERED('Product'[Product]), 'Product'[Category] = "Food")
```

Result: `FALSE`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/isfiltered-function-dax)

### ISINSCOPE

True if the column is the level currently shown in a matrix. Use it to tell totals from detail rows.

```dax
ISINSCOPE(<columnName>)
```

**Example:**

```dax
SUMMARIZECOLUMNS(ROLLUPADDISSUBTOTAL('Product'[Category], "Is total"), "Label", IF(ISINSCOPE('Product'[Category]), "Category row", "Total row"))
```

Returns a table, 3 rows: `Drinks, FALSE, Category row`; `Food, FALSE, Category row`; `blank, TRUE, Total row`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/isinscope-function-dax)

### ISINT64

True if a value is a whole number. Same as ISINTEGER.

```dax
ISINT64(<value>)
```

**Example:**

```dax
ISINT64(5)
```

Result: `TRUE`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/isint64-function-dax)

### ISINTEGER

True if a value is a whole number.

```dax
ISINTEGER(<value>)
```

**Example:**

```dax
ISINTEGER(5)
```

Result: `TRUE`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/isinteger-function-dax)

### ISLOGICAL

True if a value is true/false.

```dax
ISLOGICAL(<value>)
```

**Example:**

```dax
ISLOGICAL("TRUE")
```

Result: `FALSE`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/islogical-function-dax)

### ISNONTEXT

True if a value isn't text. Blanks count as not text.

```dax
ISNONTEXT(<value>)
```

**Example:**

```dax
ISNONTEXT(5)
```

Result: `TRUE`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/isnontext-function-dax)

### ISNUMBER

True if a value is a number.

```dax
ISNUMBER(<value>)
```

**Example:**

```dax
ISNUMBER("5")
```

Result: `FALSE`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/isnumber-function-dax)

### ISNUMERIC

True if a value is a number. Same as ISNUMBER.

```dax
ISNUMERIC(<value>)
```

**Example:**

```dax
ISNUMERIC(5.5)
```

Result: `TRUE`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/isnumeric-function-dax)

### ISODD

True if a number is odd.

```dax
ISODD(number)
```

**Example:**

```dax
ISODD(4)
```

Result: `FALSE`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/isodd-function-dax)

### ISONORAFTER

True for rows at or after given values in a sort order. Mostly written by Power BI for paging.

```dax
ISONORAFTER(<scalar_expression>, <scalar_expression>[, sort_order [, <scalar_expression>, <scalar_expression>[, sort_order]]…)
```

**Example:**

```dax
FILTER(ALL('Product'[Product]), ISONORAFTER('Product'[Product], "Coffee", ASC))
```

Returns a table, 3 rows: `Tea`; `Coffee`; `Juice`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/isonorafter-function-dax)

### ISSELECTEDMEASURE

In a calculation group, true if the current measure is one of those listed.

```dax
ISSELECTEDMEASURE( M1, M2, ... )
```

**Example:**

```dax
IF(ISSELECTEDMEASURE([Revenue]), SELECTEDMEASURE())
```

In a calculation group, as the formula of an item. Applied to `[Revenue]`: `519351`; blank for other measures.

- Doesn't work in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/isselectedmeasure-function-dax)

### ISSTRING

True if a value is text. Same as ISTEXT.

```dax
ISSTRING(<value>)
```

**Example:**

```dax
ISSTRING("Tea")
```

Result: `TRUE`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/isstring-function-dax)

### ISSUBTOTAL

Inside SUMMARIZE, marks rows that are subtotals.

```dax
ISSUBTOTAL(<columnName>)

SUMMARIZE(<table>, <groupBy_columnName>[, <groupBy_columnName>]…[, ROLLUP(<groupBy_columnName>[,< groupBy_columnName>…])][, <name>, {<expression>|ISSUBTOTAL(<columnName>)}]…)
```

**Example:**

```dax
SUMMARIZE('Product', ROLLUP('Product'[Category]), "Is total", ISSUBTOTAL('Product'[Category]))
```

Returns a table, 3 rows: `Drinks, FALSE`; `Food, FALSE`; `blank, TRUE`.

- Doesn't work in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/issubtotal-function-dax)

### ISTEXT

True if a value is text.

```dax
ISTEXT(<value>)
```

**Example:**

```dax
ISTEXT("Tea")
```

Result: `TRUE`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/istext-function-dax)

### NAMEOF

Name of a table, column, measure or calendar as text. Used in field parameters.

```dax
NAMEOF ( <object> [, <component> [, <escaped>]] )
```

**Example:**

```dax
NAMEOF('Product'[Category])
```

Result: `'Product'[Category]`.

- **Options:** `component`: FULL (default), TABLE, COLUMN, MEASURE, CALENDAR, SELF, PARENT. `escaped`: ESCAPED (default), UNESCAPED, MINIMALLYESCAPED.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/nameof-function-dax)

### NONVISUAL

Inside SUMMARIZECOLUMNS, makes a filter affect values but not totals.

```dax
NONVISUAL(<expression>)
```

**Example:**

```dax
SUMMARIZECOLUMNS('Product'[Product], NONVISUAL(TREATAS({"Tea", "Juice"}, 'Product'[Product])), "All products", CALCULATE([Units Sold], ALLSELECTED('Product')))
```

Returns a table, 2 rows: `Tea, 17568`; `Juice, 17568`.

- Doesn't work in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/nonvisual-function-dax)

### SELECTEDMEASURE

In a calculation group, stands for the measure being shown.

```dax
SELECTEDMEASURE()
```

**Example:**

```dax
SELECTEDMEASURE() * 2
```

In a calculation group, as the formula of an item. Applied to `[Revenue]`: `1038702`, twice the 519351 total.

- Doesn't work in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/selectedmeasure-function-dax)

### SELECTEDMEASUREFORMATSTRING

In a calculation group, the current measure's format.

```dax
SELECTEDMEASUREFORMATSTRING()
```

**Example:**

```dax
SELECTEDMEASUREFORMATSTRING()
```

In a calculation group, as the formula of an item. Applied to `[Revenue]`: `$#,##0`.

- Doesn't work in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/selectedmeasureformatstring-function-dax)

### SELECTEDMEASURENAME

In a calculation group, the current measure's name.

```dax
SELECTEDMEASURENAME()
```

**Example:**

```dax
SELECTEDMEASURENAME()
```

In a calculation group, as the formula of an item. Applied to `[Revenue]`: `Revenue`.

- Doesn't work in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/selectedmeasurename-function-dax)

### TABLEOF

Returns the table a column, measure or calendar belongs to.

```dax
TABLEOF ( <reference> )
```

**Example:**

```dax
COUNTROWS(TABLEOF('Product'[Category]))
```

Result: `6`.

- Doesn't work in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/tableof-function-dax)

### TEXTCONTAINS

True if text in a column matches a search, using full-text search.

```dax
TEXTCONTAINS(<within_text_column>, <search_text>[, <match_mode>])
```

**Example:**

```dax
FILTER(VALUES('Product'[Product]), TEXTCONTAINS('Product'[Product], "chese", FUZZYMATCHING))
```

Returns a table, 1 row: `Cheese`. Needs `compatibilityLevel: 1708` in `database.tmdl` and `fullTextIndexingBehavior: full` on the column.

- **Options:** `match_mode`: TEXTMATCHING (default), FUZZYMATCHING, PHRASEMATCHING.
- [Page](https://learn.microsoft.com/en-us/dax/textcontains-function-dax)

### TEXTSIMILARITY

Score for how closely text in a column matches a search.

```dax
TEXTSIMILARITY(<within_text_column>, <search_text>[, <match_mode>])
```

**Example:**

```dax
ADDCOLUMNS(VALUES('Product'[Product]), "Score", TEXTSIMILARITY('Product'[Product], "tea"))
```

Returns a table, 6 rows: `Tea, 1.54045`; the rest score `0`. Same setup as TEXTCONTAINS.

- **Options:** `match_mode`: TEXTMATCHING (default), FUZZYMATCHING, PHRASEMATCHING.
- [Page](https://learn.microsoft.com/en-us/dax/textsimilarity-function-dax)

### USERCULTURE

The reader's language code, such as en-US.

```dax
USERCULTURE()
```

**Example:**

```dax
USERCULTURE()
```

Result: `en-US`.

- [Page](https://learn.microsoft.com/en-us/dax/userculture-function-dax)

### USERNAME

The reader's domain and user name.

```dax
USERNAME()
```

**Example:**

```dax
LEN(USERNAME()) > 0
```

Result: `TRUE`.

- [Page](https://learn.microsoft.com/en-us/dax/username-function-dax)

### USEROBJECTID

The reader's Microsoft Entra object ID.

```dax
USEROBJECTID()
```

**Example:**

```dax
LEN(USEROBJECTID()) > 0
```

Result: `TRUE`.

- [Page](https://learn.microsoft.com/en-us/dax/userobjectid-function-dax)

### USERPRINCIPALNAME

The reader's sign-in name, usually an email address. The usual choice for row-level security.

```dax
USERPRINCIPALNAME()
```

**Example:**

```dax
LEN(USERPRINCIPALNAME()) > 0
```

Result: `TRUE`.

- [Page](https://learn.microsoft.com/en-us/dax/userprincipalname-function-dax)
