# DAX: text functions

Where no limits are noted, a function works in calculated columns, calculated tables, measures and visual calculations. Each "Page" link opens the Microsoft page, with examples and full details.

### COMBINEVALUES

Joins values with a separator. Meant for relationships on several columns in DirectQuery.

```dax
COMBINEVALUES(<delimiter>, <expression>, <expression>[, <expression>]…)
```

**Example:**

```dax
COMBINEVALUES("-", "A", 1)
```

Result: `A-1`.

- [Page](https://learn.microsoft.com/en-us/dax/combinevalues-function-dax)

### CONCATENATE

Joins two pieces of text. Use & for more.

```dax
CONCATENATE(<text1>, <text2>)
```

**Example:**

```dax
CONCATENATE("Tea ", "time")
```

Result: `Tea time`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/concatenate-function-dax)

### CONCATENATEX

Joins the text from each row of a table, with a separator and sort order.

```dax
CONCATENATEX(<table>, <expression>[, <delimiter> [, <orderBy_expression> [, <order>]]...])
```

**Example:**

```dax
CONCATENATEX(VALUES('Product'[Product]), 'Product'[Product], ", ", 'Product'[Product], ASC)
```

Result: `Bread, Cake, Cheese, Coffee, Juice, Tea`.

- **Options:** `order`: ASC (default) or DESC.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/concatenatex-function-dax)

### EXACT

True if two texts are identical, including case.

```dax
EXACT(<text1>,<text2>)
```

**Example:**

```dax
EXACT("Tea", "tea")
```

Result: `FALSE`.

- [Page](https://learn.microsoft.com/en-us/dax/exact-function-dax)

### FIND

Position of text within other text, matching case.

```dax
FIND(<find_text>, <within_text>[, [<start_num>][, <NotFoundValue>]])
```

**Example:**

```dax
FIND("t", "Green tea", 1, -1)
```

Result: `7`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/find-function-dax)

### FIXED

Rounds a number and returns it as text.

```dax
FIXED(<number>, <decimals>, <no_commas>)
```

**Example:**

```dax
FIXED(1234.567, 1)
```

Result: `1,234.6`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/fixed-function-dax)

### FORMAT

Turns a value into text in a set format. The result can't be added up or sorted as a number.

```dax
FORMAT(<value>, <format_string>[, <locale_name>])
```

**Example:**

```dax
FORMAT(1234.5, "#,##0.00")
```

Result: `1,234.50`.

- **Options:** Codes are listed in [writing-dax.md](writing-dax.md).
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/format-function-dax)

### LEFT

Characters from the start of text.

```dax
LEFT(<text>, <num_chars>)
```

**Example:**

```dax
LEFT("Coffee", 3)
```

Result: `Cof`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/left-function-dax)

### LEN

Number of characters in text.

```dax
LEN(<text>)
```

**Example:**

```dax
LEN("Coffee")
```

Result: `6`.

- [Page](https://learn.microsoft.com/en-us/dax/len-function-dax)

### LOWER

Changes text to lowercase.

```dax
LOWER(<text>)
```

**Example:**

```dax
LOWER("Coffee")
```

Result: `coffee`.

- [Page](https://learn.microsoft.com/en-us/dax/lower-function-dax)

### MID

Characters from the middle of text.

```dax
MID(<text>, <start_num>, <num_chars>)
```

**Example:**

```dax
MID("Coffee", 2, 3)
```

Result: `off`.

- [Page](https://learn.microsoft.com/en-us/dax/mid-function-dax)

### REPLACE

Replaces characters at a set position.

```dax
REPLACE(<old_text>, <start_num>, <num_chars>, <new_text>)
```

**Example:**

```dax
REPLACE("2024-01", 1, 4, "2025")
```

Result: `2025-01`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/replace-function-dax)

### REPT

Repeats text a number of times.

```dax
REPT(<text>, <num_times>)
```

**Example:**

```dax
REPT("*", 5)
```

Result: `*****`.

- [Page](https://learn.microsoft.com/en-us/dax/rept-function-dax)

### RIGHT

Characters from the end of text.

```dax
RIGHT(<text>, <num_chars>)
```

**Example:**

```dax
RIGHT("Coffee", 3)
```

Result: `fee`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/right-function-dax)

### SEARCH

Position of text within other text, ignoring case. Allows wildcards.

```dax
SEARCH(<find_text>, <within_text>[, [<start_num>][, <NotFoundValue>]])
```

**Example:**

```dax
SEARCH("TEA", "Green tea", 1, -1)
```

Result: `7`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/search-function-dax)

### SUBSTITUTE

Replaces one piece of text with another.

```dax
SUBSTITUTE(<text>, <old_text>, <new_text>, <instance_num>)
```

**Example:**

```dax
SUBSTITUTE("a-b-c", "-", " ")
```

Result: `a b c`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/substitute-function-dax)

### TRIM

Removes extra spaces, leaving single spaces between words.

```dax
TRIM(<text>)
```

**Example:**

```dax
TRIM("  Green   tea ")
```

Result: `Green tea`.

- [Page](https://learn.microsoft.com/en-us/dax/trim-function-dax)

### UNICHAR

Character for a Unicode number.

```dax
UNICHAR(number)
```

**Example:**

```dax
UNICHAR(9650)
```

Result: `▲`.

- [Page](https://learn.microsoft.com/en-us/dax/unichar-function-dax)

### UNICODE

Unicode number of the first character.

```dax
UNICODE( <Text> )
```

**Example:**

```dax
UNICODE("A")
```

Result: `65`.

- [Page](https://learn.microsoft.com/en-us/dax/unicode-function-dax)

### UPPER

Changes text to uppercase.

```dax
UPPER (<text>)
```

**Example:**

```dax
UPPER("Coffee")
```

Result: `COFFEE`.

- [Page](https://learn.microsoft.com/en-us/dax/upper-function-dax)

### VALUE

Turns text into a number.

```dax
VALUE(<text>)
```

**Example:**

```dax
VALUE("12.5") * 2
```

Result: `25`.

- [Page](https://learn.microsoft.com/en-us/dax/value-function-dax)
