# DAX: visual calculation functions

These read the numbers already shown in a visual, such as the row above. They only work in visual calculations, where you refer to fields by the name shown in the visual: `[Revenue] - PREVIOUS([Revenue])`. The same is true of `RUNNINGSUM`, `MOVINGAVERAGE`, `RANGE`, `LOOKUP` and `LOOKUPWITHTOTALS` in [filter functions](filter-functions.md).

- **`axis`:** the direction to move. `ROWS` goes down, `COLUMNS` goes across, `ROWPAGES` goes through small multiples. You can combine them, such as `ROWS COLUMNS`. The default is the visual's first axis.
- **`reset`:** when to start again. `NONE` (default), `HIGHESTPARENT` (at each top-level group) or `LOWESTPARENT` (at each immediate parent).
- To store one in `visual.json`, see `NativeVisualCalculation` in [writing-visuals.md](../report/writing-visuals.md).

**The example results** come from a visual with Revenue by year and category: 2024 (Drinks 88,040, Food 154,345), 2025 (Drinks 100,458.25, Food 176,507.75), total 519,351. `RUNNINGSUM` and `PREVIOUS` also ran in a report; the others ran as a query. [Overview of visual calculations](https://learn.microsoft.com/en-us/power-bi/transform-model/desktop-visual-calculations-overview)

Where no limits are noted, a function works in calculated columns, calculated tables, measures and visual calculations. Each "Page" link opens the Microsoft page, with examples and full details.

### COLLAPSE

Works out an expression at a higher level, such as the parent. Good for percent of parent.

```dax
COLLAPSE ( <expression>, <axis>[, N] )
COLLAPSE ( <expression>, <column>[, <column>] ... )

COLLAPSE ( <axis>[, N] )
COLLAPSE ( <column>[, <column>] ... )
```

**Example:**

```dax
DIVIDE([Revenue], COLLAPSE([Revenue], ROWS))
```

Result: `2024: 0.467`; `2024 Drinks: 0.363`; `2024 Food: 0.637`; `2025: 0.533`; `2025 Drinks: 0.363`; `2025 Food: 0.637`; `Total: 1`.

- Only works in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/collapse-function-dax)

### COLLAPSEALL

Works out an expression at the grand total level.

```dax
COLLAPSEALL ( <expression>, <axis> )

COLLAPSEALL ( <axis> )
```

**Example:**

```dax
DIVIDE([Revenue], COLLAPSEALL([Revenue], ROWS))
```

Result: `2024: 0.467`; `2024 Drinks: 0.17`; `2024 Food: 0.297`; `2025: 0.533`; `2025 Drinks: 0.193`; `2025 Food: 0.34`; `Total: 1`.

- Only works in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/collapseall-function-dax)

### EXPAND

Works out an expression at a lower level, such as the average of the children.

```dax
EXPAND ( <expression>, <axis>[, N] )
EXPAND ( <expression>, <column>[, <column>] ... )

EXPAND ( <axis>[, N] )
EXPAND ( <column>[, <column>] ... )
```

**Example:**

```dax
EXPAND(MAX([Revenue]), ROWS)
```

Result: `2024: 154345`; `2024 Drinks: 88040`; `2024 Food: 154345`; `2025: 176507.75`; `2025 Drinks: 100458.25`; `2025 Food: 176507.75`; `Total: 276966`.

- Only works in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/expand-function-dax)

### EXPANDALL

Works out an expression at the lowest level.

```dax
EXPANDALL ( <expression>, <axis> )

EXPANDALL ( <axis> )
```

**Example:**

```dax
EXPANDALL(MAX([Revenue]), ROWS)
```

Result: `2024: 154345`; `2024 Drinks: 88040`; `2024 Food: 154345`; `2025: 176507.75`; `2025 Drinks: 100458.25`; `2025 Food: 176507.75`; `Total: 176507.75`.

- Only works in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/expandall-function-dax)

### FIRST

Value from the first row or column of the visual.

```dax
FIRST ( <column>[, <axis>][, <orderBy>][, <blanks>][, reset] )
```

**Example:**

```dax
FIRST([Revenue])
```

Result: `2024: 242385`; `2024 Drinks: 88040`; `2024 Food: 88040`; `2025: 242385`; `2025 Drinks: 88040`; `2025 Food: 88040`; `Total: 519351`.

- Only works in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/first-function-dax)

### LAST

Value from the last row or column of the visual.

```dax
LAST ( <column>[, <axis>][, <orderBy>][, <blanks>][, reset] )
```

**Example:**

```dax
LAST([Revenue])
```

Result: `2024: 276966`; `2024 Drinks: 176507.75`; `2024 Food: 176507.75`; `2025: 276966`; `2025 Drinks: 176507.75`; `2025 Food: 176507.75`; `Total: 519351`.

- Only works in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/last-function-dax)

### PREVIOUS

Value from the row or column before. Set `steps` to go further back.

```dax
PREVIOUS ( <column>[, <steps>][, <axis>][, <orderBy>][, <blanks>][, reset] )
```

**Example:**

```dax
PREVIOUS([Revenue])
```

Result: `2024: blank`; `2024 Drinks: blank`; `2024 Food: 88040`; `2025: 242385`; `2025 Drinks: 154345`; `2025 Food: 100458.25`; `Total: blank`.

- Only works in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/previous-function-dax)

### NEXT

Value from the row or column after. Set `steps` to go further on.

```dax
NEXT ( <column>[, <steps>][, <axis>][, <orderBy>][, <blanks>][, reset] )
```

**Example:**

```dax
NEXT([Revenue])
```

Result: `2024: 276966`; `2024 Drinks: 154345`; `2024 Food: 100458.25`; `2025: blank`; `2025 Drinks: 176507.75`; `2025 Food: blank`; `Total: blank`.

- Only works in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/next-function-dax)

### ISATLEVEL

True if a column is shown at the current level. Like ISINSCOPE, but made for visual calculations.

```dax
ISATLEVEL ( <column> )
```

**Example:**

```dax
IF(ISATLEVEL([Category]), "Category", "Total")
```

Result: `2024: Total`; `2024 Drinks: Category`; `2024 Food: Category`; `2025: Total`; `2025 Drinks: Category`; `2025 Food: Category`; `Total: Total`.

- Only works in visual calculations.
- [Page](https://learn.microsoft.com/en-us/dax/isatlevel-function-dax)
