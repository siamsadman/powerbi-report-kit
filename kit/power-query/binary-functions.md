# Power Query: binary functions

`optional` means you can leave the argument out. `nullable` means it can be null.

### Binary.ApproximateLength

Rough size of binary data, if the source can tell.

```powerquery
Binary.ApproximateLength(binary as nullable binary) as nullable number
```

**Example:**

```powerquery
Binary.ApproximateLength(Text.ToBinary("Tea"))
```

Result: `3`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binary-approximatelength)

### Binary.Buffer

Loads binary data into memory so it's read once.

```powerquery
Binary.Buffer(binary as nullable binary) as nullable binary
```

**Example:**

```powerquery
Binary.Length(Binary.Buffer(Text.ToBinary("Tea")))
```

Result: `3`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binary-buffer)

### Binary.Combine

Joins several binaries into one.

```powerquery
Binary.Combine(binaries as list) as binary
```

**Example:**

```powerquery
Text.FromBinary(Binary.Combine({Text.ToBinary("Green "), Text.ToBinary("tea")}))
```

Result: `"Green tea"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binary-combine)

### Binary.Compress

Compresses binary data.

```powerquery
Binary.Compress(binary as nullable binary, compressionType as number) as nullable binary
```

**Example:**

```powerquery
Binary.Length(Binary.Compress(Text.ToBinary(Text.Repeat("a", 1000)), Compression.GZip)) < 1000
```

Result: `true`.

- **Values:** [Compression.Type](enumerations.md#compressiontype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/binary-compress)

### Binary.Decompress

Decompresses binary data, such as a gzip file.

```powerquery
Binary.Decompress(binary as nullable binary, compressionType as number) as nullable binary
```

**Example:**

```powerquery
Text.FromBinary(Binary.Decompress(Binary.Compress(Text.ToBinary("Tea"), Compression.GZip), Compression.GZip))
```

Result: `"Tea"`.

- **Values:** [Compression.Type](enumerations.md#compressiontype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/binary-decompress)

### Binary.From

Turns a value into binary.

```powerquery
Binary.From(value as any, optional encoding as nullable number) as nullable binary
```

**Example:**

```powerquery
Text.FromBinary(Binary.From("VGVh"))
```

Result: `"Tea"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binary-from)

### Binary.FromList

Turns a list of byte numbers into binary.

```powerquery
Binary.FromList(list as list) as binary
```

**Example:**

```powerquery
Text.FromBinary(Binary.FromList({84, 101, 97}))
```

Result: `"Tea"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binary-fromlist)

### Binary.FromText

Turns encoded text (base 64 by default) into binary.

```powerquery
Binary.FromText(text as nullable text, optional encoding as nullable number) as nullable binary
```

**Example:**

```powerquery
Text.FromBinary(Binary.FromText("VGVh", BinaryEncoding.Base64))
```

Result: `"Tea"`.

- **Values:** [BinaryEncoding.Type](enumerations.md#binaryencodingtype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/binary-fromtext)

### Binary.InferContentType

Guesses the file type of binary data.

```powerquery
Binary.InferContentType(source as binary) as record
```

**Example:**

```powerquery
Binary.InferContentType(Text.ToBinary("a,b#(lf)1,2"))[Content.Type]
```

Result: `"text/csv"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binary-infercontenttype)

### Binary.Length

Size of binary data.

```powerquery
Binary.Length(binary as nullable binary) as nullable number
```

**Example:**

```powerquery
Binary.Length(Text.ToBinary("Tea"))
```

Result: `3`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binary-length)

### Binary.Range

Takes part of binary data.

```powerquery
Binary.Range(
    binary as binary,
    offset as number,
    optional count as nullable number
) as binary
```

**Example:**

```powerquery
Text.FromBinary(Binary.Range(Text.ToBinary("Green tea"), 6, 3))
```

Result: `"tea"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binary-range)

### Binary.Split

Splits binary data into pieces of a set size.

```powerquery
Binary.Split(binary as binary, pageSize as number) as list
```

**Example:**

```powerquery
List.Transform(Binary.Split(Text.ToBinary("abcde"), 2), Text.FromBinary)
```

Result: `{"ab", "cd", "e"}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binary-split)

### Binary.ToList

Turns binary into a list of byte numbers.

```powerquery
Binary.ToList(binary as binary) as list
```

**Example:**

```powerquery
Binary.ToList(Text.ToBinary("Tea"))
```

Result: `{84, 101, 97}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binary-tolist)

### Binary.ToText

Turns binary into encoded text, base 64 by default.

```powerquery
Binary.ToText(binary as nullable binary, optional encoding as nullable number) as nullable text
```

**Example:**

```powerquery
Binary.ToText(Text.ToBinary("Tea"), BinaryEncoding.Hex)
```

Result: `"546561"`.

- **Values:** [BinaryEncoding.Type](enumerations.md#binaryencodingtype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/binary-totext)

### Binary.View

Wraps binary data with your own handlers. For connector authors.

```powerquery
Binary.View(binary as nullable binary, handlers as record) as binary
```

**Example:**

```powerquery
Text.FromBinary(Binary.View(null, [GetStream = () => Text.ToBinary("Tea")]))
```

Result: `"Tea"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binary-view)

### Binary.ViewError

Error for Binary.View that doesn't fall back to default behaviour.

```powerquery
Binary.ViewError(errorRecord as record) as record
```

**Example:**

```powerquery
(try error Binary.ViewError([Reason = "X", Message = "Can't fold", Detail = null]))[Error][Message]
```

Result: `"Can't fold"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binary-viewerror)

### Binary.ViewFunction

Function that a Binary.View can handle itself.

```powerquery
Binary.ViewFunction(function as function) as function
```

**Example:**

```powerquery
Binary.ViewFunction(Text.Upper)("tea")
```

Result: `"TEA"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binary-viewfunction)

### BinaryFormat.7BitEncodedSignedInteger

Reads a 64-bit signed integer stored in 7-bit groups.

```powerquery
BinaryFormat.7BitEncodedSignedInteger(binary as binary) as any
```

**Example:**

```powerquery
BinaryFormat.7BitEncodedSignedInteger(#binary({5}))
```

Result: `-3`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binaryformat-7bitencodedsignedinteger)

### BinaryFormat.7BitEncodedUnsignedInteger

Reads a 64-bit unsigned integer stored in 7-bit groups.

```powerquery
BinaryFormat.7BitEncodedUnsignedInteger(binary as binary) as any
```

**Example:**

```powerquery
BinaryFormat.7BitEncodedUnsignedInteger(#binary({0xAC, 0x02}))
```

Result: `300`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binaryformat-7bitencodedunsignedinteger)

### BinaryFormat.Binary

Reads raw bytes.

```powerquery
BinaryFormat.Binary(optional length as any) as function
```

**Example:**

```powerquery
Binary.ToList(BinaryFormat.Binary(2)(#binary({1, 2, 3})))
```

Result: `{1, 2}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binaryformat-binary)

### BinaryFormat.Byte

Reads one unsigned byte.

```powerquery
BinaryFormat.Byte(binary as binary) as any
```

**Example:**

```powerquery
BinaryFormat.Byte(#binary({7, 8}))
```

Result: `7`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binaryformat-byte)

### BinaryFormat.ByteOrder

Sets the byte order for another format.

```powerquery
BinaryFormat.ByteOrder(binaryFormat as function, byteOrder as number) as function
```

**Example:**

```powerquery
BinaryFormat.ByteOrder(BinaryFormat.SignedInteger16, ByteOrder.LittleEndian)(#binary({1, 0}))
```

Result: `1`.

- **Values:** [ByteOrder.Type](enumerations.md#byteordertype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/binaryformat-byteorder)

### BinaryFormat.Choice

Picks the next format from a value already read.

```powerquery
BinaryFormat.Choice(
    binaryFormat as function,
    chooseFunction as function,
    optional type as nullable type,
    optional combineFunction as nullable function
) as function
```

**Example:**

```powerquery
BinaryFormat.Choice(BinaryFormat.Byte, (n) => BinaryFormat.Text(n))(#binary({3, 84, 101, 97}))
```

Result: `"Tea"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binaryformat-choice)

### BinaryFormat.Decimal

Reads a 16-byte .NET decimal.

```powerquery
BinaryFormat.Decimal(binary as binary) as any
```

**Example:**

```powerquery
BinaryFormat.Decimal(#binary(List.Repeat({0}, 16)))
```

Result: `0`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binaryformat-decimal)

### BinaryFormat.Double

Reads an 8-byte floating-point number.

```powerquery
BinaryFormat.Double(binary as binary) as any
```

**Example:**

```powerquery
BinaryFormat.Double(#binary({0x3F, 0xF8, 0, 0, 0, 0, 0, 0}))
```

Result: `1.5`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binaryformat-double)

### BinaryFormat.Group

Reads items that each start with a key, in any order.

```powerquery
BinaryFormat.Group(
    binaryFormat as function,
    group as list,
    optional extra as nullable function,
    optional lastKey as any
) as function
```

**Example:**

```powerquery
BinaryFormat.Group(BinaryFormat.Byte, {{1, BinaryFormat.Byte, BinaryOccurrence.Required}, {2, BinaryFormat.Text(3), BinaryOccurrence.Required}})(#binary({1, 9, 2, 84, 101, 97}))
```

Result: `{9, "Tea"}`.

- **Values:** [BinaryOccurrence.Type](enumerations.md#binaryoccurrencetype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/binaryformat-group)

### BinaryFormat.Length

Limits how many bytes another format may read.

```powerquery
BinaryFormat.Length(binaryFormat as function, length as any) as function
```

**Example:**

```powerquery
BinaryFormat.Length(BinaryFormat.List(BinaryFormat.Byte), 2)(#binary({1, 2, 3}))
```

Result: `{1, 2}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binaryformat-length)

### BinaryFormat.List

Reads a run of items as a list.

```powerquery
BinaryFormat.List(binaryFormat as function, optional countOrCondition as any) as function
```

**Example:**

```powerquery
BinaryFormat.List(BinaryFormat.Byte, 2)(#binary({1, 2, 3}))
```

Result: `{1, 2}`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binaryformat-list)

### BinaryFormat.Null

Reads nothing and returns null.

```powerquery
BinaryFormat.Null(binary as binary) as any
```

**Example:**

```powerquery
BinaryFormat.Null(#binary({1}))
```

Result: `null`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binaryformat-null)

### BinaryFormat.Record

Reads several named fields as a record.

```powerquery
BinaryFormat.Record(record as record) as function
```

**Example:**

```powerquery
BinaryFormat.Record([ID = BinaryFormat.Byte, Name = BinaryFormat.Text(3)])(#binary({1, 84, 101, 97}))
```

Result: `[ID = 1, Name = "Tea"]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binaryformat-record)

### BinaryFormat.SignedInteger16

Reads a 16-bit signed integer.

```powerquery
BinaryFormat.SignedInteger16(binary as binary) as any
```

**Example:**

```powerquery
BinaryFormat.SignedInteger16(#binary({1, 0}))
```

Result: `256`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binaryformat-signedinteger16)

### BinaryFormat.SignedInteger32

Reads a 32-bit signed integer.

```powerquery
BinaryFormat.SignedInteger32(binary as binary) as any
```

**Example:**

```powerquery
BinaryFormat.SignedInteger32(#binary({0, 0, 1, 0}))
```

Result: `256`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binaryformat-signedinteger32)

### BinaryFormat.SignedInteger64

Reads a 64-bit signed integer.

```powerquery
BinaryFormat.SignedInteger64(binary as binary) as any
```

**Example:**

```powerquery
BinaryFormat.SignedInteger64(#binary({0, 0, 0, 0, 0, 0, 1, 0}))
```

Result: `256`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binaryformat-signedinteger64)

### BinaryFormat.Single

Reads a 4-byte floating-point number.

```powerquery
BinaryFormat.Single(binary as binary) as any
```

**Example:**

```powerquery
BinaryFormat.Single(#binary({0x3F, 0xC0, 0, 0}))
```

Result: `1.5`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binaryformat-single)

### BinaryFormat.Text

Reads text of a set length.

```powerquery
BinaryFormat.Text(length as any, optional encoding as nullable number) as function
```

**Example:**

```powerquery
BinaryFormat.Text(3)(#binary({84, 101, 97, 33}))
```

Result: `"Tea"`.

- **Values:** [TextEncoding.Type](enumerations.md#textencodingtype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/binaryformat-text)

### BinaryFormat.Transform

Changes the values another format reads.

```powerquery
BinaryFormat.Transform(binaryFormat as function, function as function) as function
```

**Example:**

```powerquery
BinaryFormat.Transform(BinaryFormat.Byte, (x) => x * 10)(#binary({7}))
```

Result: `70`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binaryformat-transform)

### BinaryFormat.UnsignedInteger16

Reads a 16-bit unsigned integer.

```powerquery
BinaryFormat.UnsignedInteger16(binary as binary) as any
```

**Example:**

```powerquery
BinaryFormat.UnsignedInteger16(#binary({255, 255}))
```

Result: `65535`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binaryformat-unsignedinteger16)

### BinaryFormat.UnsignedInteger32

Reads a 32-bit unsigned integer.

```powerquery
BinaryFormat.UnsignedInteger32(binary as binary) as any
```

**Example:**

```powerquery
BinaryFormat.UnsignedInteger32(#binary({0, 0, 1, 0}))
```

Result: `256`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binaryformat-unsignedinteger32)

### BinaryFormat.UnsignedInteger64

Reads a 64-bit unsigned integer.

```powerquery
BinaryFormat.UnsignedInteger64(binary as binary) as any
```

**Example:**

```powerquery
BinaryFormat.UnsignedInteger64(#binary({0, 0, 0, 0, 0, 0, 1, 0}))
```

Result: `256`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/binaryformat-unsignedinteger64)

### #binary

Writes a binary value directly from byte numbers or base 64 text.

```powerquery
#binary(value as any) as any
```

**Example:**

```powerquery
Text.FromBinary(#binary({84, 101, 97}))
```

Result: `"Tea"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/sharpbinary)
