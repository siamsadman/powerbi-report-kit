# Power Query: dateTime functions

`optional` means you can leave the argument out. `nullable` means it can be null.

### DateTime.AddZone

Adds a time zone to a date and time.

```powerquery
DateTime.AddZone(
    dateTime as nullable datetime,
    timezoneHours as number,
    optional timezoneMinutes as nullable number
) as nullable datetimezone
```

**Example:**

```powerquery
DateTime.AddZone(#datetime(2025, 3, 31, 14, 30, 0), 6)
```

Result: `2025-03-31 14:30:00 +06:00`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetime-addzone)

### DateTime.Date

Date part of a date and time.

```powerquery
DateTime.Date(dateTime as any) as nullable date
```

**Example:**

```powerquery
DateTime.Date(#datetime(2025, 3, 31, 14, 30, 0))
```

Result: `2025-03-31`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetime-date)

### DateTime.FixedLocalNow

Current date and time, the same value throughout the query.

```powerquery
DateTime.FixedLocalNow() as datetime
```

**Example:**

```powerquery
DateTime.FixedLocalNow() = DateTime.FixedLocalNow()
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetime-fixedlocalnow)

### DateTime.From

Turns a value into a date and time.

```powerquery
DateTime.From(value as any, optional culture as nullable text) as nullable datetime
```

**Example:**

```powerquery
DateTime.From(#date(2025, 3, 31))
```

Result: `2025-03-31 00:00:00`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetime-from)

### DateTime.FromFileTime

Turns a Windows file time number into local date and time.

```powerquery
DateTime.FromFileTime(fileTime as nullable number) as nullable datetime
```

**Example:**

```powerquery
DateTime.FromFileTime(133000000000000000)
```

Result: `2022-06-18 10:26:40`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetime-fromfiletime)

### DateTime.FromText

Reads text as a date and time.

```powerquery
DateTime.FromText(text as nullable text, optional options as any) as nullable datetime
```

**Example:**

```powerquery
DateTime.FromText("2025-03-31T14:30")
```

Result: `2025-03-31 14:30:00`.

- **Options:** `Format`, `Culture`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetime-fromtext)

### DateTime.IsInCurrentHour

True if in the current hour.

```powerquery
DateTime.IsInCurrentHour(dateTime as any) as nullable logical
```

**Example:**

```powerquery
DateTime.IsInCurrentHour(DateTime.FixedLocalNow())
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetime-isincurrenthour)

### DateTime.IsInCurrentMinute

True if in the current minute.

```powerquery
DateTime.IsInCurrentMinute(dateTime as any) as nullable logical
```

**Example:**

```powerquery
DateTime.IsInCurrentMinute(DateTime.FixedLocalNow())
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetime-isincurrentminute)

### DateTime.IsInCurrentSecond

True if in the current second.

```powerquery
DateTime.IsInCurrentSecond(dateTime as any) as nullable logical
```

**Example:**

```powerquery
DateTime.IsInCurrentSecond(DateTime.FixedLocalNow())
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetime-isincurrentsecond)

### DateTime.IsInNextHour

True if in the next hour.

```powerquery
DateTime.IsInNextHour(dateTime as any) as nullable logical
```

**Example:**

```powerquery
DateTime.IsInNextHour(DateTime.FixedLocalNow() + #duration(0, 1, 0, 0))
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetime-isinnexthour)

### DateTime.IsInNextMinute

True if in the next minute.

```powerquery
DateTime.IsInNextMinute(dateTime as any) as nullable logical
```

**Example:**

```powerquery
DateTime.IsInNextMinute(DateTime.FixedLocalNow() + #duration(0, 0, 1, 0))
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetime-isinnextminute)

### DateTime.IsInNextNHours

True if in the next few hours, not counting the current one.

```powerquery
DateTime.IsInNextNHours(dateTime as any, hours as number) as nullable logical
```

**Example:**

```powerquery
DateTime.IsInNextNHours(DateTime.FixedLocalNow() + #duration(0, 2, 0, 0), 3)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetime-isinnextnhours)

### DateTime.IsInNextNMinutes

True if in the next few minutes, not counting the current one.

```powerquery
DateTime.IsInNextNMinutes(dateTime as any, minutes as number) as nullable logical
```

**Example:**

```powerquery
DateTime.IsInNextNMinutes(DateTime.FixedLocalNow() + #duration(0, 0, 2, 0), 3)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetime-isinnextnminutes)

### DateTime.IsInNextNSeconds

True if in the next few seconds, not counting the current one.

```powerquery
DateTime.IsInNextNSeconds(dateTime as any, seconds as number) as nullable logical
```

**Example:**

```powerquery
DateTime.IsInNextNSeconds(DateTime.FixedLocalNow() + #duration(0, 0, 0, 2), 3)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetime-isinnextnseconds)

### DateTime.IsInNextSecond

True if in the next second.

```powerquery
DateTime.IsInNextSecond(dateTime as any) as nullable logical
```

**Example:**

```powerquery
DateTime.IsInNextSecond(DateTime.FixedLocalNow() + #duration(0, 0, 0, 1))
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetime-isinnextsecond)

### DateTime.IsInPreviousHour

True if in the previous hour.

```powerquery
DateTime.IsInPreviousHour(dateTime as any) as nullable logical
```

**Example:**

```powerquery
DateTime.IsInPreviousHour(DateTime.FixedLocalNow() - #duration(0, 1, 0, 0))
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetime-isinprevioushour)

### DateTime.IsInPreviousMinute

True if in the previous minute.

```powerquery
DateTime.IsInPreviousMinute(dateTime as any) as nullable logical
```

**Example:**

```powerquery
DateTime.IsInPreviousMinute(DateTime.FixedLocalNow() - #duration(0, 0, 1, 0))
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetime-isinpreviousminute)

### DateTime.IsInPreviousNHours

True if in the last few hours, not counting the current one.

```powerquery
DateTime.IsInPreviousNHours(dateTime as any, hours as number) as nullable logical
```

**Example:**

```powerquery
DateTime.IsInPreviousNHours(DateTime.FixedLocalNow() - #duration(0, 2, 0, 0), 3)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetime-isinpreviousnhours)

### DateTime.IsInPreviousNMinutes

True if in the last few minutes, not counting the current one.

```powerquery
DateTime.IsInPreviousNMinutes(dateTime as any, minutes as number) as nullable logical
```

**Example:**

```powerquery
DateTime.IsInPreviousNMinutes(DateTime.FixedLocalNow() - #duration(0, 0, 2, 0), 3)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetime-isinpreviousnminutes)

### DateTime.IsInPreviousNSeconds

True if in the last few seconds, not counting the current one.

```powerquery
DateTime.IsInPreviousNSeconds(dateTime as any, seconds as number) as nullable logical
```

**Example:**

```powerquery
DateTime.IsInPreviousNSeconds(DateTime.FixedLocalNow() - #duration(0, 0, 0, 2), 3)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetime-isinpreviousnseconds)

### DateTime.IsInPreviousSecond

True if in the previous second.

```powerquery
DateTime.IsInPreviousSecond(dateTime as any) as nullable logical
```

**Example:**

```powerquery
DateTime.IsInPreviousSecond(DateTime.FixedLocalNow() - #duration(0, 0, 0, 1))
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetime-isinprevioussecond)

### DateTime.LocalNow

Current date and time. May change during the query. Online, such as in the Power BI service, this is UTC.

```powerquery
DateTime.LocalNow() as datetime
```

**Example:**

```powerquery
DateTime.LocalNow()
```

Changes each time, for example `2026-12-13 13:23:33.3263033`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetime-localnow)

### DateTime.Time

Time part of a date and time.

```powerquery
DateTime.Time(dateTime as any) as nullable time
```

**Example:**

```powerquery
DateTime.Time(#datetime(2025, 3, 31, 14, 30, 0))
```

Result: `14:30:00`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetime-time)

### DateTime.ToRecord

Splits a date and time into a record.

```powerquery
DateTime.ToRecord(dateTime as datetime) as record
```

**Example:**

```powerquery
DateTime.ToRecord(#datetime(2025, 3, 31, 14, 30, 0))
```

Result: `[Year = 2025, Month = 3, Day = 31, Hour = 14, Minute = 30, Second = 0]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetime-torecord)

### DateTime.ToText

Writes a date and time as text in a set format.

```powerquery
DateTime.ToText(
    dateTime as nullable datetime,
    optional options as any,
    optional culture as nullable text
) as nullable text
```

**Example:**

```powerquery
DateTime.ToText(#datetime(2025, 3, 31, 14, 30, 0), [Format = "yyyy-MM-dd HH:mm", Culture = "en-US"])
```

Result: `"2025-03-31 14:30"`.

- **Options:** `Format`, `Culture`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/datetime-totext)

### #datetime

Writes a date and time directly.

```powerquery
#datetime(
    year as number,
    month as number,
    day as number,
    hour as number,
    minute as number,
    second as number
) as datetime
```

**Example:**

```powerquery
#datetime(2025, 3, 31, 14, 30, 0)
```

Result: `2025-03-31 14:30:00`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/sharpdatetime)
