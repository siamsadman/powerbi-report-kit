# DAX: time intelligence functions

Where no limits are noted, a function works in calculated columns, calculated tables, measures and visual calculations. Each "Page" link opens the Microsoft page, with examples and full details.

### CLOSINGBALANCEWEEK

Works out an expression at the last date of the week. For stock or account balances.

```dax
CLOSINGBALANCEWEEK(<expression>, <calendar>[,<filter>])
```

**Example:**

```dax
CALCULATE(CLOSINGBALANCEWEEK([Units Sold], 'Weeks'), 'Calendar'[Date] = DATE(2025, 2, 12))
```

Result: `25`. Needs the `Weeks` calendar from [tmdl.md](../project-files/tmdl.md#detail-rows-calendars-and-text-search-tested).

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- Needs a calendar defined on the date table.
- [Page](https://learn.microsoft.com/en-us/dax/closingbalanceweek-function-dax)

### CLOSINGBALANCEMONTH

Works out an expression at the last date of the month. For stock or account balances.

```dax
CLOSINGBALANCEMONTH(<expression>, <dates> or <calendar>[,<filter>])
```

**Example:**

```dax
CALCULATE(CLOSINGBALANCEMONTH([Units Sold], 'Calendar'[Date]), 'Calendar'[Month Start] = DATE(2025, 2, 1))
```

Result: `25`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/closingbalancemonth-function-dax)

### CLOSINGBALANCEQUARTER

Works out an expression at the last date of the quarter. For stock or account balances.

```dax
CLOSINGBALANCEQUARTER(<expression>,<dates> or <calendar>[,<filter>])
```

**Example:**

```dax
CALCULATE(CLOSINGBALANCEQUARTER([Units Sold], 'Calendar'[Date]), 'Calendar'[Month Start] = DATE(2025, 2, 1))
```

Result: `24`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/closingbalancequarter-function-dax)

### CLOSINGBALANCEYEAR

Works out an expression at the last date of the year. For stock or account balances.

```dax
CLOSINGBALANCEYEAR(<expression>,<dates> or <calendar>[,<filter>][,<year_end_date>])
```

**Example:**

```dax
CALCULATE(CLOSINGBALANCEYEAR([Units Sold], 'Calendar'[Date]), 'Calendar'[Month Start] = DATE(2025, 2, 1))
```

Result: `22`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/closingbalanceyear-function-dax)

### DATEADD

Moves the current dates forward or back by days, weeks, months, quarters or years.

```dax
DATEADD(<dates> or <calendar>, <number_of_intervals>, <interval>[,<Extension>],[,<Truncation>])
```

**Example:**

```dax
CALCULATE(CALCULATE([Revenue], DATEADD('Calendar'[Date], -1, YEAR)), 'Calendar'[Year] = 2025)
```

Result: `242385`.

- **Options:** `interval`: DAY, WEEK, MONTH, QUARTER, YEAR. WEEK needs a calendar. `extension` and `truncation` also only work with a calendar.
- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/dateadd-function-dax)

### DATESBETWEEN

Dates from a start date to an end date.

```dax
DATESBETWEEN(<dates or calendar>, <StartDate>, <EndDate>)
```

**Example:**

```dax
CALCULATE([Revenue], DATESBETWEEN('Calendar'[Date], DATE(2025, 1, 1), DATE(2025, 1, 7)))
```

Result: `5313`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/datesbetween-function-dax)

### DATESINPERIOD

Dates going forward or back from a date by a set length. Good for rolling 12 months.

```dax
DATESINPERIOD(<dates or calendar>, <start_date>, <number_of_intervals>, <interval>[, <endbehavior>])
```

**Example:**

```dax
CALCULATE([Revenue], DATESINPERIOD('Calendar'[Date], DATE(2025, 3, 31), -3, MONTH))
```

Result: `68741.25`.

- **Options:** `interval`: DAY, WEEK, MONTH, QUARTER, YEAR. WEEK needs a calendar.
- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/datesinperiod-function-dax)

### DATESWTD

Dates from the start of the week to the current date.

```dax
DATESWTD(<calendar>)
```

**Example:**

```dax
CALCULATE(CALCULATE([Revenue], DATESWTD('Weeks')), 'Calendar'[Date] = DATE(2025, 2, 12))
```

Result: `2150.5`. Needs the `Weeks` calendar from [tmdl.md](../project-files/tmdl.md#detail-rows-calendars-and-text-search-tested).

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- Needs a calendar defined on the date table.
- [Page](https://learn.microsoft.com/en-us/dax/dateswtd-function-dax)

### DATESMTD

Dates from the start of the month to the current date.

```dax
DATESMTD(<dates> or <calendar>)
```

**Example:**

```dax
CALCULATE(CALCULATE([Revenue], DATESMTD('Calendar'[Date])), 'Calendar'[Date] = DATE(2025, 3, 15))
```

Result: `11465.5`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/datesmtd-function-dax)

### DATESQTD

Dates from the start of the quarter to the current date.

```dax
DATESQTD(<dates> or <calendar>)
```

**Example:**

```dax
CALCULATE(CALCULATE([Revenue], DATESQTD('Calendar'[Date])), 'Calendar'[Date] = DATE(2025, 3, 15))
```

Result: `56516.75`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/datesqtd-function-dax)

### DATESYTD

Dates from the start of the year to the current date.

```dax
DATESYTD(<dates> or <calendar> [,<year_end_date>])
```

**Example:**

```dax
CALCULATE(CALCULATE([Revenue], DATESYTD('Calendar'[Date])), 'Calendar'[Date] = DATE(2025, 3, 15))
```

Result: `56516.75`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/datesytd-function-dax)

### ENDOFWEEK

Last date of the current week.

```dax
ENDOFWEEK(<calendar>)
```

**Example:**

```dax
CALCULATETABLE(ENDOFWEEK('Weeks'), 'Calendar'[Date] = DATE(2025, 2, 12))
```

Returns a table, 1 row: `2025-02-16, 2025-02-10, 2025`. Needs the `Weeks` calendar from [tmdl.md](../project-files/tmdl.md#detail-rows-calendars-and-text-search-tested).

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- Needs a calendar defined on the date table.
- [Page](https://learn.microsoft.com/en-us/dax/endofweek-function-dax)

### ENDOFMONTH

Last date of the current month.

```dax
ENDOFMONTH(<dates> or <calendar>)
```

**Example:**

```dax
CALCULATETABLE(ENDOFMONTH('Calendar'[Date]), 'Calendar'[Date] = DATE(2025, 2, 10))
```

Result: `2025-02-28`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/endofmonth-function-dax)

### ENDOFQUARTER

Last date of the current quarter.

```dax
ENDOFQUARTER(<dates> or <calendar>)
```

**Example:**

```dax
CALCULATETABLE(ENDOFQUARTER('Calendar'[Date]), 'Calendar'[Date] = DATE(2025, 2, 10))
```

Result: `2025-03-31`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/endofquarter-function-dax)

### ENDOFYEAR

Last date of the current year.

```dax
ENDOFYEAR(<dates> or <calendar> [,<year_end_date>])
```

**Example:**

```dax
CALCULATETABLE(ENDOFYEAR('Calendar'[Date]), 'Calendar'[Date] = DATE(2025, 2, 10))
```

Result: `2025-12-31`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/endofyear-function-dax)

### FIRSTDATE

First date in the current selection.

```dax
FIRSTDATE(<dates> or <calendar>)
```

**Example:**

```dax
FIRSTDATE('Calendar'[Date])
```

Result: `2024-01-01`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/firstdate-function-dax)

### LASTDATE

Last date in the current selection.

```dax
LASTDATE(<dates> or <calendar>)
```

**Example:**

```dax
LASTDATE('Calendar'[Date])
```

Result: `2025-12-31`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/lastdate-function-dax)

### NEXTDAY

The day after the last selected date.

```dax
NEXTDAY(<dates> or <calendar>)
```

**Example:**

```dax
CALCULATETABLE(NEXTDAY('Calendar'[Date]), 'Calendar'[Date] = DATE(2025, 2, 10))
```

Result: `2025-02-11`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/nextday-function-dax)

### NEXTWEEK

All dates in the next week.

```dax
NEXTWEEK(<calendar>)
```

**Example:**

```dax
COUNTROWS(CALCULATETABLE(NEXTWEEK('Weeks'), 'Calendar'[Date] = DATE(2025, 2, 12)))
```

Result: `7`. Needs the `Weeks` calendar from [tmdl.md](../project-files/tmdl.md#detail-rows-calendars-and-text-search-tested).

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- Needs a calendar defined on the date table.
- [Page](https://learn.microsoft.com/en-us/dax/nextweek-function-dax)

### NEXTMONTH

All dates in the next month.

```dax
NEXTMONTH(<dates> or <calendar>)
```

**Example:**

```dax
COUNTROWS(CALCULATETABLE(NEXTMONTH('Calendar'[Date]), 'Calendar'[Date] = DATE(2025, 2, 10)))
```

Result: `31`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/nextmonth-function-dax)

### NEXTQUARTER

All dates in the next quarter.

```dax
NEXTQUARTER(<dates> or <calendar>)
```

**Example:**

```dax
COUNTROWS(CALCULATETABLE(NEXTQUARTER('Calendar'[Date]), 'Calendar'[Date] = DATE(2025, 2, 10)))
```

Result: `91`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/nextquarter-function-dax)

### NEXTYEAR

All dates in the next year.

```dax
NEXTYEAR(<dates> or <calendar>[,<year_end_date>])
```

**Example:**

```dax
COUNTROWS(CALCULATETABLE(NEXTYEAR('Calendar'[Date]), 'Calendar'[Date] = DATE(2024, 2, 10)))
```

Result: `365`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/nextyear-function-dax)

### OPENINGBALANCEWEEK

Works out an expression at the end of the previous week. For stock or account balances.

```dax
OPENINGBALANCEWEEK(<expression>,<calendar>[,<filter>])
```

**Example:**

```dax
CALCULATE(OPENINGBALANCEWEEK([Units Sold], 'Weeks'), 'Calendar'[Date] = DATE(2025, 2, 12))
```

Result: `25`. Needs the `Weeks` calendar from [tmdl.md](../project-files/tmdl.md#detail-rows-calendars-and-text-search-tested).

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- Needs a calendar defined on the date table.
- [Page](https://learn.microsoft.com/en-us/dax/openingbalanceweek-function-dax)

### OPENINGBALANCEMONTH

Works out an expression at the end of the previous month. For stock or account balances.

```dax
OPENINGBALANCEMONTH(<expression>,<dates> or <calendar>[,<filter>])
```

**Example:**

```dax
CALCULATE(OPENINGBALANCEMONTH([Units Sold], 'Calendar'[Date]), 'Calendar'[Month Start] = DATE(2025, 2, 1))
```

Result: `26`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/openingbalancemonth-function-dax)

### OPENINGBALANCEQUARTER

Works out an expression at the end of the previous quarter. For stock or account balances.

```dax
OPENINGBALANCEQUARTER(<expression>,<dates> or <calendar>[,<filter>])
```

**Example:**

```dax
CALCULATE(OPENINGBALANCEQUARTER([Units Sold], 'Calendar'[Date]), 'Calendar'[Month Start] = DATE(2025, 2, 1))
```

Result: `22`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/openingbalancequarter-function-dax)

### OPENINGBALANCEYEAR

Works out an expression at the end of the previous year. For stock or account balances.

```dax
OPENINGBALANCEYEAR(<expression>,<dates> or <calendar>[,<filter>][,<year_end_date>])
```

**Example:**

```dax
CALCULATE(OPENINGBALANCEYEAR([Units Sold], 'Calendar'[Date]), 'Calendar'[Month Start] = DATE(2025, 2, 1))
```

Result: `22`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/openingbalanceyear-function-dax)

### PARALLELPERIOD

Moves the current dates by whole periods, returning full months, quarters or years.

```dax
PARALLELPERIOD(<dates> or <calendar>,<number_of_intervals>,<interval>)
```

**Example:**

```dax
CALCULATE(CALCULATE([Revenue], PARALLELPERIOD('Calendar'[Date], -1, MONTH)), 'Calendar'[Month Start] = DATE(2025, 2, 1))
```

Result: `23799.25`.

- **Options:** `interval`: WEEK, MONTH, QUARTER, YEAR. WEEK needs a calendar.
- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/parallelperiod-function-dax)

### PREVIOUSDAY

The day before the first selected date.

```dax
PREVIOUSDAY(<dates> or <calendar>)
```

**Example:**

```dax
CALCULATETABLE(PREVIOUSDAY('Calendar'[Date]), 'Calendar'[Date] = DATE(2025, 2, 10))
```

Result: `2025-02-09`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/previousday-function-dax)

### PREVIOUSWEEK

All dates in the previous week.

```dax
PREVIOUSWEEK(<calendar>)
```

**Example:**

```dax
CALCULATE(CALCULATE([Revenue], PREVIOUSWEEK('Weeks')), 'Calendar'[Date] = DATE(2025, 2, 12))
```

Result: `5313`. Needs the `Weeks` calendar from [tmdl.md](../project-files/tmdl.md#detail-rows-calendars-and-text-search-tested).

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- Needs a calendar defined on the date table.
- [Page](https://learn.microsoft.com/en-us/dax/previousweek-function-dax)

### PREVIOUSMONTH

All dates in the previous month.

```dax
PREVIOUSMONTH(<dates> or <calendar>)
```

**Example:**

```dax
CALCULATE(CALCULATE([Revenue], PREVIOUSMONTH('Calendar'[Date])), 'Calendar'[Month Start] = DATE(2025, 2, 1))
```

Result: `23799.25`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/previousmonth-function-dax)

### PREVIOUSQUARTER

All dates in the previous quarter.

```dax
PREVIOUSQUARTER(<dates> or <calendar>)
```

**Example:**

```dax
CALCULATE(CALCULATE([Revenue], PREVIOUSQUARTER('Calendar'[Date])), 'Calendar'[Month Start] = DATE(2025, 2, 1))
```

Result: `61025`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/previousquarter-function-dax)

### PREVIOUSYEAR

All dates in the previous year.

```dax
PREVIOUSYEAR(<dates> or <calendar>[,<year_end_date>])
```

**Example:**

```dax
CALCULATE(CALCULATE([Revenue], PREVIOUSYEAR('Calendar'[Date])), 'Calendar'[Month Start] = DATE(2025, 2, 1))
```

Result: `242385`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/previousyear-function-dax)

### SAMEPERIODLASTYEAR

The same dates one year earlier.

```dax
SAMEPERIODLASTYEAR(<dates> or <calendar>)
```

**Example:**

```dax
CALCULATE(CALCULATE([Revenue], SAMEPERIODLASTYEAR('Calendar'[Date])), 'Calendar'[Month Start] = DATE(2025, 2, 1))
```

Result: `19150`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/sameperiodlastyear-function-dax)

### STARTOFWEEK

First date of the current week.

```dax
STARTOFWEEK(<calendar>)
```

**Example:**

```dax
CALCULATETABLE(STARTOFWEEK('Weeks'), 'Calendar'[Date] = DATE(2025, 2, 12))
```

Returns a table, 1 row: `2025-02-10, 2025-02-10, 2025`. Needs the `Weeks` calendar from [tmdl.md](../project-files/tmdl.md#detail-rows-calendars-and-text-search-tested).

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- Needs a calendar defined on the date table.
- [Page](https://learn.microsoft.com/en-us/dax/startofweek-function-dax)

### STARTOFMONTH

First date of the current month.

```dax
STARTOFMONTH(<dates> or <calendar>)
```

**Example:**

```dax
CALCULATETABLE(STARTOFMONTH('Calendar'[Date]), 'Calendar'[Date] = DATE(2025, 2, 10))
```

Result: `2025-02-01`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/startofmonth-function-dax)

### STARTOFQUARTER

First date of the current quarter.

```dax
STARTOFQUARTER(<dates> or <calendar>)
```

**Example:**

```dax
CALCULATETABLE(STARTOFQUARTER('Calendar'[Date]), 'Calendar'[Date] = DATE(2025, 2, 10))
```

Result: `2025-01-01`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/startofquarter-function-dax)

### STARTOFYEAR

First date of the current year.

```dax
STARTOFYEAR(<dates> or <calendar>)
```

**Example:**

```dax
CALCULATETABLE(STARTOFYEAR('Calendar'[Date]), 'Calendar'[Date] = DATE(2025, 2, 10))
```

Result: `2025-01-01`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/startofyear-function-dax)

### TOTALWTD

Works out an expression from the start of the week to the current date.

```dax
TOTALWTD(<expression>,<calendar>[,<filter>])
```

**Example:**

```dax
CALCULATE(TOTALWTD([Revenue], 'Weeks'), 'Calendar'[Date] = DATE(2025, 2, 12))
```

Result: `2150.5`. Needs the `Weeks` calendar from [tmdl.md](../project-files/tmdl.md#detail-rows-calendars-and-text-search-tested).

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- Needs a calendar defined on the date table.
- [Page](https://learn.microsoft.com/en-us/dax/totalwtd-function-dax)

### TOTALMTD

Works out an expression from the start of the month to the current date.

```dax
TOTALMTD(<expression>,<dates> or <calendar>[,<filter>])
```

**Example:**

```dax
CALCULATE(TOTALMTD([Revenue], 'Calendar'[Date]), 'Calendar'[Date] = DATE(2025, 3, 15))
```

Result: `11465.5`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/totalmtd-function-dax)

### TOTALQTD

Works out an expression from the start of the quarter to the current date.

```dax
TOTALQTD(<expression>,<dates> or <calendar>[,<filter>])
```

**Example:**

```dax
CALCULATE(TOTALQTD([Revenue], 'Calendar'[Date]), 'Calendar'[Date] = DATE(2025, 3, 15))
```

Result: `56516.75`.

- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/totalqtd-function-dax)

### TOTALYTD

Works out an expression from the start of the year to the current date.

```dax
TOTALYTD(<expression>,<dates> or <calendar>[,<filter>][,<year_end_date>])
```

**Example:**

```dax
CALCULATE(TOTALYTD([Revenue], 'Calendar'[Date]), 'Calendar'[Date] = DATE(2025, 3, 15))
```

Result: `56516.75`.

- **Options:** `year_end_date`: text such as "6-30" when the year doesn't end in December.
- Not recommended in visual calculations.
- In DirectQuery, not allowed in calculated columns or row-level security.
- [Page](https://learn.microsoft.com/en-us/dax/totalytd-function-dax)
