# Power Query: lines functions

`optional` means you can leave the argument out. `nullable` means it can be null.

### Lines.FromBinary

Splits binary text into a list of lines.

```powerquery
Lines.FromBinary(
    binary as binary,
    optional quoteStyle as any,
    optional includeLineSeparators as nullable logical,
    optional encoding as nullable number
) as list
```

**Example:**

```powerquery
Lines.FromBinary(Text.ToBinary("one#(lf)two"))
```

Result: `{"one", "two"}`.

- **Values:** [QuoteStyle.Type](enumerations.md#quotestyletype), [CsvStyle.Type](enumerations.md#csvstyletype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/lines-frombinary)

### Lines.FromText

Splits text into a list of lines.

```powerquery
Lines.FromText(
    text as text,
    optional quoteStyle as any,
    optional includeLineSeparators as nullable logical
) as list
```

**Example:**

```powerquery
Lines.FromText("one#(lf)two")
```

Result: `{"one", "two"}`.

- **Values:** [QuoteStyle.Type](enumerations.md#quotestyletype), [CsvStyle.Type](enumerations.md#csvstyletype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/lines-fromtext)

### Lines.ToBinary

Joins a list of lines into binary.

```powerquery
Lines.ToBinary(
    lines as list,
    optional lineSeparator as nullable text,
    optional encoding as nullable number,
    optional includeByteOrderMark as nullable logical
) as binary
```

**Example:**

```powerquery
Binary.Length(Lines.ToBinary({"one", "two"}))
```

Result: `10`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/lines-tobinary)

### Lines.ToText

Joins a list of lines into text.

```powerquery
Lines.ToText(lines as list, optional lineSeparator as nullable text) as text
```

**Example:**

```powerquery
Lines.ToText({"one", "two"}, ";")
```

Result: `"one;two;"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/lines-totext)
