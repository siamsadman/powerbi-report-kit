# Power Query: time functions

`optional` means you can leave the argument out. `nullable` means it can be null.

### Time.EndOfHour

Last moment of the hour.

```powerquery
Time.EndOfHour(dateTime as any) as any
```

**Example:**

```powerquery
Time.EndOfHour(#datetime(2025, 3, 31, 14, 30, 0))
```

Result: `2025-03-31 14:59:59.9999999`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/time-endofhour)

### Time.From

Turns a value into a time.

```powerquery
Time.From(value as any, optional culture as nullable text) as nullable time
```

**Example:**

```powerquery
Time.From(#datetime(2025, 3, 31, 14, 30, 0))
```

Result: `14:30:00`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/time-from)

### Time.FromText

Reads text as a time.

```powerquery
Time.FromText(text as nullable text, optional options as any) as nullable time
```

**Example:**

```powerquery
Time.FromText("2:30 PM", "en-US")
```

Result: `14:30:00`.

- **Options:** `Format`, `Culture`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/time-fromtext)

### Time.Hour

Hour part.

```powerquery
Time.Hour(dateTime as any) as nullable number
```

**Example:**

```powerquery
Time.Hour(#time(14, 30, 5))
```

Result: `14`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/time-hour)

### Time.Minute

Minute part.

```powerquery
Time.Minute(dateTime as any) as nullable number
```

**Example:**

```powerquery
Time.Minute(#time(14, 30, 5))
```

Result: `30`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/time-minute)

### Time.Second

Second part.

```powerquery
Time.Second(dateTime as any) as nullable number
```

**Example:**

```powerquery
Time.Second(#time(14, 30, 5))
```

Result: `5`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/time-second)

### Time.StartOfHour

First moment of the hour.

```powerquery
Time.StartOfHour(dateTime as any) as any
```

**Example:**

```powerquery
Time.StartOfHour(#time(14, 30, 5))
```

Result: `14:00:00`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/time-startofhour)

### Time.ToRecord

Splits a time into a record.

```powerquery
Time.ToRecord(time as time) as record
```

**Example:**

```powerquery
Time.ToRecord(#time(14, 30, 5))
```

Result: `[Hour = 14, Minute = 30, Second = 5]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/time-torecord)

### Time.ToText

Writes a time as text in a set format.

```powerquery
Time.ToText(
    time as nullable time,
    optional options as any,
    optional culture as nullable text
) as nullable text
```

**Example:**

```powerquery
Time.ToText(#time(14, 30, 5), [Format = "HH:mm", Culture = "en-US"])
```

Result: `"14:30"`.

- **Options:** `Format`, `Culture`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/time-totext)

### #time

Writes a time directly: hour, minute, second.

```powerquery
#time(
    hour as number,
    minute as number,
    second as number
) as time
```

**Example:**

```powerquery
#time(14, 30, 5)
```

Result: `14:30:05`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/sharptime)
