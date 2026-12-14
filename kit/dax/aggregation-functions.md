# DAX: aggregation functions

Where no limits are noted, a function works in calculated columns, calculated tables, measures and visual calculations. Each "Page" link opens the Microsoft page, with examples and full details.

### APPROXIMATEDISTINCTCOUNT

Estimates how many different values a column has. Faster than DISTINCTCOUNT on huge data; see the page for supported sources.

```dax
APPROXIMATEDISTINCTCOUNT(<columnName>)
```

**Example:**

```dax
APPROXIMATEDISTINCTCOUNT(Sales[Product Key])
```

Not run: it fails on imported data ("isn't supported for this storage mode").

- Doesn't work in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/approximate-distinctcount-function-dax)

### AVERAGE

Average of the numbers in a column.

```dax
AVERAGE(<column>)
```

**Example:**

```dax
AVERAGE(Sales[Quantity])
```

Result: `4.00547`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/average-function-dax)

### AVERAGEA

Average of a column, also counting text and true/false values.

```dax
AVERAGEA(<column>)
```

**Example:**

```dax
AVERAGEA(Sales[Quantity])
```

Result: `4.00547`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/averagea-function-dax)

### AVERAGEX

Works out an expression for each row, then averages the results.

```dax
AVERAGEX(<table>,<expression>)
```

**Example:**

```dax
AVERAGEX(VALUES('Product'[Product]), [Revenue])
```

Result: `86558.5`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/averagex-function-dax)

### COUNT

Counts non-blank values in a column.

```dax
COUNT(<column>)
```

**Example:**

```dax
COUNT(Sales[Quantity])
```

Result: `4386`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/count-function-dax)

### COUNTA

Counts non-blank values in a column, true/false included.

```dax
COUNTA(<column>)
```

**Example:**

```dax
COUNTA('Product'[Product])
```

Result: `6`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/counta-function-dax)

### COUNTAX

Counts rows where an expression gives a non-blank result, true/false included.

```dax
COUNTAX(<table>,<expression>)
```

**Example:**

```dax
COUNTAX('Product', IF('Product'[Category] = "Food", 'Product'[Product]))
```

Result: `3`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/countax-function-dax)

### COUNTBLANK

Counts blank cells in a column.

```dax
COUNTBLANK(<column>)
```

**Example:**

```dax
COUNTBLANK(Staff[Manager ID])
```

Result: `1`. `Staff` is a small table with `ID`, `Name` and `Manager ID`; the top person has no manager.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/countblank-function-dax)

### COUNTROWS

Counts the rows in a table. The usual way to count records.

```dax
COUNTROWS([<table>])
```

**Example:**

```dax
COUNTROWS(Sales)
```

Result: `4386`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/countrows-function-dax)

### COUNTX

Counts rows where an expression gives a non-blank result.

```dax
COUNTX(<table>,<expression>)
```

**Example:**

```dax
COUNTX(Sales, IF(Sales[Quantity] > 5, 1))
```

Result: `1259`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/countx-function-dax)

### DISTINCTCOUNT

Counts different values in a column. A blank counts as one value.

```dax
DISTINCTCOUNT(<column>)
```

**Example:**

```dax
DISTINCTCOUNT('Product'[Category])
```

Result: `2`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/distinctcount-function-dax)

### DISTINCTCOUNTNOBLANK

Counts different values in a column, leaving out blanks.

```dax
DISTINCTCOUNTNOBLANK(<column>)
```

**Example:**

```dax
DISTINCTCOUNTNOBLANK('Product'[Category])
```

Result: `2`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/distinctcountnoblank-function-dax)

### MAX

Largest value in a column, or the larger of two values.

```dax
MAX(<column>)

MAX(<expression1>, <expression2>)
```

**Example:**

```dax
MAX(Sales[Quantity])
```

Result: `7`.

- [Page](https://learn.microsoft.com/en-us/dax/max-function-dax)

### MAXA

Largest value in a column, also handling true/false.

```dax
MAXA(<column>)
```

**Example:**

```dax
MAXA(Sales[Quantity])
```

Result: `7`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/maxa-function-dax)

### MAXX

Works out an expression for each row and returns the largest result.

```dax
MAXX(<table>,<expression>,[<variant>])
```

**Example:**

```dax
MAXX(VALUES('Product'[Product]), [Revenue])
```

Result: `126310`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/maxx-function-dax)

### MIN

Smallest value in a column, or the smaller of two values.

```dax
MIN(<column>)

MIN(<expression1>, <expression2>)
```

**Example:**

```dax
MIN('Calendar'[Date])
```

Result: `2024-01-01`.

- [Page](https://learn.microsoft.com/en-us/dax/min-function-dax)

### MINA

Smallest value in a column, also handling true/false.

```dax
MINA(<column>)
```

**Example:**

```dax
MINA(Sales[Quantity])
```

Result: `1`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/mina-function-dax)

### MINX

Works out an expression for each row and returns the smallest result.

```dax
MINX(<table>, < expression>,[<variant>])
```

**Example:**

```dax
MINX(VALUES('Product'[Product]), [Revenue])
```

Result: `47265`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/minx-function-dax)

### PRODUCT

Multiplies together all numbers in a column.

```dax
PRODUCT(<column>)
```

**Example:**

```dax
PRODUCT('Product'[Product Key])
```

Result: `720`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/product-function-dax)

### PRODUCTX

Works out an expression for each row and multiplies the results together.

```dax
PRODUCTX(<table>, <expression>)
```

**Example:**

```dax
PRODUCTX({1.1, 1.2}, [Value])
```

Result: `1.32`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/productx-function-dax)

### SUM

Adds up a column of numbers.

```dax
SUM(<column>)
```

**Example:**

```dax
SUM(Sales[Amount])
```

Result: `519351`.

- [Page](https://learn.microsoft.com/en-us/dax/sum-function-dax)

### SUMX

Works out an expression for each row and adds up the results. Use it for things like quantity × price.

```dax
SUMX(<table>, <expression>)
```

**Example:**

```dax
SUMX(Sales, Sales[Quantity] * 2)
```

Result: `35136`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/sumx-function-dax)
