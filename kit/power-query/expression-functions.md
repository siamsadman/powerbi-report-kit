# Power Query: expression functions

`optional` means you can leave the argument out. `nullable` means it can be null.

### Expression.Constant

M source text for a constant.

```powerquery
Expression.Constant(value as any) as text
```

**Example:**

```powerquery
Expression.Constant("Tea")
```

Result: `""Tea""`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/expression-constant)

### Expression.Evaluate

Runs text as M code. Don't use it on text you don't trust.

```powerquery
Expression.Evaluate(document as text, optional environment as nullable record) as any
```

**Example:**

```powerquery
Expression.Evaluate("1 + x", [x = 2])
```

Result: `3`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/expression-evaluate)

### Expression.Identifier

M source text for a name, quoted if needed.

```powerquery
Expression.Identifier(name as text) as text
```

**Example:**

```powerquery
Expression.Identifier("Order Date")
```

Result: `"#"Order Date""`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/expression-identifier)
