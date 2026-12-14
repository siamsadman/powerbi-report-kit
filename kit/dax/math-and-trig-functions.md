# DAX: math and trig functions

Where no limits are noted, a function works in calculated columns, calculated tables, measures and visual calculations. Each "Page" link opens the Microsoft page, with examples and full details.

### ABS

Number without its sign.

```dax
ABS(<number>)
```

**Example:**

```dax
ABS(-5)
```

Result: `5`.

- [Page](https://learn.microsoft.com/en-us/dax/abs-function-dax)

### ACOS

Arccosine, in radians.

```dax
ACOS(number)
```

**Example:**

```dax
ACOS(0.5)
```

Result: `1.0472`.

- [Page](https://learn.microsoft.com/en-us/dax/acos-function-dax)

### ACOSH

Inverse hyperbolic cosine.

```dax
ACOSH(number)
```

**Example:**

```dax
ACOSH(2)
```

Result: `1.31696`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/acosh-function-dax)

### ACOT

Arccotangent, in radians.

```dax
ACOT(number)
```

**Example:**

```dax
ACOT(1)
```

Result: `0.785398`.

- [Page](https://learn.microsoft.com/en-us/dax/acot-function-dax)

### ACOTH

Inverse hyperbolic cotangent.

```dax
ACOTH(number)
```

**Example:**

```dax
ACOTH(2)
```

Result: `0.549306`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/acoth-function-dax)

### ASIN

Arcsine, in radians.

```dax
ASIN(number)
```

**Example:**

```dax
ASIN(0.5)
```

Result: `0.523599`.

- [Page](https://learn.microsoft.com/en-us/dax/asin-function-dax)

### ASINH

Inverse hyperbolic sine.

```dax
ASINH(number)
```

**Example:**

```dax
ASINH(1)
```

Result: `0.881374`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/asinh-function-dax)

### ATAN

Arctangent, in radians.

```dax
ATAN(number)
```

**Example:**

```dax
ATAN(1)
```

Result: `0.785398`.

- [Page](https://learn.microsoft.com/en-us/dax/atan-function-dax)

### ATANH

Inverse hyperbolic tangent.

```dax
ATANH(number)
```

**Example:**

```dax
ATANH(0.5)
```

Result: `0.549306`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/atanh-function-dax)

### CEILING

Rounds up to a multiple you give.

```dax
CEILING(<number>, <significance>)
```

**Example:**

```dax
CEILING(12.3, 5)
```

Result: `15`.

- [Page](https://learn.microsoft.com/en-us/dax/ceiling-function-dax)

### CONVERT

Changes a value to another data type.

```dax
CONVERT(<Expression>, <Datatype>)
```

**Example:**

```dax
CONVERT("12", INTEGER) + 1
```

Result: `13`.

- **Options:** `datatype`: BOOLEAN, CURRENCY, DATETIME, DOUBLE, INTEGER, STRING.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/convert-function-dax)

### COS

Cosine of an angle in radians.

```dax
COS(number)
```

**Example:**

```dax
COS(PI())
```

Result: `-1`.

- [Page](https://learn.microsoft.com/en-us/dax/cos-function-dax)

### COSH

Hyperbolic cosine.

```dax
COSH(number)
```

**Example:**

```dax
COSH(1)
```

Result: `1.54308`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/cosh-function-dax)

### COT

Cotangent of an angle in radians.

```dax
COT (<number>)
```

**Example:**

```dax
COT(1)
```

Result: `0.642093`.

- [Page](https://learn.microsoft.com/en-us/dax/cot-function-dax)

### COTH

Hyperbolic cotangent.

```dax
COTH (<number>)
```

**Example:**

```dax
COTH(1)
```

Result: `1.31304`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/coth-function-dax)

### CURRENCY

Changes a value to fixed decimal.

```dax
CURRENCY(<value>)
```

**Example:**

```dax
CURRENCY(1.23456789)
```

Result: `1.2346`.

- [Page](https://learn.microsoft.com/en-us/dax/currency-function-dax)

### DEGREES

Changes radians to degrees.

```dax
DEGREES(angle)
```

**Example:**

```dax
DEGREES(PI())
```

Result: `180`.

- [Page](https://learn.microsoft.com/en-us/dax/degrees-function-dax)

### DIVIDE

Divides safely: gives blank, or a value you choose, when dividing by zero.

```dax
DIVIDE(<numerator>, <denominator> [,<alternateresult>])
```

**Example:**

```dax
DIVIDE(10, 0, 0)
```

Result: `0`.

- [Page](https://learn.microsoft.com/en-us/dax/divide-function-dax)

### EVEN

Rounds up to the next even whole number.

```dax
EVEN(number)
```

**Example:**

```dax
EVEN(3)
```

Result: `4`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/even-function-dax)

### EXP

e raised to a power.

```dax
EXP(<number>)
```

**Example:**

```dax
EXP(1)
```

Result: `2.71828`.

- [Page](https://learn.microsoft.com/en-us/dax/exp-function-dax)

### FACT

Factorial of a number.

```dax
FACT(<number>)
```

**Example:**

```dax
FACT(5)
```

Result: `120`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/fact-function-dax)

### FLOOR

Rounds down, toward zero, to a multiple you give.

```dax
FLOOR(<number>, <significance>)
```

**Example:**

```dax
FLOOR(12.3, 5)
```

Result: `10`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/floor-function-dax)

### GCD

Greatest common divisor.

```dax
GCD(number1, number2)
```

**Example:**

```dax
GCD(12, 18)
```

Result: `6`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/gcd-function-dax)

### INT

Rounds down to a whole number. Negative numbers move away from zero.

```dax
INT(<number>)
```

**Example:**

```dax
INT(-4.3)
```

Result: `-5`.

- [Page](https://learn.microsoft.com/en-us/dax/int-function-dax)

### ISO.CEILING

Rounds up to a multiple, ignoring the multiple's sign.

```dax
ISO.CEILING(<number>[, <significance>])
```

**Example:**

```dax
ISO.CEILING(-4.3)
```

Result: `-4`.

- [Page](https://learn.microsoft.com/en-us/dax/iso-ceiling-function-dax)

### LCM

Least common multiple.

```dax
LCM(number1, number2)
```

**Example:**

```dax
LCM(4, 6)
```

Result: `12`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/lcm-function-dax)

### LN

Natural logarithm.

```dax
LN(<number>)
```

**Example:**

```dax
LN(10)
```

Result: `2.30259`.

- [Page](https://learn.microsoft.com/en-us/dax/ln-function-dax)

### LOG

Logarithm in a base you choose. Base 10 if left out.

```dax
LOG(<number>,<base>)
```

**Example:**

```dax
LOG(8, 2)
```

Result: `3`.

- [Page](https://learn.microsoft.com/en-us/dax/log-function-dax)

### LOG10

Base-10 logarithm.

```dax
LOG10(<number>)
```

**Example:**

```dax
LOG10(1000)
```

Result: `3`.

- [Page](https://learn.microsoft.com/en-us/dax/log10-function-dax)

### MOD

Remainder after division. Takes the divisor's sign.

```dax
MOD(<number>, <divisor>)
```

**Example:**

```dax
MOD(17, 5)
```

Result: `2`.

- [Page](https://learn.microsoft.com/en-us/dax/mod-function-dax)

### MROUND

Rounds to the nearest multiple you give.

```dax
MROUND(<number>, <multiple>)
```

**Example:**

```dax
MROUND(17, 5)
```

Result: `15`.

- [Page](https://learn.microsoft.com/en-us/dax/mround-function-dax)

### ODD

Rounds up to the next odd whole number.

```dax
ODD(number)
```

**Example:**

```dax
ODD(4)
```

Result: `5`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/odd-function-dax)

### PI

The number pi.

```dax
PI()
```

**Example:**

```dax
PI()
```

Result: `3.14159`.

- [Page](https://learn.microsoft.com/en-us/dax/pi-function-dax)

### POWER

Raises a number to a power.

```dax
POWER(<number>, <power>)
```

**Example:**

```dax
POWER(2, 10)
```

Result: `1024`.

- [Page](https://learn.microsoft.com/en-us/dax/power-function-dax)

### QUOTIENT

Whole-number part of a division.

```dax
QUOTIENT(<numerator>, <denominator>)
```

**Example:**

```dax
QUOTIENT(17, 5)
```

Result: `3`.

- [Page](https://learn.microsoft.com/en-us/dax/quotient-function-dax)

### RADIANS

Changes degrees to radians.

```dax
RADIANS(angle)
```

**Example:**

```dax
RADIANS(180)
```

Result: `3.14159`.

- [Page](https://learn.microsoft.com/en-us/dax/radians-function-dax)

### RAND

Random number from 0 up to, but not including, 1. Changes on each recalculation.

```dax
RAND()
```

**Example:**

```dax
RAND()
```

Changes each time, for example `0.118006`.

- [Page](https://learn.microsoft.com/en-us/dax/rand-function-dax)

### RANDBETWEEN

Random whole number between two numbers.

```dax
RANDBETWEEN(<bottom>,<top>)
```

**Example:**

```dax
RANDBETWEEN(1, 6)
```

Changes each time, for example `2`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/randbetween-function-dax)

### ROUND

Rounds to a number of decimal places.

```dax
ROUND(<number>, <num_digits>)
```

**Example:**

```dax
ROUND(2.345, 2)
```

Result: `2.35`.

- [Page](https://learn.microsoft.com/en-us/dax/round-function-dax)

### ROUNDDOWN

Rounds toward zero to a number of decimal places.

```dax
ROUNDDOWN(<number>, <num_digits>)
```

**Example:**

```dax
ROUNDDOWN(2.349, 2)
```

Result: `2.34`.

- [Page](https://learn.microsoft.com/en-us/dax/rounddown-function-dax)

### ROUNDUP

Rounds away from zero to a number of decimal places.

```dax
ROUNDUP(<number>, <num_digits>)
```

**Example:**

```dax
ROUNDUP(2.341, 2)
```

Result: `2.35`.

- [Page](https://learn.microsoft.com/en-us/dax/roundup-function-dax)

### SIGN

1 if positive, 0 if zero, -1 if negative.

```dax
SIGN(<number>)
```

**Example:**

```dax
SIGN(-5)
```

Result: `-1`.

- [Page](https://learn.microsoft.com/en-us/dax/sign-function-dax)

### SIN

Sine of an angle in radians.

```dax
SIN(number)
```

**Example:**

```dax
SIN(PI() / 2)
```

Result: `1`.

- [Page](https://learn.microsoft.com/en-us/dax/sin-function-dax)

### SINH

Hyperbolic sine.

```dax
SINH(number)
```

**Example:**

```dax
SINH(1)
```

Result: `1.1752`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/sinh-function-dax)

### SQRT

Square root.

```dax
SQRT(<number>)
```

**Example:**

```dax
SQRT(16)
```

Result: `4`.

- [Page](https://learn.microsoft.com/en-us/dax/sqrt-function-dax)

### SQRTPI

Square root of a number times pi.

```dax
SQRTPI(number)
```

**Example:**

```dax
SQRTPI(1)
```

Result: `1.77245`.

- [Page](https://learn.microsoft.com/en-us/dax/sqrtpi-function-dax)

### TAN

Tangent of an angle in radians.

```dax
TAN(number)
```

**Example:**

```dax
TAN(PI() / 4)
```

Result: `1`.

- [Page](https://learn.microsoft.com/en-us/dax/tan-function-dax)

### TANH

Hyperbolic tangent.

```dax
TANH(number)
```

**Example:**

```dax
TANH(1)
```

Result: `0.761594`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/tanh-function-dax)

### TRUNC

Cuts off decimals without rounding.

```dax
TRUNC(<number>,<num_digits>)
```

**Example:**

```dax
TRUNC(-4.3)
```

Result: `-4`.

- [Page](https://learn.microsoft.com/en-us/dax/trunc-function-dax)
