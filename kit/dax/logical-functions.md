# DAX: logical functions

Where no limits are noted, a function works in calculated columns, calculated tables, measures and visual calculations. Each "Page" link opens the Microsoft page, with examples and full details.

### AND

True if both conditions are true. Use && for more than two.

```dax
AND(<logical1>,<logical2>)
```

**Example:**

```dax
AND(5 > 3, 2 > 1)
```

Result: `TRUE`.

- [Page](https://learn.microsoft.com/en-us/dax/and-function-dax)

### BITAND

Bitwise AND of two numbers.

```dax
BITAND(<number>, <number>)
```

**Example:**

```dax
BITAND(13, 11)
```

Result: `9`.

- [Page](https://learn.microsoft.com/en-us/dax/bitand-function-dax)

### BITLSHIFT

Moves a number's bits to the left.

```dax
BITLSHIFT(<Number>, <Shift_Amount>)
```

**Example:**

```dax
BITLSHIFT(3, 2)
```

Result: `12`.

- [Page](https://learn.microsoft.com/en-us/dax/bitlshift-function-dax)

### BITOR

Bitwise OR of two numbers.

```dax
BITOR(<number>, <number>)
```

**Example:**

```dax
BITOR(9, 10)
```

Result: `11`.

- [Page](https://learn.microsoft.com/en-us/dax/bitor-function-dax)

### BITRSHIFT

Moves a number's bits to the right.

```dax
BITRSHIFT(<Number>, <Shift_Amount>)
```

**Example:**

```dax
BITRSHIFT(12, 2)
```

Result: `3`.

- [Page](https://learn.microsoft.com/en-us/dax/bitrshift-function-dax)

### BITXOR

Bitwise XOR of two numbers.

```dax
BITXOR(<number>, <number>)
```

**Example:**

```dax
BITXOR(9, 10)
```

Result: `3`.

- [Page](https://learn.microsoft.com/en-us/dax/bitxor-function-dax)

### COALESCE

First value in the list that isn't blank.

```dax
COALESCE(<expression>, <expression>[, <expression>]…)
```

**Example:**

```dax
COALESCE(BLANK(), 0)
```

Result: `0`.

- [Page](https://learn.microsoft.com/en-us/dax/coalesce-function-dax)

### FALSE

The value false.

```dax
FALSE()
```

**Example:**

```dax
FALSE()
```

Result: `FALSE`.

- [Page](https://learn.microsoft.com/en-us/dax/false-function-dax)

### IF

Returns one value if a condition is true, another if not. With no second value, returns blank.

```dax
IF(<logical_test>, <value_if_true>[, <value_if_false>])
```

**Example:**

```dax
IF([Profit Margin] > 0.3, "Good", "Low")
```

Result: `Good`.

- [Page](https://learn.microsoft.com/en-us/dax/if-function-dax)

### IF.EAGER

Like IF, but works out both results first. Can be faster in some cases.

```dax
IF.EAGER(<logical_test>, <value_if_true>[, <value_if_false>])
```

**Example:**

```dax
IF.EAGER([Profit Margin] > 0.3, "Good", "Low")
```

Result: `Good`.

- [Page](https://learn.microsoft.com/en-us/dax/if-eager-function-dax)

### IFERROR

Returns a fallback if the expression gives an error. Can slow measures; use DIVIDE for division.

```dax
IFERROR(value, value_if_error)
```

**Example:**

```dax
IFERROR(1 / 0, "No answer")
```

Result: `No answer`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/iferror-function-dax)

### NOT

Swaps true and false.

```dax
NOT(<logical>)
```

**Example:**

```dax
NOT(5 > 3)
```

Result: `FALSE`.

- [Page](https://learn.microsoft.com/en-us/dax/not-function-dax)

### OR

True if either condition is true. Use || for more than two.

```dax
OR(<logical1>,<logical2>)
```

**Example:**

```dax
OR(5 > 3, 2 > 9)
```

Result: `TRUE`.

- [Page](https://learn.microsoft.com/en-us/dax/or-function-dax)

### SWITCH

Picks a result by matching a value against a list. SWITCH(TRUE(), …) replaces nested IFs.

```dax
SWITCH(<expression>, <value>, <result>[, <value>, <result>]…[, <else>])
```

**Example:**

```dax
SWITCH(TRUE(), [Profit Margin] > 0.5, "High", [Profit Margin] > 0.3, "Medium", "Low")
```

Result: `Medium`.

- [Page](https://learn.microsoft.com/en-us/dax/switch-function-dax)

### TRUE

The value true.

```dax
TRUE()
```

**Example:**

```dax
TRUE()
```

Result: `TRUE`.

- [Page](https://learn.microsoft.com/en-us/dax/true-function-dax)
