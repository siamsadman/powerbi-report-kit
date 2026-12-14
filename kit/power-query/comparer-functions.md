# Power Query: comparer functions

`optional` means you can leave the argument out. `nullable` means it can be null.

### Comparer.Equals

Tests whether two values are equal under a given comparer.

```powerquery
Comparer.Equals(
    comparer as function,
    x as any,
    y as any
) as logical
```

**Example:**

```powerquery
Comparer.Equals(Comparer.OrdinalIgnoreCase, "TEA", "tea")
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/comparer-equals)

### Comparer.FromCulture

Makes a comparer for a language, with or without case.

```powerquery
Comparer.FromCulture(culture as text, optional ignoreCase as nullable logical) as function
```

**Example:**

```powerquery
Comparer.FromCulture("en-US", true)("TEA", "tea")
```

Result: `0`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/comparer-fromculture)

### Comparer.Ordinal

Exact, case-sensitive comparison.

```powerquery
Comparer.Ordinal(x as any, y as any) as number
```

**Example:**

```powerquery
Comparer.Ordinal("a", "b")
```

Result: `-1`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/comparer-ordinal)

### Comparer.OrdinalIgnoreCase

Comparison that ignores case. Use it to make a search or merge ignore case.

```powerquery
Comparer.OrdinalIgnoreCase(x as any, y as any) as number
```

**Example:**

```powerquery
Text.Contains("Green TEA", "tea", Comparer.OrdinalIgnoreCase)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/comparer-ordinalignorecase)
