# Power Query: number functions

`optional` means you can leave the argument out. `nullable` means it can be null.

### Byte.From

Turns a value into an 8-bit whole number.

```powerquery
Byte.From(
    value as any,
    optional culture as nullable text,
    optional roundingMode as nullable number
) as nullable number
```

**Example:**

```powerquery
Byte.From("200")
```

Result: `200`.

- **Values:** [RoundingMode.Type](enumerations.md#roundingmodetype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/byte-from)

### Currency.From

Turns a value into a fixed decimal number.

```powerquery
Currency.From(
    value as any,
    optional culture as nullable text,
    optional roundingMode as nullable number
) as nullable number
```

**Example:**

```powerquery
Currency.From("1.23455")
```

Result: `1.2346`.

- **Values:** [RoundingMode.Type](enumerations.md#roundingmodetype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/currency-from)

### Decimal.From

Turns a value into a decimal number.

```powerquery
Decimal.From(value as any, optional culture as nullable text) as nullable number
```

**Example:**

```powerquery
Decimal.From("4.5")
```

Result: `4.5`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/decimal-from)

### Double.From

Turns a value into a floating-point number.

```powerquery
Double.From(value as any, optional culture as nullable text) as nullable number
```

**Example:**

```powerquery
Double.From("4.5")
```

Result: `4.5`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/double-from)

### Int8.From

Turns a value into a signed 8-bit whole number.

```powerquery
Int8.From(
    value as any,
    optional culture as nullable text,
    optional roundingMode as nullable number
) as nullable number
```

**Example:**

```powerquery
Int8.From("7")
```

Result: `7`.

- **Values:** [RoundingMode.Type](enumerations.md#roundingmodetype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/int8-from)

### Int16.From

Turns a value into a 16-bit whole number.

```powerquery
Int16.From(
    value as any,
    optional culture as nullable text,
    optional roundingMode as nullable number
) as nullable number
```

**Example:**

```powerquery
Int16.From("7")
```

Result: `7`.

- **Values:** [RoundingMode.Type](enumerations.md#roundingmodetype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/int16-from)

### Int32.From

Turns a value into a 32-bit whole number.

```powerquery
Int32.From(
    value as any,
    optional culture as nullable text,
    optional roundingMode as nullable number
) as nullable number
```

**Example:**

```powerquery
Int32.From("7.5")
```

Result: `8`.

- **Values:** [RoundingMode.Type](enumerations.md#roundingmodetype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/int32-from)

### Int64.From

Turns a value into a 64-bit whole number.

```powerquery
Int64.From(
    value as any,
    optional culture as nullable text,
    optional roundingMode as nullable number
) as nullable number
```

**Example:**

```powerquery
Int64.From("7")
```

Result: `7`.

- **Values:** [RoundingMode.Type](enumerations.md#roundingmodetype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/int64-from)

### Number.Abs

Number without its sign.

```powerquery
Number.Abs(number as nullable number) as nullable number
```

**Example:**

```powerquery
Number.Abs(-5)
```

Result: `5`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-abs)

### Number.Acos

Arccosine, in radians.

```powerquery
Number.Acos(number as nullable number) as nullable number
```

**Example:**

```powerquery
Number.Acos(1)
```

Result: `0`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-acos)

### Number.Asin

Arcsine, in radians.

```powerquery
Number.Asin(number as nullable number) as nullable number
```

**Example:**

```powerquery
Number.Asin(1)
```

Result: `1.5708`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-asin)

### Number.Atan

Arctangent, in radians.

```powerquery
Number.Atan(number as nullable number) as nullable number
```

**Example:**

```powerquery
Number.Atan(1)
```

Result: `0.785398`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-atan)

### Number.Atan2

Angle for the division y/x, in radians.

```powerquery
Number.Atan2(y as nullable number, x as nullable number) as nullable number
```

**Example:**

```powerquery
Number.Atan2(1, 1)
```

Result: `0.785398`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-atan2)

### Number.BitwiseAnd

Bitwise AND.

```powerquery
Number.BitwiseAnd(number1 as nullable number, number2 as nullable number) as nullable number
```

**Example:**

```powerquery
Number.BitwiseAnd(13, 11)
```

Result: `9`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-bitwiseand)

### Number.BitwiseNot

Bitwise NOT.

```powerquery
Number.BitwiseNot(number as any) as any
```

**Example:**

```powerquery
Number.BitwiseNot(5)
```

Result: `-6`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-bitwisenot)

### Number.BitwiseOr

Bitwise OR.

```powerquery
Number.BitwiseOr(number1 as nullable number, number2 as nullable number) as nullable number
```

**Example:**

```powerquery
Number.BitwiseOr(9, 10)
```

Result: `11`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-bitwiseor)

### Number.BitwiseShiftLeft

Moves bits to the left.

```powerquery
Number.BitwiseShiftLeft(number1 as nullable number, number2 as nullable number) as nullable number
```

**Example:**

```powerquery
Number.BitwiseShiftLeft(3, 2)
```

Result: `12`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-bitwiseshiftleft)

### Number.BitwiseShiftRight

Moves bits to the right.

```powerquery
Number.BitwiseShiftRight(number1 as nullable number, number2 as nullable number) as nullable number
```

**Example:**

```powerquery
Number.BitwiseShiftRight(12, 2)
```

Result: `3`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-bitwiseshiftright)

### Number.BitwiseXor

Bitwise XOR.

```powerquery
Number.BitwiseXor(number1 as nullable number, number2 as nullable number) as nullable number
```

**Example:**

```powerquery
Number.BitwiseXor(9, 10)
```

Result: `3`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-bitwisexor)

### Number.Combinations

Number of ways to choose items when order doesn't matter.

```powerquery
Number.Combinations(setSize as nullable number, combinationSize as nullable number) as nullable number
```

**Example:**

```powerquery
Number.Combinations(5, 2)
```

Result: `10`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-combinations)

### Number.Cos

Cosine of an angle in radians.

```powerquery
Number.Cos(number as nullable number) as nullable number
```

**Example:**

```powerquery
Number.Cos(0)
```

Result: `1`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-cos)

### Number.Cosh

Hyperbolic cosine.

```powerquery
Number.Cosh(number as nullable number) as nullable number
```

**Example:**

```powerquery
Number.Cosh(0)
```

Result: `1`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-cosh)

### Number.Exp

e raised to a power.

```powerquery
Number.Exp(number as nullable number) as nullable number
```

**Example:**

```powerquery
Number.Exp(1)
```

Result: `2.71828`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-exp)

### Number.Factorial

Factorial.

```powerquery
Number.Factorial(number as nullable number) as nullable number
```

**Example:**

```powerquery
Number.Factorial(5)
```

Result: `120`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-factorial)

### Number.From

Turns a value into a number.

```powerquery
Number.From(value as any, optional culture as nullable text) as nullable number
```

**Example:**

```powerquery
Number.From("12.5")
```

Result: `12.5`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-from)

### Number.FromText

Reads text as a number. Give the culture if decimals use a comma.

```powerquery
Number.FromText(text as nullable text, optional culture as nullable text) as nullable number
```

**Example:**

```powerquery
Number.FromText("1.234,5", "de-DE")
```

Result: `1234.5`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-fromtext)

### Number.IntegerDivide

Whole-number part of a division.

```powerquery
Number.IntegerDivide(
    number1 as nullable number,
    number2 as nullable number,
    optional precision as nullable number
) as nullable number
```

**Example:**

```powerquery
Number.IntegerDivide(17, 5)
```

Result: `3`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-integerdivide)

### Number.IsEven

True if even.

```powerquery
Number.IsEven(number as number) as logical
```

**Example:**

```powerquery
Number.IsEven(4)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-iseven)

### Number.IsNaN

True if the value is "not a number", as from 0/0.

```powerquery
Number.IsNaN(number as number) as logical
```

**Example:**

```powerquery
Number.IsNaN(0 / 0)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-isnan)

### Number.IsOdd

True if odd.

```powerquery
Number.IsOdd(number as number) as logical
```

**Example:**

```powerquery
Number.IsOdd(4)
```

Result: `false`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-isodd)

### Number.Ln

Natural logarithm.

```powerquery
Number.Ln(number as nullable number) as nullable number
```

**Example:**

```powerquery
Number.Ln(10)
```

Result: `2.30259`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-ln)

### Number.Log

Logarithm, base e unless you set another.

```powerquery
Number.Log(number as nullable number, optional base as nullable number) as nullable number
```

**Example:**

```powerquery
Number.Log(8, 2)
```

Result: `3`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-log)

### Number.Log10

Base-10 logarithm.

```powerquery
Number.Log10(number as nullable number) as nullable number
```

**Example:**

```powerquery
Number.Log10(1000)
```

Result: `3`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-log10)

### Number.Mod

Remainder after division.

```powerquery
Number.Mod(
    number as nullable number,
    divisor as nullable number,
    optional precision as nullable number
) as nullable number
```

**Example:**

```powerquery
Number.Mod(17, 5)
```

Result: `2`.

- **Values:** [Precision.Type](enumerations.md#precisiontype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-mod)

### Number.Permutations

Number of ways to arrange items when order matters.

```powerquery
Number.Permutations(setSize as nullable number, permutationSize as nullable number) as nullable number
```

**Example:**

```powerquery
Number.Permutations(5, 2)
```

Result: `20`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-permutations)

### Number.Power

Raises a number to a power.

```powerquery
Number.Power(number as nullable number, power as nullable number) as nullable number
```

**Example:**

```powerquery
Number.Power(2, 10)
```

Result: `1024`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-power)

### Number.Random

Random number between 0 and 1.

```powerquery
Number.Random() as number
```

**Example:**

```powerquery
Number.Random()
```

Changes each time, for example `0.369553`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-random)

### Number.RandomBetween

Random number between two numbers. Not whole, so round it if needed.

```powerquery
Number.RandomBetween(bottom as number, top as number) as number
```

**Example:**

```powerquery
Number.RandomBetween(1, 6)
```

Changes each time, for example `1.85226`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-randombetween)

### Number.Round

Rounds a number. Ties go to the nearest even number by default.

```powerquery
Number.Round(
    number as nullable number,
    optional digits as nullable number,
    optional roundingMode as nullable number
) as nullable number
```

**Example:**

```powerquery
Number.Round(2.5)
```

Result: `2`.

- **Values:** [RoundingMode.Type](enumerations.md#roundingmodetype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-round)

### Number.RoundAwayFromZero

Rounds away from zero.

```powerquery
Number.RoundAwayFromZero(number as nullable number, optional digits as nullable number) as nullable number
```

**Example:**

```powerquery
Number.RoundAwayFromZero(-2.1)
```

Result: `-3`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-roundawayfromzero)

### Number.RoundDown

Rounds down.

```powerquery
Number.RoundDown(number as nullable number, optional digits as nullable number) as nullable number
```

**Example:**

```powerquery
Number.RoundDown(-2.1)
```

Result: `-3`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-rounddown)

### Number.RoundTowardZero

Rounds toward zero.

```powerquery
Number.RoundTowardZero(number as nullable number, optional digits as nullable number) as nullable number
```

**Example:**

```powerquery
Number.RoundTowardZero(-2.9)
```

Result: `-2`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-roundtowardzero)

### Number.RoundUp

Rounds up.

```powerquery
Number.RoundUp(number as nullable number, optional digits as nullable number) as nullable number
```

**Example:**

```powerquery
Number.RoundUp(2.1)
```

Result: `3`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-roundup)

### Number.Sign

1, 0 or -1 for positive, zero or negative.

```powerquery
Number.Sign(number as nullable number) as nullable number
```

**Example:**

```powerquery
Number.Sign(-5)
```

Result: `-1`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-sign)

### Number.Sin

Sine of an angle in radians.

```powerquery
Number.Sin(number as nullable number) as nullable number
```

**Example:**

```powerquery
Number.Sin(Number.PI / 2)
```

Result: `1`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-sin)

### Number.Sinh

Hyperbolic sine.

```powerquery
Number.Sinh(number as nullable number) as nullable number
```

**Example:**

```powerquery
Number.Sinh(1)
```

Result: `1.1752`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-sinh)

### Number.Sqrt

Square root.

```powerquery
Number.Sqrt(number as nullable number) as nullable number
```

**Example:**

```powerquery
Number.Sqrt(16)
```

Result: `4`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-sqrt)

### Number.Tan

Tangent of an angle in radians.

```powerquery
Number.Tan(number as nullable number) as nullable number
```

**Example:**

```powerquery
Number.Tan(0)
```

Result: `0`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-tan)

### Number.Tanh

Hyperbolic tangent.

```powerquery
Number.Tanh(number as nullable number) as nullable number
```

**Example:**

```powerquery
Number.Tanh(1)
```

Result: `0.761594`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-tanh)

### Number.ToText

Writes a number as text in a set format.

```powerquery
Number.ToText(
    number as nullable number,
    optional format as nullable text,
    optional culture as nullable text
) as nullable text
```

**Example:**

```powerquery
Number.ToText(1234.5, "N2", "en-US")
```

Result: `"1,234.50"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/number-totext)

### Percentage.From

Turns a value into a percentage. Reads text such as "12.3%".

```powerquery
Percentage.From(value as any, optional culture as nullable text) as nullable number
```

**Example:**

```powerquery
Percentage.From("12.5%")
```

Result: `0.125`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/percentage-from)

### Single.From

Turns a value into a single-precision number.

```powerquery
Single.From(value as any, optional culture as nullable text) as nullable number
```

**Example:**

```powerquery
Single.From("4.5")
```

Result: `4.5`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/single-from)
