# Power Query: replacer functions

`optional` means you can leave the argument out. `nullable` means it can be null.

### Replacer.ReplaceText

Replaces part of a text. Pass it to Table.ReplaceValue.

```powerquery
Replacer.ReplaceText(
    text as nullable text,
    old as text,
    new as text
) as nullable text
```

**Example:**

```powerquery
Replacer.ReplaceText("a-b", "-", "/")
```

Result: `"a/b"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/replacer-replacetext)

### Replacer.ReplaceValue

Replaces a whole value. Pass it to Table.ReplaceValue.

```powerquery
Replacer.ReplaceValue(
    value as any,
    old as any,
    new as any
) as any
```

**Example:**

```powerquery
Replacer.ReplaceValue(5, 5, 0)
```

Result: `0`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/replacer-replacevalue)
