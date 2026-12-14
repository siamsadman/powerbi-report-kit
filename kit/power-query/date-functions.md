# Power Query: date functions

`optional` means you can leave the argument out. `nullable` means it can be null.

### Date.AddDays

Moves a date by days. Use a negative number to go back.

```powerquery
Date.AddDays(dateTime as any, numberOfDays as number) as any
```

**Example:**

```powerquery
Date.AddDays(#date(2025, 1, 30), 3)
```

Result: `2025-02-02`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-adddays)

### Date.AddMonths

Moves a date by months. Use a negative number to go back.

```powerquery
Date.AddMonths(dateTime as any, numberOfMonths as number) as any
```

**Example:**

```powerquery
Date.AddMonths(#date(2025, 1, 31), 1)
```

Result: `2025-02-28`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-addmonths)

### Date.AddQuarters

Moves a date by quarters. Use a negative number to go back.

```powerquery
Date.AddQuarters(dateTime as any, numberOfQuarters as number) as any
```

**Example:**

```powerquery
Date.AddQuarters(#date(2025, 1, 15), 1)
```

Result: `2025-04-15`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-addquarters)

### Date.AddWeeks

Moves a date by weeks. Use a negative number to go back.

```powerquery
Date.AddWeeks(dateTime as any, numberOfWeeks as number) as any
```

**Example:**

```powerquery
Date.AddWeeks(#date(2025, 1, 15), -1)
```

Result: `2025-01-08`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-addweeks)

### Date.AddYears

Moves a date by years. Use a negative number to go back.

```powerquery
Date.AddYears(dateTime as any, numberOfYears as number) as any
```

**Example:**

```powerquery
Date.AddYears(#date(2024, 2, 29), 1)
```

Result: `2025-02-28`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-addyears)

### Date.Day

Day of the month.

```powerquery
Date.Day(dateTime as any) as nullable number
```

**Example:**

```powerquery
Date.Day(#date(2025, 3, 31))
```

Result: `31`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-day)

### Date.DayOfWeek

Day of the week from 0 to 6. Set the first day, or it depends on the computer's language.

```powerquery
Date.DayOfWeek(dateTime as any, optional firstDayOfWeek as nullable number) as nullable number
```

**Example:**

```powerquery
Date.DayOfWeek(#date(2025, 3, 31), Day.Monday)
```

Result: `0`.

- **Values:** [Day.Type](enumerations.md#daytype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-dayofweek)

### Date.DayOfWeekName

Name of the day.

```powerquery
Date.DayOfWeekName(date as any, optional culture as nullable text) as nullable text
```

**Example:**

```powerquery
Date.DayOfWeekName(#date(2025, 3, 31), "en-US")
```

Result: `"Monday"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-dayofweekname)

### Date.DayOfYear

Day number in the year.

```powerquery
Date.DayOfYear(dateTime as any) as nullable number
```

**Example:**

```powerquery
Date.DayOfYear(#date(2025, 3, 31))
```

Result: `90`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-dayofyear)

### Date.DaysInMonth

Number of days in the date's month.

```powerquery
Date.DaysInMonth(dateTime as any) as nullable number
```

**Example:**

```powerquery
Date.DaysInMonth(#date(2024, 2, 1))
```

Result: `29`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-daysinmonth)

### Date.EndOfDay

Last moment of the day.

```powerquery
Date.EndOfDay(dateTime as any) as any
```

**Example:**

```powerquery
Date.EndOfDay(#datetime(2025, 3, 31, 14, 30, 0))
```

Result: `2025-03-31 23:59:59.9999999`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-endofday)

### Date.EndOfMonth

Last moment of the month.

```powerquery
Date.EndOfMonth(dateTime as any) as any
```

**Example:**

```powerquery
Date.EndOfMonth(#date(2025, 2, 10))
```

Result: `2025-02-28`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-endofmonth)

### Date.EndOfQuarter

Last moment of the quarter.

```powerquery
Date.EndOfQuarter(dateTime as any) as any
```

**Example:**

```powerquery
Date.EndOfQuarter(#date(2025, 2, 10))
```

Result: `2025-03-31`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-endofquarter)

### Date.EndOfWeek

Last moment of the week.

```powerquery
Date.EndOfWeek(dateTime as any, optional firstDayOfWeek as nullable number) as any
```

**Example:**

```powerquery
Date.EndOfWeek(#date(2025, 2, 12), Day.Monday)
```

Result: `2025-02-16`.

- **Values:** [Day.Type](enumerations.md#daytype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-endofweek)

### Date.EndOfYear

Last moment of the year.

```powerquery
Date.EndOfYear(dateTime as any) as any
```

**Example:**

```powerquery
Date.EndOfYear(#date(2025, 2, 10))
```

Result: `2025-12-31`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-endofyear)

### Date.From

Turns a value into a date.

```powerquery
Date.From(value as any, optional culture as nullable text) as nullable date
```

**Example:**

```powerquery
Date.From(#datetime(2025, 3, 31, 14, 30, 0))
```

Result: `2025-03-31`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-from)

### Date.FromText

Reads text as a date. Give the format and culture to avoid day/month mix-ups.

```powerquery
Date.FromText(text as nullable text, optional options as any) as nullable date
```

**Example:**

```powerquery
Date.FromText("31/03/2025", [Format = "dd/MM/yyyy", Culture = "en-GB"])
```

Result: `2025-03-31`.

- **Options:** `Format`, `Culture`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-fromtext)

### Date.IsInCurrentDay

True if in the current day.

```powerquery
Date.IsInCurrentDay(dateTime as any) as nullable logical
```

**Example:**

```powerquery
Date.IsInCurrentDay(DateTime.LocalNow())
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-isincurrentday)

### Date.IsInCurrentMonth

True if in the current month.

```powerquery
Date.IsInCurrentMonth(dateTime as any) as nullable logical
```

**Example:**

```powerquery
Date.IsInCurrentMonth(DateTime.LocalNow())
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-isincurrentmonth)

### Date.IsInCurrentQuarter

True if in the current quarter.

```powerquery
Date.IsInCurrentQuarter(dateTime as any) as nullable logical
```

**Example:**

```powerquery
Date.IsInCurrentQuarter(DateTime.LocalNow())
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-isincurrentquarter)

### Date.IsInCurrentWeek

True if in the current week.

```powerquery
Date.IsInCurrentWeek(dateTime as any) as nullable logical
```

**Example:**

```powerquery
Date.IsInCurrentWeek(DateTime.LocalNow())
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-isincurrentweek)

### Date.IsInCurrentYear

True if in the current year.

```powerquery
Date.IsInCurrentYear(dateTime as any) as nullable logical
```

**Example:**

```powerquery
Date.IsInCurrentYear(#date(2020, 1, 1))
```

Result: `false`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-isincurrentyear)

### Date.IsInNextDay

True if in the next day.

```powerquery
Date.IsInNextDay(dateTime as any) as nullable logical
```

**Example:**

```powerquery
Date.IsInNextDay(Date.AddDays(DateTime.LocalNow(), 1))
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-isinnextday)

### Date.IsInNextMonth

True if in the next month.

```powerquery
Date.IsInNextMonth(dateTime as any) as nullable logical
```

**Example:**

```powerquery
Date.IsInNextMonth(Date.AddMonths(DateTime.LocalNow(), 1))
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-isinnextmonth)

### Date.IsInNextNDays

True if in the next few days, not counting the current one.

```powerquery
Date.IsInNextNDays(dateTime as any, days as number) as nullable logical
```

**Example:**

```powerquery
Date.IsInNextNDays(Date.AddDays(DateTime.LocalNow(), 3), 5)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-isinnextndays)

### Date.IsInNextNMonths

True if in the next few months, not counting the current one.

```powerquery
Date.IsInNextNMonths(dateTime as any, months as number) as nullable logical
```

**Example:**

```powerquery
Date.IsInNextNMonths(Date.AddMonths(DateTime.LocalNow(), 2), 3)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-isinnextnmonths)

### Date.IsInNextNQuarters

True if in the next few quarters, not counting the current one.

```powerquery
Date.IsInNextNQuarters(dateTime as any, quarters as number) as nullable logical
```

**Example:**

```powerquery
Date.IsInNextNQuarters(Date.AddQuarters(DateTime.LocalNow(), 2), 3)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-isinnextnquarters)

### Date.IsInNextNWeeks

True if in the next few weeks, not counting the current one.

```powerquery
Date.IsInNextNWeeks(dateTime as any, weeks as number) as nullable logical
```

**Example:**

```powerquery
Date.IsInNextNWeeks(Date.AddWeeks(DateTime.LocalNow(), 2), 3)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-isinnextnweeks)

### Date.IsInNextNYears

True if in the next few years, not counting the current one.

```powerquery
Date.IsInNextNYears(dateTime as any, years as number) as nullable logical
```

**Example:**

```powerquery
Date.IsInNextNYears(Date.AddYears(DateTime.LocalNow(), 2), 3)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-isinnextnyears)

### Date.IsInNextQuarter

True if in the next quarter.

```powerquery
Date.IsInNextQuarter(dateTime as any) as nullable logical
```

**Example:**

```powerquery
Date.IsInNextQuarter(Date.AddQuarters(DateTime.LocalNow(), 1))
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-isinnextquarter)

### Date.IsInNextWeek

True if in the next week.

```powerquery
Date.IsInNextWeek(dateTime as any) as nullable logical
```

**Example:**

```powerquery
Date.IsInNextWeek(Date.AddWeeks(DateTime.LocalNow(), 1))
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-isinnextweek)

### Date.IsInNextYear

True if in the next year.

```powerquery
Date.IsInNextYear(dateTime as any) as nullable logical
```

**Example:**

```powerquery
Date.IsInNextYear(Date.AddYears(DateTime.LocalNow(), 1))
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-isinnextyear)

### Date.IsInPreviousDay

True if in the previous day.

```powerquery
Date.IsInPreviousDay(dateTime as any) as nullable logical
```

**Example:**

```powerquery
Date.IsInPreviousDay(Date.AddDays(DateTime.LocalNow(), -1))
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-isinpreviousday)

### Date.IsInPreviousMonth

True if in the previous month.

```powerquery
Date.IsInPreviousMonth(dateTime as any) as nullable logical
```

**Example:**

```powerquery
Date.IsInPreviousMonth(Date.AddMonths(DateTime.LocalNow(), -1))
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-isinpreviousmonth)

### Date.IsInPreviousNDays

True if in the last few days, not counting the current one.

```powerquery
Date.IsInPreviousNDays(dateTime as any, days as number) as nullable logical
```

**Example:**

```powerquery
Date.IsInPreviousNDays(Date.AddDays(DateTime.LocalNow(), -3), 5)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-isinpreviousndays)

### Date.IsInPreviousNMonths

True if in the last few months, not counting the current one.

```powerquery
Date.IsInPreviousNMonths(dateTime as any, months as number) as nullable logical
```

**Example:**

```powerquery
Date.IsInPreviousNMonths(Date.AddMonths(DateTime.LocalNow(), -2), 3)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-isinpreviousnmonths)

### Date.IsInPreviousNQuarters

True if in the last few quarters, not counting the current one.

```powerquery
Date.IsInPreviousNQuarters(dateTime as any, quarters as number) as nullable logical
```

**Example:**

```powerquery
Date.IsInPreviousNQuarters(Date.AddQuarters(DateTime.LocalNow(), -2), 3)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-isinpreviousnquarters)

### Date.IsInPreviousNWeeks

True if in the last few weeks, not counting the current one.

```powerquery
Date.IsInPreviousNWeeks(dateTime as any, weeks as number) as nullable logical
```

**Example:**

```powerquery
Date.IsInPreviousNWeeks(Date.AddWeeks(DateTime.LocalNow(), -2), 3)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-isinpreviousnweeks)

### Date.IsInPreviousNYears

True if in the last few years, not counting the current one.

```powerquery
Date.IsInPreviousNYears(dateTime as any, years as number) as nullable logical
```

**Example:**

```powerquery
Date.IsInPreviousNYears(Date.AddYears(DateTime.LocalNow(), -2), 3)
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-isinpreviousnyears)

### Date.IsInPreviousQuarter

True if in the previous quarter.

```powerquery
Date.IsInPreviousQuarter(dateTime as any) as nullable logical
```

**Example:**

```powerquery
Date.IsInPreviousQuarter(Date.AddQuarters(DateTime.LocalNow(), -1))
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-isinpreviousquarter)

### Date.IsInPreviousWeek

True if in the previous week.

```powerquery
Date.IsInPreviousWeek(dateTime as any) as nullable logical
```

**Example:**

```powerquery
Date.IsInPreviousWeek(Date.AddWeeks(DateTime.LocalNow(), -1))
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-isinpreviousweek)

### Date.IsInPreviousYear

True if in the previous year.

```powerquery
Date.IsInPreviousYear(dateTime as any) as nullable logical
```

**Example:**

```powerquery
Date.IsInPreviousYear(Date.AddYears(DateTime.LocalNow(), -1))
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-isinpreviousyear)

### Date.IsInYearToDate

True if a date is this year, up to today.

```powerquery
Date.IsInYearToDate(dateTime as any) as nullable logical
```

**Example:**

```powerquery
Date.IsInYearToDate(DateTime.LocalNow())
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-isinyeartodate)

### Date.IsLeapYear

True if the date's year is a leap year.

```powerquery
Date.IsLeapYear(dateTime as any) as nullable logical
```

**Example:**

```powerquery
Date.IsLeapYear(#date(2024, 1, 1))
```

Result: `true`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-isleapyear)

### Date.Month

Month number.

```powerquery
Date.Month(dateTime as any) as nullable number
```

**Example:**

```powerquery
Date.Month(#date(2025, 3, 31))
```

Result: `3`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-month)

### Date.MonthName

Name of the month.

```powerquery
Date.MonthName(date as any, optional culture as nullable text) as nullable text
```

**Example:**

```powerquery
Date.MonthName(#date(2025, 3, 31), "en-US")
```

Result: `"March"`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-monthname)

### Date.QuarterOfYear

Quarter number, 1 to 4.

```powerquery
Date.QuarterOfYear(dateTime as any) as nullable number
```

**Example:**

```powerquery
Date.QuarterOfYear(#date(2025, 3, 31))
```

Result: `1`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-quarterofyear)

### Date.StartOfDay

First moment of the day.

```powerquery
Date.StartOfDay(dateTime as any) as any
```

**Example:**

```powerquery
Date.StartOfDay(#datetime(2025, 3, 31, 14, 30, 0))
```

Result: `2025-03-31 00:00:00`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-startofday)

### Date.StartOfMonth

First moment of the month.

```powerquery
Date.StartOfMonth(dateTime as any) as any
```

**Example:**

```powerquery
Date.StartOfMonth(#date(2025, 3, 31))
```

Result: `2025-03-01`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-startofmonth)

### Date.StartOfQuarter

First moment of the quarter.

```powerquery
Date.StartOfQuarter(dateTime as any) as any
```

**Example:**

```powerquery
Date.StartOfQuarter(#date(2025, 3, 31))
```

Result: `2025-01-01`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-startofquarter)

### Date.StartOfWeek

First moment of the week.

```powerquery
Date.StartOfWeek(dateTime as any, optional firstDayOfWeek as nullable number) as any
```

**Example:**

```powerquery
Date.StartOfWeek(#date(2025, 2, 12), Day.Monday)
```

Result: `2025-02-10`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-startofweek)

### Date.StartOfYear

First moment of the year.

```powerquery
Date.StartOfYear(dateTime as any) as any
```

**Example:**

```powerquery
Date.StartOfYear(#date(2025, 3, 31))
```

Result: `2025-01-01`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-startofyear)

### Date.ToRecord

Splits a date into a record of year, month and day.

```powerquery
Date.ToRecord(date as date) as record
```

**Example:**

```powerquery
Date.ToRecord(#date(2025, 3, 31))
```

Result: `[Year = 2025, Month = 3, Day = 31]`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-torecord)

### Date.ToText

Writes a date as text in a set format.

```powerquery
Date.ToText(
    date as nullable date,
    optional options as any,
    optional culture as nullable text
) as nullable text
```

**Example:**

```powerquery
Date.ToText(#date(2025, 3, 31), [Format = "dd MMM yyyy", Culture = "en-US"])
```

Result: `"31 Mar 2025"`.

- **Options:** `Format`, `Culture`.
- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-totext)

### Date.WeekOfMonth

Week number in the month.

```powerquery
Date.WeekOfMonth(dateTime as any, optional firstDayOfWeek as nullable number) as nullable number
```

**Example:**

```powerquery
Date.WeekOfMonth(#date(2025, 3, 31), Day.Monday)
```

Result: `6`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-weekofmonth)

### Date.WeekOfYear

Week number in the year.

```powerquery
Date.WeekOfYear(dateTime as any, optional firstDayOfWeek as nullable number) as nullable number
```

**Example:**

```powerquery
Date.WeekOfYear(#date(2025, 3, 31), Day.Monday)
```

Result: `14`.

- **Values:** [Day.Type](enumerations.md#daytype).
- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-weekofyear)

### Date.Year

Year number.

```powerquery
Date.Year(dateTime as any) as nullable number
```

**Example:**

```powerquery
Date.Year(#date(2025, 3, 31))
```

Result: `2025`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/date-year)

### #date

Writes a date directly: year, month, day.

```powerquery
#date(
    year as number,
    month as number,
    day as number
) as date
```

**Example:**

```powerquery
#date(2025, 3, 31)
```

Result: `2025-03-31`.

- [Page](https://learn.microsoft.com/en-us/powerquery-m/sharpdate)
