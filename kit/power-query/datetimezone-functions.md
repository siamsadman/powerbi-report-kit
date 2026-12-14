# Power Query: dateTimeZone functions

`optional` means you can leave the argument out. `nullable` means it can be null.

### DateTimeZone.FixedLocalNow

Current local date and time with time zone, the same value throughout the query.

```powerquery
DateTimeZone.FixedLocalNow() as datetimezone
```

**Example:**

```powerquery
DateTimeZone.FixedLocalNow() = DateTimeZone.FixedLocalNow()
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetimezone-fixedlocalnow)

### DateTimeZone.FixedUtcNow

Current UTC date and time, the same value throughout the query.

```powerquery
DateTimeZone.FixedUtcNow() as datetimezone
```

**Example:**

```powerquery
DateTimeZone.FixedUtcNow() = DateTimeZone.FixedUtcNow()
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetimezone-fixedutcnow)

### DateTimeZone.From

Turns a value into a date and time with time zone.

```powerquery
DateTimeZone.From(value as any, optional culture as nullable text) as nullable datetimezone
```

**Example:**

```powerquery
DateTimeZone.From("2025-03-31T14:30:00+02:00")
```

Result: `2025-03-31 14:30:00 +02:00`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetimezone-from)

### DateTimeZone.FromFileTime

Turns a Windows file time number into local date and time with time zone.

```powerquery
DateTimeZone.FromFileTime(fileTime as nullable number) as nullable datetimezone
```

**Example:**

```powerquery
DateTimeZone.ToUtc(DateTimeZone.FromFileTime(133000000000000000))
```

Result: `2022-06-18 04:26:40 +00:00`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetimezone-fromfiletime)

### DateTimeZone.FromText

Reads text as a date and time with time zone.

```powerquery
DateTimeZone.FromText(text as nullable text, optional options as any) as nullable datetimezone
```

**Example:**

```powerquery
DateTimeZone.FromText("2025-03-31T14:30:00+02:00")
```

Result: `2025-03-31 14:30:00 +02:00`.

- **Options:** `Format`, `Culture`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetimezone-fromtext)

### DateTimeZone.LocalNow

Current local date and time with time zone.

```powerquery
DateTimeZone.LocalNow() as datetimezone
```

**Example:**

```powerquery
DateTimeZone.LocalNow()
```

Changes each time, for example `2026-12-13 13:23:33.3323029 +06:00`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetimezone-localnow)

### DateTimeZone.RemoveZone

Drops the time zone.

```powerquery
DateTimeZone.RemoveZone(dateTimeZone as nullable datetimezone) as nullable datetime
```

**Example:**

```powerquery
DateTimeZone.RemoveZone(#datetimezone(2025, 3, 31, 14, 30, 0, 2, 0))
```

Result: `2025-03-31 14:30:00`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetimezone-removezone)

### DateTimeZone.SwitchZone

Converts to another time zone offset. Doesn't handle daylight saving by itself.

```powerquery
DateTimeZone.SwitchZone(
    dateTimeZone as nullable datetimezone,
    timezoneHours as number,
    optional timezoneMinutes as nullable number
) as nullable datetimezone
```

**Example:**

```powerquery
DateTimeZone.SwitchZone(#datetimezone(2025, 3, 31, 14, 30, 0, 2, 0), 5)
```

Result: `2025-03-31 17:30:00 +05:00`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetimezone-switchzone)

### DateTimeZone.ToLocal

Converts to the local time zone.

```powerquery
DateTimeZone.ToLocal(dateTimeZone as nullable datetimezone) as nullable datetimezone
```

**Example:**

```powerquery
DateTimeZone.ToLocal(#datetimezone(2025, 3, 31, 14, 30, 0, 2, 0))
```

Result: `2025-03-31 18:30:00 +06:00`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetimezone-tolocal)

### DateTimeZone.ToRecord

Splits a date and time with time zone into a record.

```powerquery
DateTimeZone.ToRecord(dateTimeZone as datetimezone) as record
```

**Example:**

```powerquery
DateTimeZone.ToRecord(#datetimezone(2025, 3, 31, 14, 30, 0, 2, 0))
```

Result: `[Year = 2025, Month = 3, Day = 31, Hour = 14, Minute = 30, Second = 0, ZoneHours = 2, ZoneMinutes = 0]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetimezone-torecord)

### DateTimeZone.ToText

Writes a date and time with time zone as text.

```powerquery
DateTimeZone.ToText(
    dateTimeZone as nullable datetimezone,
    optional options as any,
    optional culture as nullable text
) as nullable text
```

**Example:**

```powerquery
DateTimeZone.ToText(#datetimezone(2025, 3, 31, 14, 30, 0, 2, 0), [Format = "yyyy-MM-dd HH:mm zzz", Culture = "en-US"])
```

Result: `"2025-03-31 14:30 +02:00"`.

- **Options:** `Format`, `Culture`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetimezone-totext)

### DateTimeZone.ToUtc

Converts to UTC.

```powerquery
DateTimeZone.ToUtc(dateTimeZone as nullable datetimezone) as nullable datetimezone
```

**Example:**

```powerquery
DateTimeZone.ToUtc(#datetimezone(2025, 3, 31, 14, 30, 0, 2, 0))
```

Result: `2025-03-31 12:30:00 +00:00`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetimezone-toutc)

### DateTimeZone.UtcNow

Current UTC date and time.

```powerquery
DateTimeZone.UtcNow() as datetimezone
```

**Example:**

```powerquery
DateTimeZone.UtcNow()
```

Changes each time, for example `2026-12-13 07:23:33.3363027 +00:00`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetimezone-utcnow)

### DateTimeZone.ZoneHours

Hours part of the time zone offset.

```powerquery
DateTimeZone.ZoneHours(dateTimeZone as nullable datetimezone) as nullable number
```

**Example:**

```powerquery
DateTimeZone.ZoneHours(#datetimezone(2025, 3, 31, 14, 30, 0, 5, 30))
```

Result: `5`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetimezone-zonehours)

### DateTimeZone.ZoneMinutes

Minutes part of the time zone offset.

```powerquery
DateTimeZone.ZoneMinutes(dateTimeZone as nullable datetimezone) as nullable number
```

**Example:**

```powerquery
DateTimeZone.ZoneMinutes(#datetimezone(2025, 3, 31, 14, 30, 0, 5, 30))
```

Result: `30`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetimezone-zoneminutes)

### #datetimezone

Writes a date and time with time zone directly.

```powerquery
#datetimezone(
    year as number,
    month as number,
    day as number,
    hour as number,
    minute as number,
    second as number,
    offsetHours as number,
    offsetMinutes as number
) as datetimezone
```

**Example:**

```powerquery
#datetimezone(2025, 3, 31, 14, 30, 0, 2, 0)
```

Result: `2025-03-31 14:30:00 +02:00`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/sharpdatetimezone)
