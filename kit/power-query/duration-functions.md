# Power Query: duration functions

`optional` means you can leave the argument out. `nullable` means it can be null.

### Duration.Days

Days part of a duration. Subtract two dates to get a duration.

```powerquery
Duration.Days(duration as nullable duration) as nullable number
```

**Example:**

```powerquery
Duration.Days(#date(2025, 3, 1) - #date(2025, 1, 1))
```

Result: `59`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/duration-days)

### Duration.From

Turns a value into a duration.

```powerquery
Duration.From(value as any) as nullable duration
```

**Example:**

```powerquery
Duration.From(1.5)
```

Result: `1.12:00:00`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/duration-from)

### Duration.FromText

Reads text as a duration.

```powerquery
Duration.FromText(text as nullable text) as nullable duration
```

**Example:**

```powerquery
Duration.FromText("2.05:30:00")
```

Result: `2.05:30:00`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/duration-fromtext)

### Duration.Hours

Hours part of a duration, not the total.

```powerquery
Duration.Hours(duration as nullable duration) as nullable number
```

**Example:**

```powerquery
Duration.Hours(#duration(2, 5, 30, 0))
```

Result: `5`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/duration-hours)

### Duration.Minutes

Minutes part of a duration, not the total.

```powerquery
Duration.Minutes(duration as nullable duration) as nullable number
```

**Example:**

```powerquery
Duration.Minutes(#duration(2, 5, 30, 0))
```

Result: `30`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/duration-minutes)

### Duration.Seconds

Seconds part of a duration, not the total.

```powerquery
Duration.Seconds(duration as nullable duration) as nullable number
```

**Example:**

```powerquery
Duration.Seconds(#duration(0, 0, 0, 90))
```

Result: `30`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/duration-seconds)

### Duration.ToRecord

Splits a duration into a record.

```powerquery
Duration.ToRecord(duration as duration) as record
```

**Example:**

```powerquery
Duration.ToRecord(#duration(2, 5, 30, 0))
```

Result: `[Days = 2, Hours = 5, Minutes = 30, Seconds = 0]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/duration-torecord)

### Duration.TotalDays

Whole duration in days, with decimals.

```powerquery
Duration.TotalDays(duration as nullable duration) as nullable number
```

**Example:**

```powerquery
Duration.TotalDays(#duration(1, 12, 0, 0))
```

Result: `1.5`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/duration-totaldays)

### Duration.TotalHours

Whole duration in hours, with decimals.

```powerquery
Duration.TotalHours(duration as nullable duration) as nullable number
```

**Example:**

```powerquery
Duration.TotalHours(#duration(1, 12, 0, 0))
```

Result: `36`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/duration-totalhours)

### Duration.TotalMinutes

Whole duration in minutes, with decimals.

```powerquery
Duration.TotalMinutes(duration as nullable duration) as nullable number
```

**Example:**

```powerquery
Duration.TotalMinutes(#duration(0, 1, 30, 0))
```

Result: `90`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/duration-totalminutes)

### Duration.TotalSeconds

Whole duration in seconds, with decimals.

```powerquery
Duration.TotalSeconds(duration as nullable duration) as nullable number
```

**Example:**

```powerquery
Duration.TotalSeconds(#duration(0, 0, 1, 30))
```

Result: `90`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/duration-totalseconds)

### Duration.ToText

Writes a duration as text.

```powerquery
Duration.ToText(duration as nullable duration, optional format as nullable text) as nullable text
```

**Example:**

```powerquery
Duration.ToText(#duration(2, 5, 30, 0))
```

Result: `"2.05:30:00"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/duration-totext)

### #duration

Writes a duration directly: days, hours, minutes, seconds.

```powerquery
#duration(
    days as number,
    hours as number,
    minutes as number,
    seconds as number
) as duration
```

**Example:**

```powerquery
#duration(2, 5, 30, 0)
```

Result: `2.05:30:00`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/sharpduration)
