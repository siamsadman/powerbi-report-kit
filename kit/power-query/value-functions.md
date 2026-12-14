# Power Query: value functions

`optional` means you can leave the argument out. `nullable` means it can be null.

### Action.WithErrorContext

For Microsoft's internal use only. [Page](https://learn.microsoft.com/en-us/powerquery-m/action-witherrorcontext)

### DirectQueryCapabilities.From

For Microsoft's internal use only. [Page](https://learn.microsoft.com/en-us/powerquery-m/directquerycapabilities-from)

### Embedded.Value

For Microsoft's internal use only. [Page](https://learn.microsoft.com/en-us/powerquery-m/embedded-value)

### Excel.ShapeTable

For Microsoft's internal use only. [Page](https://learn.microsoft.com/en-us/powerquery-m/excel-shapetable)

### Graph.Nodes

For Microsoft's internal use only. [Page](https://learn.microsoft.com/en-us/powerquery-m/graph-nodes)

### Module.Versions

Versions of the current module and what it uses.

```powerquery
Module.Versions() as record
```

**Example:**

```powerquery
Record.FieldNames(Module.Versions())
```

Result: `{"Core"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/module-versions)

### Progress.DataSourceProgress

For Microsoft's internal use only. [Page](https://learn.microsoft.com/en-us/powerquery-m/progress-datasourceprogress)

### SqlExpression.SchemaFrom

For Microsoft's internal use only. [Page](https://learn.microsoft.com/en-us/powerquery-m/sqlexpression-schemafrom)

### SqlExpression.ToExpression

Turns SQL into M code. Microsoft marks it as internal.

```powerquery
SqlExpression.ToExpression(sql as text, environment as record) as text
```

**Example:**

```powerquery
SqlExpression.ToExpression("select Item from T", [T = T])
```

Result: `"(environment) => Table.RenameColumns(let t1083 = Table.PrefixColumns(environment[T], "T"), t1086 = Table.SelectColumns(t1083, {"T.Item"}) in t1086, {{"T.Item", "Item"}})"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/sqlexpression-toexpression)

### Value.Add

Adds two values, with optional precision.

```powerquery
Value.Add(
    value1 as any,
    value2 as any,
    optional precision as nullable number
) as any
```

**Example:**

```powerquery
Value.Add(0.1, 0.2, Precision.Decimal)
```

Result: `0.3`.

- **Values:** [Precision.Type](enumerations.md#precisiontype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/value-add)

### Value.Alternates

Lists other ways to run a query inside a query plan. For connector authors.

```powerquery
Value.Alternates(alternates as list) as any
```

- [Page](https://learn.microsoft.com/en-us/powerquery-m/value-alternates)

### Value.As

Returns a value if it fits a type, else gives an error. Like the as keyword.

```powerquery
Value.As(value as any, type as type) as any
```

**Example:**

```powerquery
Value.As(5, type number)
```

Result: `5`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/value-as)

### Value.Compare

-1, 0 or 1 for smaller, equal or larger.

```powerquery
Value.Compare(
    value1 as any,
    value2 as any,
    optional precision as nullable number
) as number
```

**Example:**

```powerquery
Value.Compare(1, 2)
```

Result: `-1`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/value-compare)

### Value.Divide

Divides two values, with optional precision.

```powerquery
Value.Divide(
    value1 as any,
    value2 as any,
    optional precision as nullable number
) as any
```

**Example:**

```powerquery
Value.Divide(10, 4)
```

Result: `2.5`.

- **Values:** [Precision.Type](enumerations.md#precisiontype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/value-divide)

### Value.Equals

True if two values are equal.

```powerquery
Value.Equals(
    value1 as any,
    value2 as any,
    optional precision as nullable number
) as logical
```

**Example:**

```powerquery
Value.Equals(1, 1)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/value-equals)

### Value.Expression

Syntax tree of a value. For connector authors.

```powerquery
Value.Expression(value as any) as nullable record
```

**Example:**

```powerquery
Value.Expression(Value.Optimize(5))
```

Result: `[Kind = "Constant", Value = 5]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/value-expression)

### Value.Firewall

For Microsoft's internal use only. [Page](https://learn.microsoft.com/en-us/powerquery-m/value-firewall)

### Value.FromText

Reads text and picks a fitting type.

```powerquery
Value.FromText(text as any, optional culture as nullable text) as any
```

**Example:**

```powerquery
Value.FromText("12.5", "en-US") + 1
```

Result: `13.5`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/value-fromtext)

### Value.Is

True if a value fits a type. Like the is keyword.

```powerquery
Value.Is(value as any, type as type) as logical
```

**Example:**

```powerquery
Value.Is("Tea", type text)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/value-is)

### Value.Lineage

For Microsoft's internal use only. [Page](https://learn.microsoft.com/en-us/powerquery-m/value-lineage)

### Value.Metadata

Metadata attached to a value.

```powerquery
Value.Metadata(value as any) as any
```

**Example:**

```powerquery
Value.Metadata("Tea" meta [Source = "Shop"])
```

Result: `[Source = "Shop"]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/value-metadata)

### Value.Multiply

Multiplies two values, with optional precision.

```powerquery
Value.Multiply(
    value1 as any,
    value2 as any,
    optional precision as nullable number
) as any
```

**Example:**

```powerquery
Value.Multiply(3, 4)
```

Result: `12`.

- **Values:** [Precision.Type](enumerations.md#precisiontype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/value-multiply)

### Value.NativeQuery

Runs your own SQL (or other query) against a source. Can let later steps fold with EnableFolding.

```powerquery
Value.NativeQuery(
    target as any,
    query as text,
    optional parameters as any,
    optional options as nullable record
) as any
```

**Example:**

```powerquery
Value.NativeQuery(Sql.Database("myserver", "Shop"), "select * from Sales where Year = @y", [y = 2025], [EnableFolding = true])
```

Syntax checked, not run.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/value-nativequery)

### Value.NullableEquals

Like Value.Equals, but null if either side is null.

```powerquery
Value.NullableEquals(
    value1 as any,
    value2 as any,
    optional precision as nullable number
) as nullable logical
```

**Example:**

```powerquery
Value.NullableEquals(1, null)
```

Result: `null`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/value-nullableequals)

### Value.Optimize

Asks for an optimised query plan inside Value.Expression. For connector authors.

```powerquery
Value.Optimize(value as any) as any
```

**Example:**

```powerquery
Value.Optimize(5)
```

Result: `5`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/value-optimize)

### Value.RemoveMetadata

Removes metadata from a value.

```powerquery
Value.RemoveMetadata(value as any, optional metaValue as any) as any
```

**Example:**

```powerquery
Value.Metadata(Value.RemoveMetadata("Tea" meta [Source = "Shop"]))
```

Result: `[]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/value-removemetadata)

### Value.ReplaceMetadata

Replaces a value's metadata.

```powerquery
Value.ReplaceMetadata(value as any, metaValue as any) as any
```

**Example:**

```powerquery
Value.Metadata(Value.ReplaceMetadata("Tea", [Source = "Shop"]))
```

Result: `[Source = "Shop"]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/value-replacemetadata)

### Value.ReplaceType

Changes a value's type label without converting the value.

```powerquery
Value.ReplaceType(value as any, type as type) as any
```

**Example:**

```powerquery
Table.ColumnsOfType(Value.ReplaceType(T, type table [Item = text, Qty = number]), {type number})
```

Result: `{"Qty"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/value-replacetype)

### Value.Subtract

Subtracts two values, with optional precision.

```powerquery
Value.Subtract(
    value1 as any,
    value2 as any,
    optional precision as nullable number
) as any
```

**Example:**

```powerquery
Value.Subtract(5, 3)
```

Result: `2`.

- **Values:** [Precision.Type](enumerations.md#precisiontype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/value-subtract)

### Value.Traits

For Microsoft's internal use only. [Page](https://learn.microsoft.com/en-us/powerquery-m/value-traits)

### Value.Type

Type of a value.

```powerquery
Value.Type(value as any) as type
```

**Example:**

```powerquery
Value.Type(5)
```

Result: `type number`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/value-type)

### Value.VersionIdentity

Version ID of a value, if it has one.

```powerquery
Value.VersionIdentity(value as any) as any
```

**Example:**

```powerquery
Value.VersionIdentity(5)
```

Result: `null`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/value-versionidentity)

### Value.Versions

Table of available versions of a value.

```powerquery
Value.Versions(value as any) as table
```

- [Page](https://learn.microsoft.com/en-us/powerquery-m/value-versions)

### Value.ViewError

For Microsoft's internal use only. [Page](https://learn.microsoft.com/en-us/powerquery-m/value-viewerror)

### Value.ViewFunction

For Microsoft's internal use only. [Page](https://learn.microsoft.com/en-us/powerquery-m/value-viewfunction)

### Variable.Value

Value of a variable set by the host program.

```powerquery
Variable.Value(identifier as text) as any
```

- [Page](https://learn.microsoft.com/en-us/powerquery-m/variable-value)

### Variable.ValueOrDefault

Value of a variable set by the host program, or a default.

```powerquery
Variable.ValueOrDefault(identifier as text, optional defaultValue as any) as any
```

**Example:**

```powerquery
Variable.ValueOrDefault("Region", "None")
```

Result: `"None"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/variable-valueordefault)
