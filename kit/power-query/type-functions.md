# Power Query: type functions

`optional` means you can leave the argument out. `nullable` means it can be null.

### Type.AddTableKey

Adds a key to a table type.

```powerquery
Type.AddTableKey(
    table as type,
    columns as list,
    isPrimary as logical
) as type
```

**Example:**

```powerquery
Type.TableKeys(Type.AddTableKey(type table [ID = number], {"ID"}, true))
```

Result: `{[Columns = {"ID"}, Primary = true]}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/type-addtablekey)

### Type.ClosedRecord

Record type that doesn't allow extra fields.

```powerquery
Type.ClosedRecord(type as type) as type
```

**Example:**

```powerquery
Type.IsOpenRecord(Type.ClosedRecord(type [Item = text, ...]))
```

Result: `false`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/type-closedrecord)

### Type.Facets

Details of a type, such as length and precision.

```powerquery
Type.Facets(type as type) as record
```

**Example:**

```powerquery
Type.Facets(Type.ReplaceFacets(type text, [MaxLength = 10]))[MaxLength]
```

Result: `10`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/type-facets)

### Type.ForFunction

Builds a function type.

```powerquery
Type.ForFunction(signature as record, min as number) as type
```

**Example:**

```powerquery
Type.FunctionParameters(Type.ForFunction([ReturnType = type number, Parameters = [x = type number]], 1))
```

Result: `[x = type number]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/type-forfunction)

### Type.ForRecord

Builds a record type.

```powerquery
Type.ForRecord(fields as record, open as logical) as type
```

**Example:**

```powerquery
Type.RecordFields(Type.ForRecord([Item = [Type = type text, Optional = false]], false))
```

Result: `[Item = [Type = type text, Optional = false]]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/type-forrecord)

### Type.FunctionParameters

Parameters of a function type.

```powerquery
Type.FunctionParameters(type as type) as record
```

**Example:**

```powerquery
Type.FunctionParameters(type function (x as number, optional y as text) as any)
```

Result: `[x = type number, y = type nullable text]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/type-functionparameters)

### Type.FunctionRequiredParameters

Number of required parameters of a function type.

```powerquery
Type.FunctionRequiredParameters(type as type) as number
```

**Example:**

```powerquery
Type.FunctionRequiredParameters(type function (x as number, optional y as text) as any)
```

Result: `1`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/type-functionrequiredparameters)

### Type.FunctionReturn

Return type of a function type.

```powerquery
Type.FunctionReturn(type as type) as type
```

**Example:**

```powerquery
Type.FunctionReturn(type function (x as number) as text)
```

Result: `type text`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/type-functionreturn)

### Type.Is

True if one type always fits another.

```powerquery
Type.Is(type1 as type, type2 as type) as logical
```

**Example:**

```powerquery
Type.Is(type number, type nullable number)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/type-is)

### Type.IsNullable

True if a type allows null.

```powerquery
Type.IsNullable(type as type) as logical
```

**Example:**

```powerquery
Type.IsNullable(type nullable text)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/type-isnullable)

### Type.IsOpenRecord

True if a record type allows extra fields.

```powerquery
Type.IsOpenRecord(type as type) as logical
```

**Example:**

```powerquery
Type.IsOpenRecord(type [Item = text, ...])
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/type-isopenrecord)

### Type.ListItem

Item type of a list type.

```powerquery
Type.ListItem(type as type) as type
```

**Example:**

```powerquery
Type.ListItem(type {number})
```

Result: `type number`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/type-listitem)

### Type.NonNullable

Same type without null.

```powerquery
Type.NonNullable(type as type) as type
```

**Example:**

```powerquery
Type.NonNullable(type nullable text)
```

Result: `type text`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/type-nonnullable)

### Type.OpenRecord

Record type that allows extra fields.

```powerquery
Type.OpenRecord(type as type) as type
```

**Example:**

```powerquery
Type.IsOpenRecord(Type.OpenRecord(type [Item = text]))
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/type-openrecord)

### Type.RecordFields

Fields of a record type.

```powerquery
Type.RecordFields(type as type) as record
```

**Example:**

```powerquery
Type.RecordFields(type [Item = text, optional Qty = number])
```

Result: `[Item = [Type = type text, Optional = false], Qty = [Type = type number, Optional = true]]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/type-recordfields)

### Type.ReplaceFacets

Replaces the details of a type.

```powerquery
Type.ReplaceFacets(type as type, facets as record) as type
```

**Example:**

```powerquery
Type.Facets(Type.ReplaceFacets(type number, [NumericPrecisionBase = 10, NumericPrecision = 10, NumericScale = 2]))[NumericScale]
```

Result: `2`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/type-replacefacets)

### Type.ReplaceTableKeys

Replaces the keys of a table type.

```powerquery
Type.ReplaceTableKeys(tableType as type, keys as list) as type
```

**Example:**

```powerquery
Type.TableKeys(Type.ReplaceTableKeys(type table [ID = number], {[Columns = {"ID"}, Primary = true]}))
```

Result: `{[Columns = {"ID"}, Primary = true]}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/type-replacetablekeys)

### Type.ReplaceTablePartitionKey

Replaces the partition key of a table type.

```powerquery
Type.ReplaceTablePartitionKey(tableType as type, partitionKey as nullable list) as type
```

**Example:**

```powerquery
Type.TablePartitionKey(Type.ReplaceTablePartitionKey(type table [ID = number], {"ID"}))
```

Result: `{"ID"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/type-replacetablepartitionkey)

### Type.TableColumn

Type of one column of a table type.

```powerquery
Type.TableColumn(tableType as type, column as text) as type
```

**Example:**

```powerquery
Type.TableColumn(type table [Item = text, Qty = number], "Qty")
```

Result: `type number`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/type-tablecolumn)

### Type.TableKeys

Keys of a table type.

```powerquery
Type.TableKeys(tableType as type) as list
```

**Example:**

```powerquery
Type.TableKeys(type table [ID = number])
```

Result: `{}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/type-tablekeys)

### Type.TablePartitionKey

Partition key of a table type.

```powerquery
Type.TablePartitionKey(tableType as type) as nullable list
```

**Example:**

```powerquery
Type.TablePartitionKey(type table [ID = number])
```

Result: `null`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/type-tablepartitionkey)

### Type.TableRow

Row type of a table type.

```powerquery
Type.TableRow(table as type) as type
```

**Example:**

```powerquery
Type.RecordFields(Type.TableRow(type table [Item = text]))
```

Result: `[Item = [Type = type text, Optional = false]]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/type-tablerow)

### Type.TableSchema

Table describing the columns of a table type.

```powerquery
Type.TableSchema(tableType as type) as table
```

**Example:**

```powerquery
Table.SelectColumns(Type.TableSchema(type table [Item = text, Qty = number]), {"Name", "Kind"})
```

Returns a table, 2 rows: `[Name = "Item", Kind = "text"]`; `[Name = "Qty", Kind = "number"]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/type-tableschema)

### Type.Union

Type that covers several types.

```powerquery
Type.Union(types as list) as type
```

**Example:**

```powerquery
Type.Union({type number, type text})
```

Result: `type any`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/type-union)
