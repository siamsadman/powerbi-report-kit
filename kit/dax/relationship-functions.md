# DAX: relationship functions

Where no limits are noted, a function works in calculated columns, calculated tables, measures and visual calculations. Each "Page" link opens the Microsoft page, with examples and full details.

### CROSSFILTER

Changes or turns off a relationship's filter direction for one calculation.

```dax
CROSSFILTER(<columnName1>, <columnName2>, <direction>)
```

**Example:**

```dax
CALCULATE(DISTINCTCOUNT('Product'[Product]), Sales[Quantity] = 7, CROSSFILTER(Sales[Product Key], 'Product'[Product Key], BOTH))
```

Result: `6`.

- **Options:** `direction`: None, Both, OneWay, OneWay_LeftFiltersRight, OneWay_RightFiltersLeft.
- Doesn't work in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/crossfilter-function-dax)

### RELATED

Brings a value from the "one" side of a relationship into the current row.

```dax
RELATED(<column>)
```

**Example:**

```dax
SUMX(FILTER(Sales, RELATED('Product'[Category]) = "Food"), Sales[Quantity])
```

Result: `8795`.

- Doesn't work in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/related-function-dax)

### RELATEDTABLE

Returns the matching rows from a related table.

```dax
RELATEDTABLE(<tableName>)
```

**Example:**

```dax
ADDCOLUMNS(VALUES('Product'[Category]), "Sales rows", COUNTROWS(RELATEDTABLE(Sales)))
```

Returns a table, 2 rows: `Drinks, 2193`; `Food, 2193`.

- Doesn't work in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/relatedtable-function-dax)

### USERELATIONSHIP

Uses an inactive relationship for one calculation, such as ship date rather than order date.

```dax
USERELATIONSHIP(<columnName1>,<columnName2>)
```

**Example:**

```dax
CALCULATE([Revenue], USERELATIONSHIP(Sales[Date], 'Calendar'[Date]), 'Calendar'[Year] = 2025)
```

Result: `276966`.

- Doesn't work in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/userelationship-function-dax)
