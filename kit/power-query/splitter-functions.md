# Power Query: splitter functions

`optional` means you can leave the argument out. `nullable` means it can be null.

### Splitter.SplitByNothing

Makes a function that doesn't split.

```powerquery
Splitter.SplitByNothing() as function
```

**Example:**

```powerquery
Splitter.SplitByNothing()("a,b")
```

Result: `{"a,b"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/splitter-splitbynothing)

### Splitter.SplitTextByAnyDelimiter

Makes a function that splits at any of several separators.

```powerquery
Splitter.SplitTextByAnyDelimiter(
    delimiters as list,
    optional quoteStyle as nullable number,
    optional startAtEnd as nullable logical
) as function
```

**Example:**

```powerquery
Splitter.SplitTextByAnyDelimiter({",", ";"})("a,b;c")
```

Result: `{"a", "b", "c"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/splitter-splittextbyanydelimiter)

### Splitter.SplitTextByCharacterTransition

Makes a function that splits where the kind of character changes, such as letter to digit.

```powerquery
Splitter.SplitTextByCharacterTransition(before as anynonnull, after as anynonnull) as function
```

**Example:**

```powerquery
Splitter.SplitTextByCharacterTransition({"A".."Z"}, {"0".."9"})("AB12")
```

Result: `{"AB", "12"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/splitter-splittextbycharactertransition)

### Splitter.SplitTextByDelimiter

Makes a function that splits at a separator.

```powerquery
Splitter.SplitTextByDelimiter(
    delimiter as text,
    optional quoteStyle as nullable number,
    optional csvStyle as nullable number
) as function
```

**Example:**

```powerquery
Splitter.SplitTextByDelimiter(",")("a,b,c")
```

Result: `{"a", "b", "c"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/splitter-splittextbydelimiter)

### Splitter.SplitTextByEachDelimiter

Makes a function that splits at a series of separators, in order.

```powerquery
Splitter.SplitTextByEachDelimiter(
    delimiters as list,
    optional quoteStyle as nullable number,
    optional startAtEnd as nullable logical
) as function
```

**Example:**

```powerquery
Splitter.SplitTextByEachDelimiter({",", ";"})("a,b;c,d")
```

Result: `{"a", "b", "c,d"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/splitter-splittextbyeachdelimiter)

### Splitter.SplitTextByLengths

Makes a function that splits into set lengths.

```powerquery
Splitter.SplitTextByLengths(lengths as list, optional startAtEnd as nullable logical) as function
```

**Example:**

```powerquery
Splitter.SplitTextByLengths({2, 3})("AB123")
```

Result: `{"AB", "123"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/splitter-splittextbylengths)

### Splitter.SplitTextByPositions

Makes a function that splits at set positions.

```powerquery
Splitter.SplitTextByPositions(positions as list, optional startAtEnd as nullable logical) as function
```

**Example:**

```powerquery
Splitter.SplitTextByPositions({0, 2})("AB123")
```

Result: `{"AB", "123"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/splitter-splittextbypositions)

### Splitter.SplitTextByRanges

Makes a function that picks out pieces by position and length.

```powerquery
Splitter.SplitTextByRanges(ranges as list, optional startAtEnd as nullable logical) as function
```

**Example:**

```powerquery
Splitter.SplitTextByRanges({{0, 2}, {3, 2}})("AB-12")
```

Result: `{"AB", "12"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/splitter-splittextbyranges)

### Splitter.SplitTextByRepeatedLengths

Makes a function that splits every so many characters.

```powerquery
Splitter.SplitTextByRepeatedLengths(length as number, optional startAtEnd as nullable logical) as function
```

**Example:**

```powerquery
Splitter.SplitTextByRepeatedLengths(2)("AABBC")
```

Result: `{"AA", "BB", "C"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/splitter-splittextbyrepeatedlengths)

### Splitter.SplitTextByWhitespace

Makes a function that splits at spaces and other white space.

```powerquery
Splitter.SplitTextByWhitespace(optional quoteStyle as nullable number) as function
```

**Example:**

```powerquery
Splitter.SplitTextByWhitespace()("green  tea")
```

Result: `{"green", "tea"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/splitter-splittextbywhitespace)
