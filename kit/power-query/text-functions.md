# Power Query: text functions

`optional` means you can leave the argument out. `nullable` means it can be null.

### Character.FromNumber

Character for a Unicode number. Use 10 for a line break.

```powerquery
Character.FromNumber(number as nullable number) as nullable text
```

**Example:**

```powerquery
Character.FromNumber(65)
```

Result: `"A"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/character-fromnumber)

### Character.ToNumber

Unicode number of a character.

```powerquery
Character.ToNumber(character as nullable text) as nullable number
```

**Example:**

```powerquery
Character.ToNumber("A")
```

Result: `65`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/character-tonumber)

### Guid.From

Reads text as a GUID.

```powerquery
Guid.From(value as nullable text) as nullable text
```

**Example:**

```powerquery
Guid.From("05FE1DAD-C8C2-4F3B-A4C2-D194116B4967")
```

Result: `"05fe1dad-c8c2-4f3b-a4c2-d194116b4967"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/guid-from)

### Text.AfterDelimiter

Text after a separator.

```powerquery
Text.AfterDelimiter(
    text as nullable text,
    delimiter as text,
    optional index as any
) as any
```

**Example:**

```powerquery
Text.AfterDelimiter("a-b-c", "-", {0, RelativePosition.FromEnd})
```

Result: `"c"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-afterdelimiter)

### Text.At

Character at a position. Counts from 0.

```powerquery
Text.At(text as nullable text, index as number) as nullable text
```

**Example:**

```powerquery
Text.At("Tea", 0)
```

Result: `"T"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-at)

### Text.BeforeDelimiter

Text before a separator.

```powerquery
Text.BeforeDelimiter(
    text as nullable text,
    delimiter as text,
    optional index as any
) as any
```

**Example:**

```powerquery
Text.BeforeDelimiter("a-b-c", "-")
```

Result: `"a"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-beforedelimiter)

### Text.BetweenDelimiters

Text between two separators.

```powerquery
Text.BetweenDelimiters(
    text as nullable text,
    startDelimiter as text,
    endDelimiter as text,
    optional startIndex as any,
    optional endIndex as any
) as any
```

**Example:**

```powerquery
Text.BetweenDelimiters("Tea (green)", "(", ")")
```

Result: `"green"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-betweendelimiters)

### Text.Clean

Removes control characters, such as line breaks.

```powerquery
Text.Clean(text as nullable text) as nullable text
```

**Example:**

```powerquery
Text.Clean("Green#(lf)tea")
```

Result: `"Greentea"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-clean)

### Text.Combine

Joins a list of texts, with a separator if wanted. Skips nulls.

```powerquery
Text.Combine(texts as list, optional separator as nullable text) as text
```

**Example:**

```powerquery
Text.Combine({"Tea", null, "Cake"}, ", ")
```

Result: `"Tea, Cake"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-combine)

### Text.Contains

True if text contains other text. Case matters unless you pass a comparer.

```powerquery
Text.Contains(
    text as nullable text,
    substring as text,
    optional comparer as nullable function
) as nullable logical
```

**Example:**

```powerquery
Text.Contains("Green tea", "tea")
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-contains)

### Text.End

Last characters.

```powerquery
Text.End(text as nullable text, count as number) as nullable text
```

**Example:**

```powerquery
Text.End("Coffee", 3)
```

Result: `"fee"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-end)

### Text.EndsWith

True if text ends with other text.

```powerquery
Text.EndsWith(
    text as nullable text,
    substring as text,
    optional comparer as nullable function
) as nullable logical
```

**Example:**

```powerquery
Text.EndsWith("Coffee", "fee")
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-endswith)

### Text.Format

Fills placeholders in a text, such as #{0}.

```powerquery
Text.Format(
    formatString as text,
    arguments as any,
    optional culture as nullable text
) as text
```

**Example:**

```powerquery
Text.Format("#{0} costs #{1}", {"Tea", 3})
```

Result: `"Tea costs 3"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-format)

### Text.From

Turns a value into text.

```powerquery
Text.From(value as any, optional culture as nullable text) as nullable text
```

**Example:**

```powerquery
Text.From(1234.5, "en-US")
```

Result: `"1234.5"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-from)

### Text.FromBinary

Reads binary as text.

```powerquery
Text.FromBinary(binary as nullable binary, optional encoding as nullable number) as nullable text
```

**Example:**

```powerquery
Text.FromBinary(#binary({84, 101, 97}), TextEncoding.Utf8)
```

Result: `"Tea"`.

- **Values:** [TextEncoding.Type](enumerations.md#textencodingtype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-frombinary)

### Text.InferNumberType

Guesses the number type that fits a text.

```powerquery
Text.InferNumberType(text as text, optional culture as nullable text) as type
```

**Example:**

```powerquery
Text.InferNumberType("12.5") = Double.Type
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-infernumbertype)

### Text.Insert

Inserts text at a position.

```powerquery
Text.Insert(
    text as nullable text,
    offset as number,
    newText as text
) as nullable text
```

**Example:**

```powerquery
Text.Insert("Gren", 3, "e")
```

Result: `"Green"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-insert)

### Text.Length

Number of characters.

```powerquery
Text.Length(text as nullable text) as nullable number
```

**Example:**

```powerquery
Text.Length("Coffee")
```

Result: `6`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-length)

### Text.Lower

Changes to lowercase.

```powerquery
Text.Lower(text as nullable text, optional culture as nullable text) as nullable text
```

**Example:**

```powerquery
Text.Lower("Tea")
```

Result: `"tea"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-lower)

### Text.Middle

Characters from a position, up to a count.

```powerquery
Text.Middle(
    text as nullable text,
    start as number,
    optional count as nullable number
) as nullable text
```

**Example:**

```powerquery
Text.Middle("Coffee", 1, 3)
```

Result: `"off"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-middle)

### Text.NewGuid

New random GUID.

```powerquery
Text.NewGuid() as text
```

**Example:**

```powerquery
Text.NewGuid()
```

Changes each time, for example `"228f2de7-c4ce-4216-bfe3-f0b9360949a9"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-newguid)

### Text.PadEnd

Adds characters at the end to reach a length.

```powerquery
Text.PadEnd(
    text as nullable text,
    count as number,
    optional character as nullable text
) as nullable text
```

**Example:**

```powerquery
Text.PadEnd("7", 3, "*")
```

Result: `"7**"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-padend)

### Text.PadStart

Adds characters at the start to reach a length, such as leading zeros.

```powerquery
Text.PadStart(
    text as nullable text,
    count as number,
    optional character as nullable text
) as nullable text
```

**Example:**

```powerquery
Text.PadStart("7", 3, "0")
```

Result: `"007"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-padstart)

### Text.PositionOf

Position of text within other text, or -1 if missing.

```powerquery
Text.PositionOf(
    text as text,
    substring as text,
    optional occurrence as nullable number,
    optional comparer as nullable function
) as any
```

**Example:**

```powerquery
Text.PositionOf("Green tea", "tea")
```

Result: `6`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-positionof)

### Text.PositionOfAny

Position of any of several characters, or -1 if none.

```powerquery
Text.PositionOfAny(
    text as text,
    characters as list,
    optional occurrence as nullable number
) as any
```

**Example:**

```powerquery
Text.PositionOfAny("Coffee", {"e", "f"})
```

Result: `2`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-positionofany)

### Text.Proper

Capitalises the first letter of each word.

```powerquery
Text.Proper(text as nullable text, optional culture as nullable text) as nullable text
```

**Example:**

```powerquery
Text.Proper("green tea")
```

Result: `"Green Tea"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-proper)

### Text.Range

Characters from a position. Gives an error if the range is too long; Text.Middle doesn't.

```powerquery
Text.Range(
    text as nullable text,
    offset as number,
    optional count as nullable number
) as nullable text
```

**Example:**

```powerquery
Text.Range("Coffee", 3, 3)
```

Result: `"fee"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-range)

### Text.Remove

Removes given characters.

```powerquery
Text.Remove(text as nullable text, removeChars as any) as nullable text
```

**Example:**

```powerquery
Text.Remove("a1b2", {"0".."9"})
```

Result: `"ab"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-remove)

### Text.RemoveRange

Removes characters from a position.

```powerquery
Text.RemoveRange(
    text as nullable text,
    offset as number,
    optional count as nullable number
) as nullable text
```

**Example:**

```powerquery
Text.RemoveRange("Coffee", 1, 3)
```

Result: `"Cee"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-removerange)

### Text.Repeat

Repeats text.

```powerquery
Text.Repeat(text as nullable text, count as number) as nullable text
```

**Example:**

```powerquery
Text.Repeat("ab", 3)
```

Result: `"ababab"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-repeat)

### Text.Replace

Replaces every match of a text.

```powerquery
Text.Replace(
    text as nullable text,
    old as text,
    new as text
) as nullable text
```

**Example:**

```powerquery
Text.Replace("a-b-c", "-", " ")
```

Result: `"a b c"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-replace)

### Text.ReplaceRange

Replaces characters from a position.

```powerquery
Text.ReplaceRange(
    text as nullable text,
    offset as number,
    count as number,
    newText as text
) as nullable text
```

**Example:**

```powerquery
Text.ReplaceRange("2024-01", 0, 4, "2025")
```

Result: `"2025-01"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-replacerange)

### Text.Reverse

Reverses text.

```powerquery
Text.Reverse(text as nullable text) as nullable text
```

**Example:**

```powerquery
Text.Reverse("Tea")
```

Result: `"aeT"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-reverse)

### Text.Select

Keeps only given characters, such as {"0".."9"}.

```powerquery
Text.Select(text as nullable text, selectChars as any) as nullable text
```

**Example:**

```powerquery
Text.Select("a1b2", {"0".."9"})
```

Result: `"12"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-select)

### Text.Split

Splits text at a separator into a list.

```powerquery
Text.Split(text as text, separator as text) as list
```

**Example:**

```powerquery
Text.Split("a,b,c", ",")
```

Result: `{"a", "b", "c"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-split)

### Text.SplitAny

Splits text at any of several characters.

```powerquery
Text.SplitAny(text as text, separators as text) as list
```

**Example:**

```powerquery
Text.SplitAny("a,b;c", ",;")
```

Result: `{"a", "b", "c"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-splitany)

### Text.Start

First characters.

```powerquery
Text.Start(text as nullable text, count as number) as nullable text
```

**Example:**

```powerquery
Text.Start("Coffee", 3)
```

Result: `"Cof"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-start)

### Text.StartsWith

True if text starts with other text.

```powerquery
Text.StartsWith(
    text as nullable text,
    substring as text,
    optional comparer as nullable function
) as nullable logical
```

**Example:**

```powerquery
Text.StartsWith("Coffee", "cof", Comparer.OrdinalIgnoreCase)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-startswith)

### Text.ToBinary

Turns text into binary.

```powerquery
Text.ToBinary(
    text as nullable text,
    optional encoding as nullable number,
    optional includeByteOrderMark as nullable logical
) as nullable binary
```

**Example:**

```powerquery
Binary.ToList(Text.ToBinary("Tea"))
```

Result: `{84, 101, 97}`.

- **Values:** [TextEncoding.Type](enumerations.md#textencodingtype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-tobinary)

### Text.ToList

List of characters.

```powerquery
Text.ToList(text as text) as list
```

**Example:**

```powerquery
Text.ToList("Tea")
```

Result: `{"T", "e", "a"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-tolist)

### Text.Trim

Removes spaces, or given characters, from both ends. Doesn't touch spaces inside.

```powerquery
Text.Trim(text as nullable text, optional trim as any) as nullable text
```

**Example:**

```powerquery
Text.Trim("  Tea ")
```

Result: `"Tea"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-trim)

### Text.TrimEnd

Removes spaces, or given characters, from the end.

```powerquery
Text.TrimEnd(text as nullable text, optional trim as any) as nullable text
```

**Example:**

```powerquery
Text.TrimEnd("12.50", "0")
```

Result: `"12.5"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-trimend)

### Text.TrimStart

Removes spaces, or given characters, from the start.

```powerquery
Text.TrimStart(text as nullable text, optional trim as any) as nullable text
```

**Example:**

```powerquery
Text.TrimStart("007", "0")
```

Result: `"7"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-trimstart)

### Text.Upper

Changes to uppercase.

```powerquery
Text.Upper(text as nullable text, optional culture as nullable text) as nullable text
```

**Example:**

```powerquery
Text.Upper("Tea")
```

Result: `"TEA"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/text-upper)
