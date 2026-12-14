# DAX: parent and child functions

Where no limits are noted, a function works in calculated columns, calculated tables, measures and visual calculations. Each "Page" link opens the Microsoft page, with examples and full details.

### PATH

Text listing an item and all its parents, separated by |. Used to flatten a parent-child table.

```dax
PATH(<ID_columnName>, <parent_columnName>)
```

**Example:**

```dax
SELECTCOLUMNS(Staff, "Name", Staff[Name], "Path", PATH(Staff[ID], Staff[Manager ID]))
```

Returns a table, 3 rows: `Ana, 1`; `Ben, 1|2`; `Cy, 1|2|5`. `Staff` is a small table with `ID`, `Name` and `Manager ID`; the top person has no manager.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/path-function-dax)

### PATHCONTAINS

True if an item is in a path.

```dax
PATHCONTAINS(<path>, <item>)
```

**Example:**

```dax
PATHCONTAINS("1|2|5", 2)
```

Result: `TRUE`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/pathcontains-function-dax)

### PATHITEM

Item at a position in a path, counted from the top parent.

```dax
PATHITEM(<path>, <position>[, <type>])
```

**Example:**

```dax
PATHITEM("1|2|5", 2)
```

Result: `2`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/pathitem-function-dax)

### PATHITEMREVERSE

Item at a position in a path, counted from the end.

```dax
PATHITEMREVERSE(<path>, <position>[, <type>])
```

**Example:**

```dax
PATHITEMREVERSE("1|2|5", 1)
```

Result: `5`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/pathitemreverse-function-dax)

### PATHLENGTH

Number of items in a path.

```dax
PATHLENGTH(<path>)
```

**Example:**

```dax
PATHLENGTH("1|2|5")
```

Result: `3`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/pathlength-function-dax)
