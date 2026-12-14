# Power Query: table functions

`optional` means you can leave the argument out. `nullable` means it can be null.

### ItemExpression.From

Syntax tree of a function that works on list items. For connector authors.

```powerquery
ItemExpression.From(function as function) as record
```

**Example:**

```powerquery
ItemExpression.From(each _ > 5)[Kind]
```

Result: `"Binary"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/itemexpression-from)

### RowExpression.Column

Syntax tree for reading a column of a row. For connector authors.

```powerquery
RowExpression.Column(columnName as text) as record
```

**Example:**

```powerquery
RowExpression.Column("Qty")
```

Result: `[Kind = "FieldAccess", MemberName = "Qty", Expression = [Kind = "Invocation", Function = [Kind = "Constant", Value = function], Arguments = {}]]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/rowexpression-column)

### RowExpression.From

Syntax tree of a function that works on table rows. For connector authors.

```powerquery
RowExpression.From(function as function) as record
```

**Example:**

```powerquery
RowExpression.From(each [Qty] > 5)[Kind]
```

Result: `"Binary"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/rowexpression-from)

### Table.AddColumn

Adds a calculated column. Give the type as the last argument.

```powerquery
Table.AddColumn(
    table as table,
    newColumnName as text,
    columnGenerator as function,
    optional columnType as nullable type
) as table
```

**Example:**

```powerquery
Table.AddColumn(T, "Double", each [Qty] * 2, Int64.Type)
```

Returns a table, 3 rows: `[Item = "Tea", Qty = 2, Double = 4]`; `[Item = "Cake", Qty = 5, Double = 10]`; `[Item = "Tea", Qty = 1, Double = 2]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-addcolumn)

### Table.AddFuzzyClusterColumn

Adds a column grouping similar spellings under one value.

```powerquery
Table.AddFuzzyClusterColumn(
    table as table,
    columnName as text,
    newColumnName as text,
    optional options as nullable record
) as table
```

**Example:**

```powerquery
Table.AddFuzzyClusterColumn(#table(type table [City = text], {{"London"}, {"Londn"}, {"Paris"}}), "City", "Group", [Threshold = 0.6])
```

Returns a table, 3 rows: `[City = "London", Group = "London"]`; `[City = "Londn", Group = "London"]`; `[City = "Paris", Group = "Paris"]`.

- **Options:** `Culture`, `IgnoreCase`, `IgnoreSpace`, `SimilarityColumnName`, `Threshold`, `TransformationTable`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-addfuzzyclustercolumn)

### Table.AddIndexColumn

Adds a row-number column.

```powerquery
Table.AddIndexColumn(
    table as table,
    newColumnName as text,
    optional initialValue as nullable number,
    optional increment as nullable number,
    optional columnType as nullable type
) as table
```

**Example:**

```powerquery
Table.AddIndexColumn(T, "Row", 1, 1)
```

Returns a table, 3 rows: `[Item = "Tea", Qty = 2, Row = 1]`; `[Item = "Cake", Qty = 5, Row = 2]`; `[Item = "Tea", Qty = 1, Row = 3]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-addindexcolumn)

### Table.AddJoinColumn

Adds a column holding the matching rows of another table.

```powerquery
Table.AddJoinColumn(
    table1 as table,
    key1 as any,
    table2 as any,
    key2 as any,
    newColumnName as text
) as table
```

**Example:**

```powerquery
Table.ExpandTableColumn(Table.AddJoinColumn(T, "Item", P, "Item", "Match"), "Match", {"Price"})
```

Returns a table, 3 rows: `[Item = "Tea", Qty = 2, Price = 3]`; `[Item = "Tea", Qty = 1, Price = 3]`; `[Item = "Cake", Qty = 5, Price = 4]`.

- **Values:** [JoinKind.Type](enumerations.md#joinkindtype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-addjoincolumn)

### Table.AddKey

Marks columns as the table's key.

```powerquery
Table.AddKey(
    table as table,
    columns as list,
    isPrimary as logical
) as table
```

**Example:**

```powerquery
Table.Keys(Table.AddKey(P, {"Item"}, true))
```

Result: `{[Columns = {"Item"}, Primary = true]}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-addkey)

### Table.AddRankColumn

Adds a rank column based on other columns.

```powerquery
Table.AddRankColumn(
    table as table,
    newColumnName as text,
    comparisonCriteria as any,
    optional options as nullable record
) as table
```

**Example:**

```powerquery
Table.AddRankColumn(T, "Rank", {"Qty", Order.Descending}, [RankKind = RankKind.Dense])
```

Returns a table, 3 rows: `[Item = "Cake", Qty = 5, Rank = 1]`; `[Item = "Tea", Qty = 2, Rank = 2]`; `[Item = "Tea", Qty = 1, Rank = 3]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-addrankcolumn)

### Table.AggregateTableColumn

Totals nested tables into new columns, often after a merge.

```powerquery
Table.AggregateTableColumn(
    table as table,
    column as text,
    aggregations as list
) as table
```

**Example:**

```powerquery
Table.AggregateTableColumn(Table.NestedJoin(P, "Item", T, "Item", "Sold"), "Sold", {{"Qty", List.Sum, "Total"}})
```

Returns a table, 2 rows: `[Item = "Tea", Price = 3, Total = 3]`; `[Item = "Cake", Price = 4, Total = 5]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-aggregatetablecolumn)

### Table.AlternateRows

Keeps and skips rows in a repeating pattern.

```powerquery
Table.AlternateRows(
    table as table,
    offset as number,
    skip as number,
    take as number
) as table
```

**Example:**

```powerquery
Table.AlternateRows(T, 1, 1, 1)
```

Returns a table, 2 rows: `[Item = "Tea", Qty = 2]`; `[Item = "Tea", Qty = 1]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-alternaterows)

### Table.ApproximateRowCount

Rough number of rows, if the source can tell.

```powerquery
Table.ApproximateRowCount(table as table) as number
```

**Example:**

```powerquery
Table.ApproximateRowCount(T)
```

Result: `3`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-approximaterowcount)

### Table.Buffer

Loads a table into memory. Stops later steps from being sent to the source.

```powerquery
Table.Buffer(table as table, optional options as nullable record) as table
```

**Example:**

```powerquery
Table.Buffer(T)
```

Returns a table, 3 rows: `[Item = "Tea", Qty = 2]`; `[Item = "Cake", Qty = 5]`; `[Item = "Tea", Qty = 1]`.

- **Options:** `BufferMode`.
- **Values:** [BufferMode.Type](enumerations.md#buffermodetype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-buffer)

### Table.ClearDown

Blanks out values that repeat the row above. The opposite of Table.FillDown.

```powerquery
Table.ClearDown(table as table, columns as list) as table
```

**Example:**

```powerquery
Table.ClearDown(#table({"Item"}, {{"Tea"}, {"Tea"}, {"Cake"}}), {"Item"})
```

Returns a table, 3 rows: `[Item = "Tea"]`; `[Item = null]`; `[Item = "Cake"]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-cleardown)

### Table.Column

One column as a list.

```powerquery
Table.Column(table as table, column as text) as list
```

**Example:**

```powerquery
Table.Column(T, "Item")
```

Result: `{"Tea", "Cake", "Tea"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-column)

### Table.ColumnCount

Number of columns.

```powerquery
Table.ColumnCount(table as table) as number
```

**Example:**

```powerquery
Table.ColumnCount(T)
```

Result: `2`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-columncount)

### Table.ColumnNames

List of column names.

```powerquery
Table.ColumnNames(table as table) as list
```

**Example:**

```powerquery
Table.ColumnNames(T)
```

Result: `{"Item", "Qty"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-columnnames)

### Table.ColumnsOfType

Names of columns with given types.

```powerquery
Table.ColumnsOfType(table as table, listOfTypes as list) as list
```

**Example:**

```powerquery
Table.ColumnsOfType(#table(type table [Item = text, Qty = number], {}), {type number})
```

Result: `{"Qty"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-columnsoftype)

### Table.Combine

Appends tables, matching columns by name.

```powerquery
Table.Combine(tables as list, optional columns as any) as table
```

**Example:**

```powerquery
Table.Combine({T, P})
```

Returns a table, 5 rows: `[Item = "Tea", Qty = 2, Price = null]`; `[Item = "Cake", Qty = 5, Price = null]`; `[Item = "Tea", Qty = 1, Price = null]`; `[Item = "Tea", Qty = null, Price = 3]`; `[Item = "Cake", Qty = null, Price = 4]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-combine)

### Table.CombineColumns

Merges columns into one with a combiner.

```powerquery
Table.CombineColumns(
    table as table,
    sourceColumns as list,
    combiner as function,
    column as text
) as table
```

**Example:**

```powerquery
Table.CombineColumns(Table.TransformColumnTypes(T, {{"Qty", type text}}), {"Item", "Qty"}, Combiner.CombineTextByDelimiter(" x "), "Order")
```

Returns a table, 3 rows: `[Order = "Tea x 2"]`; `[Order = "Cake x 5"]`; `[Order = "Tea x 1"]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-combinecolumns)

### Table.CombineColumnsToRecord

Merges columns into one column of records.

```powerquery
Table.CombineColumnsToRecord(
    table as table,
    newColumnName as text,
    sourceColumns as list,
    optional options as nullable record
) as table
```

**Example:**

```powerquery
Table.CombineColumnsToRecord(P, "Both", {"Item", "Price"})
```

Returns a table, 2 rows: `[Both = [Item = "Tea", Price = 3]]`; `[Both = [Item = "Cake", Price = 4]]`.

- **Options:** `DisplayNameColumn`, `TypeName`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-combinecolumnstorecord)

### Table.ConformToPageReader

For Microsoft's internal use only. [Page](https://learn.microsoft.com/en-us/powerquery-m/table-conformtopagereader)

### Table.Contains

True if a row is in the table.

```powerquery
Table.Contains(
    table as table,
    row as record,
    optional equationCriteria as any
) as logical
```

**Example:**

```powerquery
Table.Contains(T, [Item = "Cake"])
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-contains)

### Table.ContainsAll

True if every given row is in the table.

```powerquery
Table.ContainsAll(
    table as table,
    rows as list,
    optional equationCriteria as any
) as logical
```

**Example:**

```powerquery
Table.ContainsAll(T, {[Item = "Cake"], [Item = "Milk"]})
```

Result: `false`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-containsall)

### Table.ContainsAny

True if any given row is in the table.

```powerquery
Table.ContainsAny(
    table as table,
    rows as list,
    optional equationCriteria as any
) as logical
```

**Example:**

```powerquery
Table.ContainsAny(T, {[Item = "Cake"], [Item = "Milk"]})
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-containsany)

### Table.DemoteHeaders

Moves the column names into the first row.

```powerquery
Table.DemoteHeaders(table as table) as table
```

**Example:**

```powerquery
Table.DemoteHeaders(P)
```

Returns a table, 3 rows: `[Column1 = "Item", Column2 = "Price"]`; `[Column1 = "Tea", Column2 = 3]`; `[Column1 = "Cake", Column2 = 4]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-demoteheaders)

### Table.Distinct

Removes duplicate rows, by all or given columns.

```powerquery
Table.Distinct(table as table, optional equationCriteria as any) as table
```

**Example:**

```powerquery
Table.Distinct(T, {"Item"})
```

Returns a table, 2 rows: `[Item = "Tea", Qty = 2]`; `[Item = "Cake", Qty = 5]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-distinct)

### Table.DuplicateColumn

Copies a column.

```powerquery
Table.DuplicateColumn(
    table as table,
    columnName as text,
    newColumnName as text,
    optional columnType as nullable type
) as table
```

**Example:**

```powerquery
Table.DuplicateColumn(P, "Price", "Old price")
```

Returns a table, 2 rows: `[Item = "Tea", Price = 3, Old price = 3]`; `[Item = "Cake", Price = 4, Old price = 4]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-duplicatecolumn)

### Table.ExpandListColumn

Makes one row for each item in a column of lists.

```powerquery
Table.ExpandListColumn(table as table, column as text) as table
```

**Example:**

```powerquery
Table.ExpandListColumn(#table({"Item", "Size"}, {{"Tea", {"S", "L"}}}), "Size")
```

Returns a table, 2 rows: `[Item = "Tea", Size = "S"]`; `[Item = "Tea", Size = "L"]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-expandlistcolumn)

### Table.ExpandRecordColumn

Turns fields in a column of records into columns.

```powerquery
Table.ExpandRecordColumn(
    table as table,
    column as text,
    fieldNames as list,
    optional newColumnNames as nullable list
) as table
```

**Example:**

```powerquery
Table.ExpandRecordColumn(#table({"Item", "Info"}, {{"Tea", [Price = 3]}}), "Info", {"Price"})
```

Returns a table, 1 row: `[Item = "Tea", Price = 3]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-expandrecordcolumn)

### Table.ExpandTableColumn

Turns nested tables into columns and rows. The usual step after Table.NestedJoin.

```powerquery
Table.ExpandTableColumn(
    table as table,
    column as text,
    columnNames as list,
    optional newColumnNames as nullable list
) as table
```

**Example:**

```powerquery
Table.ExpandTableColumn(Table.NestedJoin(T, "Item", P, "Item", "Match"), "Match", {"Price"})
```

Returns a table, 3 rows: `[Item = "Tea", Qty = 2, Price = 3]`; `[Item = "Tea", Qty = 1, Price = 3]`; `[Item = "Cake", Qty = 5, Price = 4]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-expandtablecolumn)

### Table.FillDown

Fills nulls with the value above.

```powerquery
Table.FillDown(table as table, columns as list) as table
```

**Example:**

```powerquery
Table.FillDown(#table({"Item"}, {{"Tea"}, {null}, {"Cake"}}), {"Item"})
```

Returns a table, 3 rows: `[Item = "Tea"]`; `[Item = "Tea"]`; `[Item = "Cake"]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-filldown)

### Table.FillUp

Fills nulls with the value below.

```powerquery
Table.FillUp(table as table, columns as list) as table
```

**Example:**

```powerquery
Table.FillUp(#table({"Item"}, {{"Tea"}, {null}, {"Cake"}}), {"Item"})
```

Returns a table, 3 rows: `[Item = "Tea"]`; `[Item = "Cake"]`; `[Item = "Cake"]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-fillup)

### Table.FilterWithDataTable

For Microsoft's internal use only. [Page](https://learn.microsoft.com/en-us/powerquery-m/table-filterwithdatatable)

### Table.FindText

Rows containing given text.

```powerquery
Table.FindText(table as table, text as text) as table
```

**Example:**

```powerquery
Table.FindText(T, "Cake")
```

Returns a table, 1 row: `[Item = "Cake", Qty = 5]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-findtext)

### Table.First

First row, as a record.

```powerquery
Table.First(table as table, optional default as any) as any
```

**Example:**

```powerquery
Table.First(T)
```

Result: `[Item = "Tea", Qty = 2]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-first)

### Table.FirstN

First rows, by count or while a condition holds.

```powerquery
Table.FirstN(table as table, countOrCondition as any) as table
```

**Example:**

```powerquery
Table.FirstN(T, 2)
```

Returns a table, 2 rows: `[Item = "Tea", Qty = 2]`; `[Item = "Cake", Qty = 5]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-firstn)

### Table.FirstValue

First column of the first row.

```powerquery
Table.FirstValue(table as table, optional default as any) as any
```

**Example:**

```powerquery
Table.FirstValue(T)
```

Result: `"Tea"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-firstvalue)

### Table.FromColumns

Builds a table from lists of column values.

```powerquery
Table.FromColumns(lists as list, optional columns as any) as table
```

**Example:**

```powerquery
Table.FromColumns({{"Tea", "Cake"}, {2, 5}}, {"Item", "Qty"})
```

Returns a table, 2 rows: `[Item = "Tea", Qty = 2]`; `[Item = "Cake", Qty = 5]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-fromcolumns)

### Table.FromList

Builds a table from a list, splitting each item if wanted.

```powerquery
Table.FromList(
    list as list,
    optional splitter as nullable function,
    optional columns as any,
    optional default as any,
    optional extraValues as nullable number
) as table
```

**Example:**

```powerquery
Table.FromList({"Tea", "Cake"}, Splitter.SplitByNothing(), {"Item"})
```

Returns a table, 2 rows: `[Item = "Tea"]`; `[Item = "Cake"]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-fromlist)

### Table.FromPartitions

Builds a table from partitioned tables.

```powerquery
Table.FromPartitions(
    partitionColumn as text,
    partitions as list,
    optional partitionColumnType as nullable type
) as table
```

**Example:**

```powerquery
Table.FromPartitions("Year", {{2024, P}, {2025, P}})
```

Returns a table, 4 rows: `[Item = "Tea", Price = 3, Year = 2024]`; `[Item = "Cake", Price = 4, Year = 2024]`; `[Item = "Tea", Price = 3, Year = 2025]`; `[Item = "Cake", Price = 4, Year = 2025]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-frompartitions)

### Table.FromRecords

Builds a table from a list of records.

```powerquery
Table.FromRecords(
    records as list,
    optional columns as any,
    optional missingField as nullable number
) as table
```

**Example:**

```powerquery
Table.FromRecords({[Item = "Tea", Qty = 2], [Item = "Cake", Qty = 5]})
```

Returns a table, 2 rows: `[Item = "Tea", Qty = 2]`; `[Item = "Cake", Qty = 5]`.

- **Values:** [MissingField.Type](enumerations.md#missingfieldtype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-fromrecords)

### Table.FromRows

Builds a table from a list of rows. Used by Enter data.

```powerquery
Table.FromRows(rows as list, optional columns as any) as table
```

**Example:**

```powerquery
Table.FromRows({{"Tea", 2}, {"Cake", 5}}, {"Item", "Qty"})
```

Returns a table, 2 rows: `[Item = "Tea", Qty = 2]`; `[Item = "Cake", Qty = 5]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-fromrows)

### Table.FromValue

Builds a table from one value or a list.

```powerquery
Table.FromValue(value as any, optional options as nullable record) as table
```

**Example:**

```powerquery
Table.FromValue("Tea")
```

Returns a table, 1 row: `[Value = "Tea"]`.

- **Options:** `DefaultColumnName`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-fromvalue)

### Table.FuzzyGroup

Groups rows whose keys are spelled similarly.

```powerquery
Table.FuzzyGroup(
    table as table,
    key as any,
    aggregatedColumns as list,
    optional options as nullable record
) as table
```

**Example:**

```powerquery
Table.FuzzyGroup(#table(type table [City = text], {{"London"}, {"Londn"}, {"Paris"}}), "City", {"Rows", each Table.RowCount(_)}, [Threshold = 0.6])
```

Returns a table, 2 rows: `[City = "London", Rows = 2]`; `[City = "Paris", Rows = 1]`.

- **Options:** `Culture`, `IgnoreCase`, `IgnoreSpace`, `SimilarityColumnName`, `Threshold`, `TransformationTable`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-fuzzygroup)

### Table.FuzzyJoin

Joins two tables on similar, not exact, text.

```powerquery
Table.FuzzyJoin(
    table1 as table,
    key1 as any,
    table2 as table,
    key2 as any,
    optional joinKind as nullable number,
    optional joinOptions as nullable record
) as table
```

**Example:**

```powerquery
Table.FuzzyJoin(#table(type table [City = text], {{"Londn"}}), {"City"}, #table(type table [Name = text], {{"London"}, {"Paris"}}), {"Name"}, JoinKind.LeftOuter, [Threshold = 0.6])
```

Returns a table, 1 row: `[City = "Londn", Name = "London"]`.

- **Values:** [JoinKind.Type](enumerations.md#joinkindtype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-fuzzyjoin)

### Table.FuzzyNestedJoin

Like Table.FuzzyJoin, but puts matches in a nested column.

```powerquery
Table.FuzzyNestedJoin(
    table1 as table,
    key1 as any,
    table2 as table,
    key2 as any,
    newColumnName as text,
    optional joinKind as nullable number,
    optional joinOptions as nullable record
) as table
```

**Example:**

```powerquery
Table.ExpandTableColumn(Table.FuzzyNestedJoin(#table(type table [City = text], {{"Londn"}}), {"City"}, #table(type table [Name = text], {{"London"}, {"Paris"}}), {"Name"}, "Match", JoinKind.LeftOuter, [Threshold = 0.6]), "Match", {"Name"})
```

Returns a table, 1 row: `[City = "Londn", Name = "London"]`.

- **Values:** [JoinKind.Type](enumerations.md#joinkindtype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-fuzzynestedjoin)

### Table.Group

Groups rows and totals them.

```powerquery
Table.Group(
    table as table,
    key as any,
    aggregatedColumns as list,
    optional groupKind as nullable number,
    optional comparer as nullable function
) as table
```

**Example:**

```powerquery
Table.Group(T, {"Item"}, {{"Total", each List.Sum([Qty]), type number}})
```

Returns a table, 2 rows: `[Item = "Tea", Total = 3]`; `[Item = "Cake", Total = 5]`.

- **Values:** [GroupKind.Type](enumerations.md#groupkindtype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-group)

### Table.HasColumns

True if the table has the given columns.

```powerquery
Table.HasColumns(table as table, columns as any) as logical
```

**Example:**

```powerquery
Table.HasColumns(T, {"Item", "Price"})
```

Result: `false`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-hascolumns)

### Table.InsertRows

Inserts rows at a position.

```powerquery
Table.InsertRows(
    table as table,
    offset as number,
    rows as list
) as table
```

**Example:**

```powerquery
Table.InsertRows(P, 1, {[Item = "Milk", Price = 2]})
```

Returns a table, 3 rows: `[Item = "Tea", Price = 3]`; `[Item = "Milk", Price = 2]`; `[Item = "Cake", Price = 4]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-insertrows)

### Table.IsDistinct

True if there are no duplicate rows.

```powerquery
Table.IsDistinct(table as table, optional comparisonCriteria as any) as logical
```

**Example:**

```powerquery
Table.IsDistinct(T, {"Item"})
```

Result: `false`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-isdistinct)

### Table.IsEmpty

True if there are no rows.

```powerquery
Table.IsEmpty(table as table) as logical
```

**Example:**

```powerquery
Table.IsEmpty(T)
```

Result: `false`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-isempty)

### Table.Join

Joins two tables into one flat table. Table.NestedJoin is usually easier.

```powerquery
Table.Join(
    table1 as table,
    key1 as any,
    table2 as table,
    key2 as any,
    optional joinKind as nullable number,
    optional joinAlgorithm as nullable number,
    optional keyEqualityComparers as nullable list
) as table
```

**Example:**

```powerquery
Table.Join(T, "Item", Table.RenameColumns(P, {"Item", "Name"}), "Name", JoinKind.Inner)
```

Returns a table, 3 rows: `[Item = "Tea", Qty = 2, Name = "Tea", Price = 3]`; `[Item = "Tea", Qty = 1, Name = "Tea", Price = 3]`; `[Item = "Cake", Qty = 5, Name = "Cake", Price = 4]`.

- **Values:** [JoinKind.Type](enumerations.md#joinkindtype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-join)

### Table.Keys

Keys of a table.

```powerquery
Table.Keys(table as table) as list
```

**Example:**

```powerquery
Table.Keys(Table.AddKey(P, {"Item"}, true))
```

Result: `{[Columns = {"Item"}, Primary = true]}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-keys)

### Table.Last

Last row, as a record.

```powerquery
Table.Last(table as table, optional default as any) as any
```

**Example:**

```powerquery
Table.Last(T)
```

Result: `[Item = "Tea", Qty = 1]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-last)

### Table.LastN

Last rows, by count or while a condition holds.

```powerquery
Table.LastN(table as table, countOrCondition as any) as table
```

**Example:**

```powerquery
Table.LastN(T, 1)
```

Returns a table, 1 row: `[Item = "Tea", Qty = 1]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-lastn)

### Table.MatchesAllRows

True if every row meets a condition.

```powerquery
Table.MatchesAllRows(table as table, condition as function) as logical
```

**Example:**

```powerquery
Table.MatchesAllRows(T, each [Qty] > 0)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-matchesallrows)

### Table.MatchesAnyRows

True if any row meets a condition.

```powerquery
Table.MatchesAnyRows(table as table, condition as function) as logical
```

**Example:**

```powerquery
Table.MatchesAnyRows(T, each [Qty] > 4)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-matchesanyrows)

### Table.Max

Row with the largest value.

```powerquery
Table.Max(
    table as table,
    comparisonCriteria as any,
    optional default as any
) as any
```

**Example:**

```powerquery
Table.Max(T, "Qty")
```

Result: `[Item = "Cake", Qty = 5]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-max)

### Table.MaxN

Rows with the largest values.

```powerquery
Table.MaxN(
    table as table,
    comparisonCriteria as any,
    countOrCondition as any
) as table
```

**Example:**

```powerquery
Table.MaxN(T, "Qty", 2)
```

Returns a table, 2 rows: `[Item = "Cake", Qty = 5]`; `[Item = "Tea", Qty = 2]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-maxn)

### Table.Min

Row with the smallest value.

```powerquery
Table.Min(
    table as table,
    comparisonCriteria as any,
    optional default as any
) as any
```

**Example:**

```powerquery
Table.Min(T, "Qty")
```

Result: `[Item = "Tea", Qty = 1]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-min)

### Table.MinN

Rows with the smallest values.

```powerquery
Table.MinN(
    table as table,
    comparisonCriteria as any,
    countOrCondition as any
) as table
```

**Example:**

```powerquery
Table.MinN(T, "Qty", 2)
```

Returns a table, 2 rows: `[Item = "Tea", Qty = 1]`; `[Item = "Tea", Qty = 2]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-minn)

### Table.NestedJoin

Merges two tables, putting matches in a nested column. What Merge queries uses.

```powerquery
Table.NestedJoin(
    table1 as table,
    key1 as any,
    table2 as any,
    key2 as any,
    newColumnName as text,
    optional joinKind as nullable number,
    optional keyEqualityComparers as nullable list
) as table
```

**Example:**

```powerquery
Table.AddColumn(Table.NestedJoin(P, "Item", T, "Item", "Sold", JoinKind.LeftOuter), "Rows", each Table.RowCount([Sold]))[[Item], [Rows]]
```

Returns a table, 2 rows: `[Item = "Tea", Rows = 2]`; `[Item = "Cake", Rows = 1]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-nestedjoin)

### Table.Partition

Splits a table into several, using a number worked out from a column.

```powerquery
Table.Partition(
    table as table,
    column as text,
    groups as number,
    hash as function
) as list
```

**Example:**

```powerquery
List.Transform(Table.Partition(T, "Qty", 2, each _), Table.RowCount)
```

Result: `{1, 2}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-partition)

### Table.PartitionKey

Partition key of a table.

```powerquery
Table.PartitionKey(table as table) as nullable list
```

**Example:**

```powerquery
Table.PartitionKey(Table.ReplacePartitionKey(T, {"Item"}))
```

Result: `{"Item"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-partitionkey)

### Table.PartitionValues

How a table is partitioned.

```powerquery
Table.PartitionValues(table as table) as table
```

**Example:**

```powerquery
Table.PartitionValues(Table.FromPartitions("Year", {{2024, P}, {2025, P}}))
```

Returns a table, 2 rows: `[Year = 2024]`; `[Year = 2025]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-partitionvalues)

### Table.Pivot

Turns values in a column into new columns.

```powerquery
Table.Pivot(
    table as table,
    pivotValues as list,
    attributeColumn as text,
    valueColumn as text,
    optional aggregationFunction as nullable function
) as table
```

**Example:**

```powerquery
Table.Pivot(T, {"Tea", "Cake"}, "Item", "Qty", List.Sum)
```

Returns a table, 1 row: `[Tea = 3, Cake = 5]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-pivot)

### Table.PositionOf

Position of a row, or -1 if missing.

```powerquery
Table.PositionOf(
    table as table,
    row as record,
    optional occurrence as any,
    optional equationCriteria as any
) as any
```

**Example:**

```powerquery
Table.PositionOf(P, [Item = "Cake", Price = 4])
```

Result: `1`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-positionof)

### Table.PositionOfAny

Position of any of several rows, or -1 if none.

```powerquery
Table.PositionOfAny(
    table as table,
    rows as list,
    optional occurrence as nullable number,
    optional equationCriteria as any
) as any
```

**Example:**

```powerquery
Table.PositionOfAny(P, {[Item = "Milk", Price = 2], [Item = "Cake", Price = 4]})
```

Result: `1`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-positionofany)

### Table.PrefixColumns

Adds a prefix to every column name.

```powerquery
Table.PrefixColumns(table as table, prefix as text) as table
```

**Example:**

```powerquery
Table.PrefixColumns(P, "Shop")
```

Returns a table, 2 rows: `[Shop.Item = "Tea", Shop.Price = 3]`; `[Shop.Item = "Cake", Shop.Price = 4]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-prefixcolumns)

### Table.Profile

Statistics for each column, such as min, max and null count.

```powerquery
Table.Profile(table as table, optional additionalAggregates as nullable list) as table
```

**Example:**

```powerquery
Table.Profile(T)[[Column], [Min], [Max], [Count], [NullCount], [DistinctCount]]
```

Returns a table, 2 rows: `[Column = "Item", Min = "Cake", Max = "Tea", Count = 3, NullCount = 0, DistinctCount = 2]`; `[Column = "Qty", Min = 1, Max = 5, Count = 3, NullCount = 0, DistinctCount = 3]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-profile)

### Table.PromoteHeaders

Uses the first row as column names.

```powerquery
Table.PromoteHeaders(table as table, optional options as nullable record) as table
```

**Example:**

```powerquery
Table.PromoteHeaders(#table(2, {{"Item", "Qty"}, {"Tea", 2}}))
```

Returns a table, 1 row: `[Item = "Tea", Qty = 2]`.

- **Options:** `PromoteAllScalars`, `Culture`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-promoteheaders)

### Table.Range

Rows from a position.

```powerquery
Table.Range(
    table as table,
    offset as number,
    optional count as nullable number
) as table
```

**Example:**

```powerquery
Table.Range(T, 1, 1)
```

Returns a table, 1 row: `[Item = "Cake", Qty = 5]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-range)

### Table.RemoveColumns

Drops columns.

```powerquery
Table.RemoveColumns(
    table as table,
    columns as any,
    optional missingField as nullable number
) as table
```

**Example:**

```powerquery
Table.RemoveColumns(T, {"Qty"})
```

Returns a table, 3 rows: `[Item = "Tea"]`; `[Item = "Cake"]`; `[Item = "Tea"]`.

- **Values:** [MissingField.Type](enumerations.md#missingfieldtype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-removecolumns)

### Table.RemoveFirstN

Drops the first rows.

```powerquery
Table.RemoveFirstN(table as table, optional countOrCondition as any) as table
```

**Example:**

```powerquery
Table.RemoveFirstN(T, 2)
```

Returns a table, 1 row: `[Item = "Tea", Qty = 1]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-removefirstn)

### Table.RemoveLastN

Drops the last rows.

```powerquery
Table.RemoveLastN(table as table, optional countOrCondition as any) as table
```

**Example:**

```powerquery
Table.RemoveLastN(T, 2)
```

Returns a table, 1 row: `[Item = "Tea", Qty = 2]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-removelastn)

### Table.RemoveMatchingRows

Drops given rows.

```powerquery
Table.RemoveMatchingRows(
    table as table,
    rows as list,
    optional equationCriteria as any
) as table
```

**Example:**

```powerquery
Table.RemoveMatchingRows(T, {[Item = "Tea"]}, "Item")
```

Returns a table, 1 row: `[Item = "Cake", Qty = 5]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-removematchingrows)

### Table.RemoveRows

Drops rows from a position.

```powerquery
Table.RemoveRows(
    table as table,
    offset as number,
    optional count as nullable number
) as table
```

**Example:**

```powerquery
Table.RemoveRows(T, 0, 2)
```

Returns a table, 1 row: `[Item = "Tea", Qty = 1]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-removerows)

### Table.RemoveRowsWithErrors

Drops rows with errors, in all or given columns.

```powerquery
Table.RemoveRowsWithErrors(table as table, optional columns as nullable list) as table
```

**Example:**

```powerquery
Table.RemoveRowsWithErrors(#table({"Qty"}, {{1}, {Number.From("x")}}))
```

Returns a table, 1 row: `[Qty = 1]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-removerowswitherrors)

### Table.RenameColumns

Renames columns, using pairs of old and new names.

```powerquery
Table.RenameColumns(
    table as table,
    renames as list,
    optional missingField as nullable number
) as table
```

**Example:**

```powerquery
Table.RenameColumns(P, {{"Price", "Cost"}})
```

Returns a table, 2 rows: `[Item = "Tea", Cost = 3]`; `[Item = "Cake", Cost = 4]`.

- **Values:** [MissingField.Type](enumerations.md#missingfieldtype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-renamecolumns)

### Table.ReorderColumns

Changes the order of columns.

```powerquery
Table.ReorderColumns(
    table as table,
    columnOrder as list,
    optional missingField as nullable number
) as table
```

**Example:**

```powerquery
Table.ReorderColumns(P, {"Price", "Item"})
```

Returns a table, 2 rows: `[Price = 3, Item = "Tea"]`; `[Price = 4, Item = "Cake"]`.

- **Values:** [MissingField.Type](enumerations.md#missingfieldtype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-reordercolumns)

### Table.Repeat

Repeats the rows a number of times.

```powerquery
Table.Repeat(table as table, count as number) as table
```

**Example:**

```powerquery
Table.Repeat(P, 2)
```

Returns a table, 4 rows: `[Item = "Tea", Price = 3]`; `[Item = "Cake", Price = 4]`; `[Item = "Tea", Price = 3]`; `[Item = "Cake", Price = 4]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-repeat)

### Table.ReplaceErrorValues

Replaces errors with a value, column by column.

```powerquery
Table.ReplaceErrorValues(table as table, errorReplacement as list) as table
```

**Example:**

```powerquery
Table.ReplaceErrorValues(#table({"Qty"}, {{1}, {Number.From("x")}}), {{"Qty", 0}})
```

Returns a table, 2 rows: `[Qty = 1]`; `[Qty = 0]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-replaceerrorvalues)

### Table.ReplaceKeys

Replaces the keys of a table.

```powerquery
Table.ReplaceKeys(table as table, keys as list) as table
```

**Example:**

```powerquery
Table.Keys(Table.ReplaceKeys(P, {[Columns = {"Item"}, Primary = true]}))
```

Result: `{[Columns = {"Item"}, Primary = true]}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-replacekeys)

### Table.ReplaceMatchingRows

Replaces given rows with others.

```powerquery
Table.ReplaceMatchingRows(
    table as table,
    replacements as list,
    optional equationCriteria as any
) as table
```

**Example:**

```powerquery
Table.ReplaceMatchingRows(P, {{[Item = "Tea", Price = 3], [Item = "Tea", Price = 9]}})
```

Returns a table, 2 rows: `[Item = "Tea", Price = 9]`; `[Item = "Cake", Price = 4]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-replacematchingrows)

### Table.ReplacePartitionKey

Replaces the partition key of a table.

```powerquery
Table.ReplacePartitionKey(table as table, partitionKey as nullable list) as table
```

**Example:**

```powerquery
Table.PartitionKey(Table.ReplacePartitionKey(T, {"Item"}))
```

Result: `{"Item"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-replacepartitionkey)

### Table.ReplaceRelationshipIdentity

For Microsoft's internal use only. [Page](https://learn.microsoft.com/en-us/powerquery-m/table-replacerelationshipidentity)

### Table.ReplaceRows

Replaces rows from a position.

```powerquery
Table.ReplaceRows(
    table as table,
    offset as number,
    count as number,
    rows as list
) as table
```

**Example:**

```powerquery
Table.ReplaceRows(P, 0, 1, {[Item = "Milk", Price = 2]})
```

Returns a table, 2 rows: `[Item = "Milk", Price = 2]`; `[Item = "Cake", Price = 4]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-replacerows)

### Table.ReplaceValue

Replaces values in given columns. Needs a replacer function.

```powerquery
Table.ReplaceValue(
    table as table,
    oldValue as any,
    newValue as any,
    replacer as function,
    columnsToSearch as list
) as table
```

**Example:**

```powerquery
Table.ReplaceValue(T, "Tea", "Green tea", Replacer.ReplaceText, {"Item"})
```

Returns a table, 3 rows: `[Item = "Green tea", Qty = 2]`; `[Item = "Cake", Qty = 5]`; `[Item = "Green tea", Qty = 1]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-replacevalue)

### Table.ReverseRows

Reverses the row order.

```powerquery
Table.ReverseRows(table as table) as table
```

**Example:**

```powerquery
Table.ReverseRows(T)
```

Returns a table, 3 rows: `[Item = "Tea", Qty = 1]`; `[Item = "Cake", Qty = 5]`; `[Item = "Tea", Qty = 2]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-reverserows)

### Table.RowCount

Number of rows.

```powerquery
Table.RowCount(table as table) as number
```

**Example:**

```powerquery
Table.RowCount(T)
```

Result: `3`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-rowcount)

### Table.Schema

Table describing each column: name, type and so on.

```powerquery
Table.Schema(table as table) as table
```

**Example:**

```powerquery
Table.Schema(T)[[Name], [Kind]]
```

Returns a table, 2 rows: `[Name = "Item", Kind = "text"]`; `[Name = "Qty", Kind = "number"]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-schema)

### Table.SelectColumns

Keeps only the given columns.

```powerquery
Table.SelectColumns(
    table as table,
    columns as any,
    optional missingField as nullable number
) as table
```

**Example:**

```powerquery
Table.SelectColumns(T, {"Item", "Size"}, MissingField.UseNull)
```

Returns a table, 3 rows: `[Item = "Tea", Size = null]`; `[Item = "Cake", Size = null]`; `[Item = "Tea", Size = null]`.

- **Values:** [MissingField.Type](enumerations.md#missingfieldtype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-selectcolumns)

### Table.SelectRows

Keeps rows that meet a condition. The main filter step.

```powerquery
Table.SelectRows(table as table, condition as function) as table
```

**Example:**

```powerquery
Table.SelectRows(T, each [Qty] > 1 and [Item] = "Tea")
```

Returns a table, 1 row: `[Item = "Tea", Qty = 2]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-selectrows)

### Table.SelectRowsWithErrors

Keeps only rows with errors.

```powerquery
Table.SelectRowsWithErrors(table as table, optional columns as nullable list) as table
```

**Example:**

```powerquery
Table.RowCount(Table.SelectRowsWithErrors(#table({"Qty"}, {{1}, {Number.From("x")}})))
```

Result: `1`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-selectrowswitherrors)

### Table.SingleRow

The only row. Gives an error if there is more than one.

```powerquery
Table.SingleRow(table as table) as record
```

**Example:**

```powerquery
Table.SingleRow(Table.SelectRows(T, each [Item] = "Cake"))
```

Result: `[Item = "Cake", Qty = 5]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-singlerow)

### Table.Skip

Drops the first rows, by count or while a condition holds.

```powerquery
Table.Skip(table as table, optional countOrCondition as any) as table
```

**Example:**

```powerquery
Table.Skip(T, 2)
```

Returns a table, 1 row: `[Item = "Tea", Qty = 1]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-skip)

### Table.Sort

Sorts by one or more columns.

```powerquery
Table.Sort(table as table, comparisonCriteria as any) as table
```

**Example:**

```powerquery
Table.Sort(T, {{"Item", Order.Ascending}, {"Qty", Order.Descending}})
```

Returns a table, 3 rows: `[Item = "Cake", Qty = 5]`; `[Item = "Tea", Qty = 2]`; `[Item = "Tea", Qty = 1]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-sort)

### Table.Split

Splits a table into several with a set number of rows.

```powerquery
Table.Split(table as table, pageSize as number) as list
```

**Example:**

```powerquery
List.Transform(Table.Split(T, 2), Table.RowCount)
```

Result: `{2, 1}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-split)

### Table.SplitAt

Splits a table in two: the first rows and the rest.

```powerquery
Table.SplitAt(table as table, count as number) as list
```

**Example:**

```powerquery
List.Transform(Table.SplitAt(T, 1), Table.RowCount)
```

Result: `{1, 2}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-splitat)

### Table.SplitColumn

Splits a column into several. Needs a splitter function.

```powerquery
Table.SplitColumn(
    table as table,
    sourceColumn as text,
    splitter as function,
    optional columnNamesOrNumber as any,
    optional default as any,
    optional extraColumns as any
) as table
```

**Example:**

```powerquery
Table.SplitColumn(#table({"Code"}, {{"UK-01"}}), "Code", Splitter.SplitTextByDelimiter("-"), {"Country", "Number"})
```

Returns a table, 1 row: `[Country = "UK", Number = "01"]`.

- **Values:** [ExtraValues.Type](enumerations.md#extravaluestype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-splitcolumn)

### Table.StopFolding

Stops later steps from being sent to the source.

```powerquery
Table.StopFolding(table as table) as table
```

**Example:**

```powerquery
Table.StopFolding(P)
```

Returns a table, 2 rows: `[Item = "Tea", Price = 3]`; `[Item = "Cake", Price = 4]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-stopfolding)

### Table.ToColumns

List of columns, each a list.

```powerquery
Table.ToColumns(table as table) as list
```

**Example:**

```powerquery
Table.ToColumns(P)
```

Result: `{{"Tea", "Cake"}, {3, 4}}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-tocolumns)

### Table.ToList

Turns each row into one item by joining its values.

```powerquery
Table.ToList(table as table, optional combiner as nullable function) as list
```

**Example:**

```powerquery
Table.ToList(Table.TransformColumnTypes(P, {{"Price", type text}}), Combiner.CombineTextByDelimiter(": "))
```

Result: `{"Tea: 3", "Cake: 4"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-tolist)

### Table.ToRecords

List of rows, each a record.

```powerquery
Table.ToRecords(table as table) as list
```

**Example:**

```powerquery
Table.ToRecords(P)
```

Result: `{[Item = "Tea", Price = 3], [Item = "Cake", Price = 4]}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-torecords)

### Table.ToRows

List of rows, each a list.

```powerquery
Table.ToRows(table as table) as list
```

**Example:**

```powerquery
Table.ToRows(P)
```

Result: `{{"Tea", 3}, {"Cake", 4}}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-torows)

### Table.TransformColumnNames

Applies a function to every column name.

```powerquery
Table.TransformColumnNames(
    table as table,
    nameGenerator as function,
    optional options as nullable record
) as table
```

**Example:**

```powerquery
Table.TransformColumnNames(P, Text.Upper)
```

Returns a table, 2 rows: `[ITEM = "Tea", PRICE = 3]`; `[ITEM = "Cake", PRICE = 4]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-transformcolumnnames)

### Table.TransformColumns

Applies functions to values in given columns.

```powerquery
Table.TransformColumns(
    table as table,
    transformOperations as list,
    optional defaultTransformation as nullable function,
    optional missingField as nullable number
) as table
```

**Example:**

```powerquery
Table.TransformColumns(P, {{"Price", each _ * 2, type number}})
```

Returns a table, 2 rows: `[Item = "Tea", Price = 6]`; `[Item = "Cake", Price = 8]`.

- **Values:** [MissingField.Type](enumerations.md#missingfieldtype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-transformcolumns)

### Table.TransformColumnTypes

Sets column types, converting the values. Give the culture for dates and decimals.

```powerquery
Table.TransformColumnTypes(
    table as table,
    typeTransformations as list,
    optional culture as any
) as table
```

**Example:**

```powerquery
Table.TransformColumnTypes(#table({"Day"}, {{"31/03/2025"}}), {{"Day", type date}}, "en-GB")
```

Returns a table, 1 row: `[Day = 2025-03-31]`.

- **Values:** [MissingField.Type](enumerations.md#missingfieldtype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-transformcolumntypes)

### Table.TransformRows

Turns each row into something else, returned as a list.

```powerquery
Table.TransformRows(table as table, transform as function) as list
```

**Example:**

```powerquery
Table.TransformRows(P, each [Item] & "!")
```

Result: `{"Tea!", "Cake!"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-transformrows)

### Table.Transpose

Swaps rows and columns.

```powerquery
Table.Transpose(table as table, optional columns as any) as table
```

**Example:**

```powerquery
Table.Transpose(P)
```

Returns a table, 2 rows: `[Column1 = "Tea", Column2 = "Cake"]`; `[Column1 = 3, Column2 = 4]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-transpose)

### Table.Unpivot

Turns given columns into name and value rows.

```powerquery
Table.Unpivot(
    table as table,
    pivotColumns as list,
    attributeColumn as text,
    valueColumn as text
) as table
```

**Example:**

```powerquery
Table.Unpivot(#table({"Item", "Jan", "Feb"}, {{"Tea", 1, 2}}), {"Jan", "Feb"}, "Month", "Qty")
```

Returns a table, 2 rows: `[Item = "Tea", Month = "Jan", Qty = 1]`; `[Item = "Tea", Month = "Feb", Qty = 2]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-unpivot)

### Table.UnpivotOtherColumns

Turns all columns except the given ones into rows. Safer when new columns may appear.

```powerquery
Table.UnpivotOtherColumns(
    table as table,
    pivotColumns as list,
    attributeColumn as text,
    valueColumn as text
) as table
```

**Example:**

```powerquery
Table.UnpivotOtherColumns(#table({"Item", "Jan", "Feb"}, {{"Tea", 1, 2}}), {"Item"}, "Month", "Qty")
```

Returns a table, 2 rows: `[Item = "Tea", Month = "Jan", Qty = 1]`; `[Item = "Tea", Month = "Feb", Qty = 2]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-unpivotothercolumns)

### Table.View

Wraps a table with your own handlers. For connector authors.

```powerquery
Table.View(table as nullable table, handlers as record) as table
```

**Example:**

```powerquery
Table.View(null, [GetType = () => type table [Item = text], GetRows = () => #table({"Item"}, {{"Tea"}})])
```

Returns a table, 1 row: `[Item = "Tea"]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-view)

### Table.ViewError

Error for Table.View that doesn't fall back to default behaviour.

```powerquery
Table.ViewError(errorRecord as record) as record
```

**Example:**

```powerquery
(try error Table.ViewError([Reason = "X", Message = "Can't fold", Detail = null]))[Error][Message]
```

Result: `"Can't fold"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-viewerror)

### Table.ViewFunction

Function that a Table.View can handle itself.

```powerquery
Table.ViewFunction(function as function) as function
```

**Example:**

```powerquery
Table.ViewFunction(Text.Upper)("tea")
```

Result: `"TEA"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/table-viewfunction)

### Table.WithErrorContext

For Microsoft's internal use only. [Page](https://learn.microsoft.com/en-us/powerquery-m/table-witherrorcontext)

### Tables.GetRelationships

Relationships between a set of tables.

```powerquery
Tables.GetRelationships(tables as table, optional dataColumn as nullable text) as table
```

- [Page](https://learn.microsoft.com/en-us/powerquery-m/tables-getrelationships)

### #table

Writes a small table directly from columns and rows.

```powerquery
#table(columns as any, rows as any) as any
```

**Example:**

```powerquery
#table(type table [Item = text, Qty = number], {{"Tea", 2}})
```

Returns a table, 1 row: `[Item = "Tea", Qty = 2]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/sharptable)
