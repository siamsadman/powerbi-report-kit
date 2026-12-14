# Power Query: combiner functions

`optional` means you can leave the argument out. `nullable` means it can be null.

### Combiner.CombineTextByDelimiter

Makes a function that joins text with one separator.

```powerquery
Combiner.CombineTextByDelimiter(delimiter as text, optional quoteStyle as nullable number) as function
```

**Example:**

```powerquery
Combiner.CombineTextByDelimiter(", ")({"Tea", "Cake"})
```

Result: `"Tea, Cake"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/combiner-combinetextbydelimiter)

### Combiner.CombineTextByEachDelimiter

Makes a function that joins text with a series of separators, in order.

```powerquery
Combiner.CombineTextByEachDelimiter(delimiters as list, optional quoteStyle as nullable number) as function
```

**Example:**

```powerquery
Combiner.CombineTextByEachDelimiter({"-", "/"})({"a", "b", "c"})
```

Result: `"a-b/c"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/combiner-combinetextbyeachdelimiter)

### Combiner.CombineTextByLengths

Makes a function that joins text using set lengths.

```powerquery
Combiner.CombineTextByLengths(lengths as list, optional template as nullable text) as function
```

**Example:**

```powerquery
Combiner.CombineTextByLengths({1, 2})({"abc", "xyz"})
```

Result: `"axy"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/combiner-combinetextbylengths)

### Combiner.CombineTextByPositions

Makes a function that joins text, placing each piece at a set position.

```powerquery
Combiner.CombineTextByPositions(positions as list, optional template as nullable text) as function
```

**Example:**

```powerquery
Combiner.CombineTextByPositions({0, 5})({"Tea", "Cake"})
```

Result: `"Tea  Cake"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/combiner-combinetextbypositions)

### Combiner.CombineTextByRanges

Makes a function that joins text using set positions and lengths.

```powerquery
Combiner.CombineTextByRanges(ranges as list, optional template as nullable text) as function
```

**Example:**

```powerquery
Combiner.CombineTextByRanges({{0, 3}, {4, 4}})({"Tea", "Cake"})
```

Result: `"Tea Cake"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/combiner-combinetextbyranges)
