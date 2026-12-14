# DAX: date and time functions

Where no limits are noted, a function works in calculated columns, calculated tables, measures and visual calculations. Each "Page" link opens the Microsoft page, with examples and full details.

### CALENDAR

Makes a one-column table, "Date", with every day between two dates.

```dax
CALENDAR(<start_date>, <end_date>)
```

**Example:**

```dax
CALENDAR(DATE(2025, 1, 1), DATE(2025, 1, 3))
```

Returns a table, 3 rows: `2025-01-01`; `2025-01-02`; `2025-01-03`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/calendar-function-dax)

### CALENDARAUTO

Like CALENDAR, but picks the start and end from the dates found in the model.

```dax
CALENDARAUTO([fiscal_year_end_month])
```

**Example:**

```dax
COUNTROWS(CALENDARAUTO())
```

Result: `731`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/calendarauto-function-dax)

### DATE

Builds a date from year, month and day numbers.

```dax
DATE(<year>, <month>, <day>)
```

**Example:**

```dax
DATE(2025, 3, 31)
```

Result: `2025-03-31`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/date-function-dax)

### DATEDIFF

Counts how many day, month, year (and so on) boundaries lie between two dates.

```dax
DATEDIFF(<Date1>, <Date2>, <Interval>)
```

**Example:**

```dax
DATEDIFF(DATE(2025, 1, 1), DATE(2025, 3, 1), DAY)
```

Result: `59`.

- **Options:** `interval`: SECOND, MINUTE, HOUR, DAY, WEEK, MONTH, QUARTER, YEAR.
- [Page](https://learn.microsoft.com/en-us/dax/datediff-function-dax)

### DATEVALUE

Turns text into a date.

```dax
DATEVALUE(date_text)
```

**Example:**

```dax
DATEVALUE("2025-03-31")
```

Result: `2025-03-31`.

- [Page](https://learn.microsoft.com/en-us/dax/datevalue-function-dax)

### DAY

Day of the month, 1 to 31.

```dax
DAY(<date>)
```

**Example:**

```dax
DAY(DATE(2025, 3, 31))
```

Result: `31`.

- [Page](https://learn.microsoft.com/en-us/dax/day-function-dax)

### EDATE

Moves a date forward or back by whole months.

```dax
EDATE(<start_date>, <months>)
```

**Example:**

```dax
EDATE(DATE(2025, 1, 31), 1)
```

Result: `2025-02-28`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/edate-function-dax)

### EOMONTH

Last day of the month, a given number of months away.

```dax
EOMONTH(<start_date>, <months>)
```

**Example:**

```dax
EOMONTH(DATE(2025, 1, 15), 0)
```

Result: `2025-01-31`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/eomonth-function-dax)

### HOUR

Hour of a time, 0 to 23.

```dax
HOUR(<datetime>)
```

**Example:**

```dax
HOUR(TIME(14, 30, 5))
```

Result: `14`.

- [Page](https://learn.microsoft.com/en-us/dax/hour-function-dax)

### MINUTE

Minute of a time, 0 to 59.

```dax
MINUTE(<datetime>)
```

**Example:**

```dax
MINUTE(TIME(14, 30, 5))
```

Result: `30`.

- [Page](https://learn.microsoft.com/en-us/dax/minute-function-dax)

### MONTH

Month number, 1 to 12.

```dax
MONTH(<datetime>)
```

**Example:**

```dax
MONTH(DATE(2025, 3, 31))
```

Result: `3`.

- [Page](https://learn.microsoft.com/en-us/dax/month-function-dax)

### NETWORKDAYS

Counts working days between two dates, both included. You can set weekend days and holidays.

```dax
NETWORKDAYS(<start_date>, <end_date>[, <weekend>, <holidays>])
```

**Example:**

```dax
NETWORKDAYS(DATE(2025, 1, 1), DATE(2025, 1, 31), 1, {DATE(2025, 1, 1)})
```

Result: `22`.

- **Options:** `weekend`: 1 = Sat and Sun (default); 2 = Sun and Mon; 3 = Mon and Tue; 4 = Tue and Wed; 5 = Wed and Thu; 6 = Thu and Fri; 7 = Fri and Sat; 11 to 17 = one day only, Sunday to Saturday.
- [Page](https://learn.microsoft.com/en-us/dax/networkdays-function-dax)

### NOW

Current date and time.

```dax
NOW()
```

**Example:**

```dax
NOW()
```

Changes each time, for example `2026-12-13 13:23:37`.

- [Page](https://learn.microsoft.com/en-us/dax/now-function-dax)

### QUARTER

Quarter number, 1 to 4.

```dax
QUARTER(<date>)
```

**Example:**

```dax
QUARTER(DATE(2025, 8, 1))
```

Result: `3`.

- [Page](https://learn.microsoft.com/en-us/dax/quarter-function-dax)

### SECOND

Seconds of a time, 0 to 59.

```dax
SECOND(<time>)
```

**Example:**

```dax
SECOND(TIME(14, 30, 5))
```

Result: `5`.

- [Page](https://learn.microsoft.com/en-us/dax/second-function-dax)

### TIME

Builds a time from hours, minutes and seconds.

```dax
TIME(hour, minute, second)
```

**Example:**

```dax
FORMAT(TIME(14, 30, 5), "hh:nn:ss")
```

Result: `14:30:05`.

- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/time-function-dax)

### TIMEVALUE

Turns text into a time.

```dax
TIMEVALUE(time_text)
```

**Example:**

```dax
FORMAT(TIMEVALUE("14:30"), "hh:nn")
```

Result: `14:30`.

- [Page](https://learn.microsoft.com/en-us/dax/timevalue-function-dax)

### TODAY

Today's date.

```dax
TODAY()
```

**Example:**

```dax
TODAY()
```

Changes each time, for example `2026-12-13`.

- [Page](https://learn.microsoft.com/en-us/dax/today-function-dax)

### UTCNOW

Current date and time in UTC.

```dax
UTCNOW()
```

**Example:**

```dax
UTCNOW()
```

Changes each time, for example `2026-12-13 07:23:38`.

- [Page](https://learn.microsoft.com/en-us/dax/utcnow-function-dax)

### UTCTODAY

Today's date in UTC.

```dax
UTCTODAY()
```

**Example:**

```dax
UTCTODAY()
```

Changes each time, for example `2026-12-13`.

- [Page](https://learn.microsoft.com/en-us/dax/utctoday-function-dax)

### WEEKDAY

Day of the week as a number. Starts on Sunday = 1 unless you set the return type.

```dax
WEEKDAY(<date>, <return_type>)
```

**Example:**

```dax
WEEKDAY(DATE(2025, 3, 31), 2)
```

Result: `1`.

- **Options:** `return_type`: 1 = Sunday is 1 (default); 2 = Monday is 1; 3 = Monday is 0.
- [Page](https://learn.microsoft.com/en-us/dax/weekday-function-dax)

### WEEKNUM

Week number in the year. The return type sets how weeks are counted.

```dax
WEEKNUM(<date>[, <return_type>])
```

**Example:**

```dax
WEEKNUM(DATE(2025, 3, 31), 21)
```

Result: `14`.

- **Options:** `return_type`: 1 = weeks start Sunday (default); 2 = Monday; 11 to 17 = Monday to Sunday; 21 = ISO weeks, as used in Europe.
- [Page](https://learn.microsoft.com/en-us/dax/weeknum-function-dax)

### YEAR

Four-digit year of a date.

```dax
YEAR(<date>)
```

**Example:**

```dax
YEAR(DATE(2025, 3, 31))
```

Result: `2025`.

- [Page](https://learn.microsoft.com/en-us/dax/year-function-dax)

### YEARFRAC

Fraction of a year between two dates.

```dax
YEARFRAC(<start_date>, <end_date>, <basis>)
```

**Example:**

```dax
YEARFRAC(DATE(2025, 1, 1), DATE(2025, 7, 1))
```

Result: `0.5`.

- **Options:** `basis`: 0 = US 30/360 (default); 1 = actual/actual; 2 = actual/360; 3 = actual/365; 4 = European 30/360.
- [Page](https://learn.microsoft.com/en-us/dax/yearfrac-function-dax)
