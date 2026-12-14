# Power Query: logical functions

`optional` means you can leave the argument out. `nullable` means it can be null.

### Logical.From

Turns a value into true or false.

```powerquery
Logical.From(value as any) as nullable logical
```

**Example:**

```powerquery
Logical.From(1)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/logical-from)

### Logical.FromText

Reads the text "true" or "false".

```powerquery
Logical.FromText(text as nullable text) as nullable logical
```

**Example:**

```powerquery
Logical.FromText("true")
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/logical-fromtext)

### Logical.ToText

Writes true or false as text.

```powerquery
Logical.ToText(logicalValue as nullable logical) as nullable text
```

**Example:**

```powerquery
Logical.ToText(true)
```

Result: `"true"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/logical-totext)
