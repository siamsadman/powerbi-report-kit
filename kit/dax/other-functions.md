# DAX: other functions

Where no limits are noted, a function works in calculated columns, calculated tables, measures and visual calculations. Each "Page" link opens the Microsoft page, with examples and full details.

### BLANK

A blank value.

```dax
BLANK()
```

**Example:**

```dax
ISBLANK(BLANK())
```

Result: `TRUE`.

- [Page](https://learn.microsoft.com/en-us/dax/blank-function-dax)

### ERROR

Stops with an error message you write.

```dax
ERROR(<text>)
```

**Example:**

```dax
IFERROR(ERROR("Pick a year"), "Error caught")
```

Result: `Error caught`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/error-function-dax)

### EVALUATEANDLOG

Returns a value and also logs it, for debugging in Desktop. Remove it when finished.

```dax
EVALUATEANDLOG(<Value>, [Label], [MaxRows])
```

**Example:**

```dax
EVALUATEANDLOG([Units Sold], "Units")
```

Result: `17568`.

- [Page](https://learn.microsoft.com/en-us/dax/evaluateandlog-function-dax)

### EXTERNALMEASURE

Calls a measure in a remote model. Power BI writes this itself in composite models.

```dax
EXTERNALMEASURE(<MeasureName>[, <Type>[, <Datasource>]])
```

**Example:**

```dax
EXTERNALMEASURE("Revenue", DOUBLE, "DirectQuery to AS - Shop")
```

Not run: it needs a remote model. Power BI writes it for you.

- Doesn't work in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/externalmeasure-function-dax)

### TOCSV

Turns a table into CSV text. Useful for debugging.

```dax
TOCSV(<Table>, [MaxRows], [Delimiter], [IncludeHeaders])
```

**Example:**

```dax
TOCSV(VALUES('Product'[Category]))
```

Result: `'Product'[Category] / Drinks / Food`.

- [Page](https://learn.microsoft.com/en-us/dax/tocsv-function-dax)

### TOJSON

Turns a table into JSON text. Useful for debugging.

```dax
TOJSON(<Table>, [MaxRows])
```

**Example:**

```dax
TOJSON(VALUES('Product'[Category]))
```

Result: `{ / "header": ["'Product'[Category]"], / "rowCount": 2, / "data": [ / ["Drinks"], / ["Food"] / ] / }`.

- [Page](https://learn.microsoft.com/en-us/dax/tojson-function-dax)
