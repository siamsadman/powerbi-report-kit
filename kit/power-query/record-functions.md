# Power Query: record functions

`optional` means you can leave the argument out. `nullable` means it can be null.

### Geography.FromWellKnownText

Reads a geographic WKT text into a record.

```powerquery
Geography.FromWellKnownText(input as nullable text) as nullable record
```

**Example:**

```powerquery
Geography.FromWellKnownText("POINT(-0.12 51.5)")
```

Result: `[Kind = "POINT", Longitude = -0.12, Latitude = 51.5]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/geography-fromwellknowntext)

### Geography.ToWellKnownText

Writes a geographic point as WKT text.

```powerquery
Geography.ToWellKnownText(input as nullable record, optional omitSRID as nullable logical) as nullable text
```

**Example:**

```powerquery
Geography.ToWellKnownText(GeographyPoint.From(-0.12, 51.5), true)
```

Result: `"POINT(-0.12 51.5)"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/geography-towellknowntext)

### GeographyPoint.From

Makes a geographic point from longitude and latitude.

```powerquery
GeographyPoint.From(
    longitude as number,
    latitude as number,
    optional z as nullable number,
    optional m as nullable number,
    optional srid as nullable number
) as record
```

**Example:**

```powerquery
GeographyPoint.From(-0.12, 51.5)
```

Result: `[Kind = "POINT", Longitude = -0.12, Latitude = 51.5]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/geographypoint-from)

### Geometry.FromWellKnownText

Reads a geometric WKT text into a record.

```powerquery
Geometry.FromWellKnownText(input as nullable text) as nullable record
```

**Example:**

```powerquery
Geometry.FromWellKnownText("POINT(3 4)")
```

Result: `[Kind = "POINT", X = 3, Y = 4]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/geometry-fromwellknowntext)

### Geometry.ToWellKnownText

Writes a geometric point as WKT text.

```powerquery
Geometry.ToWellKnownText(input as nullable record, optional omitSRID as nullable logical) as nullable text
```

**Example:**

```powerquery
Geometry.ToWellKnownText(GeometryPoint.From(3, 4), true)
```

Result: `"POINT(3 4)"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/geometry-towellknowntext)

### GeometryPoint.From

Makes a geometric point from X and Y.

```powerquery
GeometryPoint.From(
    x as number,
    y as number,
    optional z as nullable number,
    optional m as nullable number,
    optional srid as nullable number
) as record
```

**Example:**

```powerquery
GeometryPoint.From(3, 4)
```

Result: `[Kind = "POINT", X = 3, Y = 4]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/geometrypoint-from)

### Record.AddField

Adds a field.

```powerquery
Record.AddField(
    record as record,
    fieldName as text,
    value as any,
    optional delayed as nullable logical
) as record
```

**Example:**

```powerquery
Record.AddField([Item = "Tea"], "Qty", 2)
```

Result: `[Item = "Tea", Qty = 2]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/record-addfield)

### Record.Combine

Joins several records into one.

```powerquery
Record.Combine(records as list) as record
```

**Example:**

```powerquery
Record.Combine({[Item = "Tea"], [Qty = 2]})
```

Result: `[Item = "Tea", Qty = 2]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/record-combine)

### Record.Field

Value of a field, by name. Gives an error if missing.

```powerquery
Record.Field(record as record, field as text) as any
```

**Example:**

```powerquery
Record.Field([Item = "Tea"], "Item")
```

Result: `"Tea"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/record-field)

### Record.FieldCount

Number of fields.

```powerquery
Record.FieldCount(record as record) as number
```

**Example:**

```powerquery
Record.FieldCount([Item = "Tea", Qty = 2])
```

Result: `2`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/record-fieldcount)

### Record.FieldNames

List of field names.

```powerquery
Record.FieldNames(record as record) as list
```

**Example:**

```powerquery
Record.FieldNames([Item = "Tea", Qty = 2])
```

Result: `{"Item", "Qty"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/record-fieldnames)

### Record.FieldOrDefault

Value of a field, or a default if missing.

```powerquery
Record.FieldOrDefault(
    record as nullable record,
    field as text,
    optional defaultValue as any
) as any
```

**Example:**

```powerquery
Record.FieldOrDefault([Item = "Tea"], "Qty", 0)
```

Result: `0`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/record-fieldordefault)

### Record.FieldValues

List of field values.

```powerquery
Record.FieldValues(record as record) as list
```

**Example:**

```powerquery
Record.FieldValues([Item = "Tea", Qty = 2])
```

Result: `{"Tea", 2}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/record-fieldvalues)

### Record.FromList

Builds a record from values and field names.

```powerquery
Record.FromList(list as list, fields as any) as record
```

**Example:**

```powerquery
Record.FromList({"Tea", 2}, {"Item", "Qty"})
```

Result: `[Item = "Tea", Qty = 2]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/record-fromlist)

### Record.FromTable

Builds a record from a table with Name and Value columns.

```powerquery
Record.FromTable(table as table) as record
```

**Example:**

```powerquery
Record.FromTable(#table({"Name", "Value"}, {{"Item", "Tea"}, {"Qty", 2}}))
```

Result: `[Item = "Tea", Qty = 2]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/record-fromtable)

### Record.HasFields

True if a record has the given fields.

```powerquery
Record.HasFields(record as record, fields as any) as logical
```

**Example:**

```powerquery
Record.HasFields([Item = "Tea"], {"Item", "Qty"})
```

Result: `false`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/record-hasfields)

### Record.RemoveFields

Drops fields.

```powerquery
Record.RemoveFields(
    record as record,
    fields as any,
    optional missingField as nullable number
) as record
```

**Example:**

```powerquery
Record.RemoveFields([Item = "Tea", Qty = 2], "Qty")
```

Result: `[Item = "Tea"]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/record-removefields)

### Record.RenameFields

Renames fields.

```powerquery
Record.RenameFields(
    record as record,
    renames as list,
    optional missingField as nullable number
) as record
```

**Example:**

```powerquery
Record.RenameFields([Item = "Tea"], {"Item", "Product"})
```

Result: `[Product = "Tea"]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/record-renamefields)

### Record.ReorderFields

Changes the order of fields.

```powerquery
Record.ReorderFields(
    record as record,
    fieldOrder as list,
    optional missingField as nullable number
) as record
```

**Example:**

```powerquery
Record.ReorderFields([Item = "Tea", Qty = 2], {"Qty", "Item"})
```

Result: `[Qty = 2, Item = "Tea"]`.

- **Values:** [MissingField.Type](enumerations.md#missingfieldtype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/record-reorderfields)

### Record.SelectFields

Keeps only the given fields.

```powerquery
Record.SelectFields(
    record as record,
    fields as any,
    optional missingField as nullable number
) as record
```

**Example:**

```powerquery
Record.SelectFields([Item = "Tea", Qty = 2], {"Item"})
```

Result: `[Item = "Tea"]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/record-selectfields)

### Record.ToList

Field values as a list.

```powerquery
Record.ToList(record as record) as list
```

**Example:**

```powerquery
Record.ToList([Item = "Tea", Qty = 2])
```

Result: `{"Tea", 2}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/record-tolist)

### Record.ToTable

Turns a record into a table with Name and Value columns.

```powerquery
Record.ToTable(record as record) as table
```

**Example:**

```powerquery
Record.ToTable([Item = "Tea", Qty = 2])
```

Returns a table, 2 rows: `[Name = "Item", Value = "Tea"]`; `[Name = "Qty", Value = 2]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/record-totable)

### Record.TransformFields

Applies a function to given fields.

```powerquery
Record.TransformFields(
    record as record,
    transformOperations as list,
    optional missingField as nullable number
) as record
```

**Example:**

```powerquery
Record.TransformFields([Item = "Tea", Qty = "2"], {"Qty", Number.From})
```

Result: `[Item = "Tea", Qty = 2]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/record-transformfields)
