# Calendars that aren't January to December

Financial years, retail years in weeks (4-4-5), other weekends, holidays. Wrong dates are hard to see: the report looks fine and the numbers are off. So **ask** ([question 5](../start-here.md#3-ideation)), and compare one known number.

| The user says | Use | "Last year" |
| --- | --- | --- |
| "Our year starts in April" | `Fin` columns | The normal [Revenue LY](common-measures.md#compared-with-last-year) works, because the months stay the same |
| "We report in weeks", "4-4-5", "period 3" | `Retail` columns | **Not** `SAMEPERIODLASTYEAR`. Use [Revenue Retail LY](#retail-years-in-weeks) |
| "Our weekend is Friday and Saturday", "per working day" | `Is Working Day` | Compare sales per working day |
| "We have our own calendar table" | [Theirs](#the-user-has-a-calendar-table) | Depends on it |
| School years, Hijri, 13 periods or anything else | Ask for their calendar as a file. Don't work it out yourself | Find the same period by number, as for retail years |

## Ask exactly

| Case | Ask |
| --- | --- |
| **Financial year** | The first month? Is April 2025 to March 2026 called FY25 or **FY26**? Companies differ |
| **Retail year** | Which day does a week start? When did this year and last year start? Weeks in each month: 4-4-5, 4-5-4 or 5-4-4? What happens in a year with 53 weeks? |
| **Working days** | Which days are free? A list of holidays, for every year in the data |
| **Moving holidays** (Easter, Eid, Diwali, Lunar New Year) | Do sales depend on them? Then the same month last year can be an unfair comparison. Say so on the page |

Write the answers in `my-rules.md` if they count for every report, otherwise in `plan.md`.

## The date table

Change the top part, and delete the columns you don't need. `FirstDay` must be at least one full year of their calendar before the first sale.

```powerquery
let
    // Change these. Everything below follows
    FirstDay = #date(2022, 1, 1),
    LastDay = #date(2026, 12, 31),
    FinStart = 4,                 // month the financial year starts: 4 = April, 1 = normal year
    NamedAfterEnd = true,         // true: April 2025 to March 2026 is FY26. false: it's FY25
    WeekStart = Day.Sunday,
    Weekend = {Day.Saturday, Day.Sunday},
    Holidays = {#date(2025, 1, 1), #date(2025, 12, 25)},
    RetailAnchor = #date(2000, 2, 1), // the retail year starts on the week start nearest to this day and month
    RetailPattern = {4, 4, 5},    // weeks in each month of a quarter. Also {4, 5, 4} or {5, 4, 4}

    RetailStart = (y) => let d = #date(y, Date.Month(RetailAnchor), Date.Day(RetailAnchor)) in Date.StartOfWeek(Date.AddDays(d, 3), WeekStart),
    MonthOfWeek = List.Combine(List.Transform({0..3}, (q) => List.Combine(List.Transform({0..2}, (m) => List.Repeat({q * 3 + m + 1}, RetailPattern{m}))))) & {12},

    Days = Table.FromList(List.Dates(FirstDay, Duration.Days(LastDay - FirstDay) + 1, #duration(1, 0, 0, 0)), Splitter.SplitByNothing(), type table [Date = date]),
    Parts = Table.AddColumn(Days, "p", each
        let
            y = Date.Year([Date]), m = Date.Month([Date]),
            fm = Number.Mod(m - FinStart + 12, 12) + 1,
            startYear = if m >= FinStart then y else y - 1,
            fy = if NamedAfterEnd and FinStart > 1 then startYear + 1 else startYear,
            ry = if [Date] >= RetailStart(y + 1) then y + 1 else if [Date] >= RetailStart(y) then y else y - 1,
            rd = Duration.Days([Date] - RetailStart(ry)) + 1,
            rw = Number.IntegerDivide(rd - 1, 7) + 1,
            rm = MonthOfWeek{rw - 1},
            off = List.Contains(Weekend, Date.DayOfWeek([Date], Day.Sunday)) or List.Contains(Holidays, [Date])
        in
            [
                Year = y, Month Number = m, Month = Date.ToText([Date], [Format = "MMM", Culture = "en-US"]), Month Start = Date.StartOfMonth([Date]),
                Fin Year Number = fy, Fin Year = "FY" & Text.End(Text.From(fy), 2), Fin Quarter = "Q" & Text.From(Number.IntegerDivide(fm - 1, 3) + 1), Fin Month Number = fm, Fin Month = Month,
                Week Start = Date.StartOfWeek([Date], WeekStart), Is Working Day = not off,
                Retail Year = ry, Retail Quarter = "Q" & Text.From(Number.IntegerDivide(rm - 1, 3) + 1), Retail Month = rm, Retail Week = rw, Retail Day = rd
            ]),
    Columns = Table.ExpandRecordColumn(Parts, "p", {"Year", "Month Number", "Month", "Month Start", "Fin Year Number", "Fin Year", "Fin Quarter", "Fin Month Number", "Fin Month", "Week Start", "Is Working Day", "Retail Year", "Retail Quarter", "Retail Month", "Retail Week", "Retail Day"}),
    Typed = Table.TransformColumnTypes(Columns, {{"Year", Int64.Type}, {"Month Number", Int64.Type}, {"Month", type text}, {"Month Start", type date}, {"Fin Year Number", Int64.Type}, {"Fin Year", type text}, {"Fin Quarter", type text}, {"Fin Month Number", Int64.Type}, {"Fin Month", type text}, {"Week Start", type date}, {"Is Working Day", type logical}, {"Retail Year", Int64.Type}, {"Retail Quarter", type text}, {"Retail Month", Int64.Type}, {"Retail Week", Int64.Type}, {"Retail Day", Int64.Type}})
in
    Typed
```

In the model:

- Mark the table and the `Date` column, as for any [date table](modeling-and-dax.md#date-table).
- Set **Sort by column**: `Month` by `Month Number`, `Fin Month` by `Fin Month Number`, `Fin Year` by `Fin Year Number`. Otherwise months stand in alphabetical order.
- On a page, use one kind only. `Year` next to `Fin Year` in the filters gives empty pages. Hide the columns you don't use.
- Say the year in the subtitle: "FY26, April 2025 to March 2026".
- Put real holidays in a table the user can change, not in the query, if they differ each year.

**Check the retail years** before going on: a table with the first day and the highest week of each `Retail Year`. Compare it with the user's own calendar. "Nearest to 1 February" is a common rule, but companies have others.

## Financial year

All of these stop at the last day with data, so an unfinished year is compared with the same days.

**Revenue Fin YTD**: From the start of the financial year

```dax
Revenue Fin YTD =
VAR _end = MIN(MAX('Calendar'[Date]), [Last Data Date])
VAR _year = MAXX(FILTER(ALL('Calendar'), 'Calendar'[Date] = _end), 'Calendar'[Fin Year Number])
RETURN
    IF(
        MIN('Calendar'[Date]) <= _end,
        CALCULATE([Revenue], REMOVEFILTERS('Calendar'), 'Calendar'[Fin Year Number] = _year, 'Calendar'[Date] <= _end)
    )
```

**Revenue Fin YTD LY**: The same days one year earlier. Blank if that year isn't complete in the data

```dax
Revenue Fin YTD LY =
VAR _end = MIN(MAX('Calendar'[Date]), [Last Data Date])
VAR _to = IF(_end = EOMONTH(_end, 0), EOMONTH(_end, -12), EDATE(_end, -12))
VAR _year = MAXX(FILTER(ALL('Calendar'), 'Calendar'[Date] = _end), 'Calendar'[Fin Year Number])
VAR _from = MINX(FILTER(ALL('Calendar'), 'Calendar'[Fin Year Number] = _year - 1), 'Calendar'[Date])
VAR _first = CALCULATE(MIN(Sales[Date]), REMOVEFILTERS())
RETURN
    IF(
        MIN('Calendar'[Date]) <= _end && _from > EOMONTH(_first, -1),
        CALCULATE([Revenue], REMOVEFILTERS('Calendar'), 'Calendar'[Fin Year Number] = _year - 1, 'Calendar'[Date] <= _to)
    )
```

## Retail years in weeks

The same retail day last year: week 5 is compared with week 5, and a Sunday with a Sunday. `SAMEPERIODLASTYEAR` compares with the same **dates**, which are other weekdays and can be in another week. In the test, week 1 of 2024 showed 0% instead of -7%.

**Revenue Retail LY**

```dax
Revenue Retail LY =
VAR _last = [Last Data Date]
VAR _first = CALCULATE(MIN(Sales[Date]), REMOVEFILTERS())
VAR _now = SUMMARIZE(FILTER('Calendar', 'Calendar'[Date] <= _last), 'Calendar'[Retail Year], 'Calendar'[Retail Day])
VAR _before = SELECTCOLUMNS(_now, "@year", 'Calendar'[Retail Year] - 1, "@day", 'Calendar'[Retail Day])
VAR _days = CALCULATETABLE(VALUES('Calendar'[Date]), REMOVEFILTERS('Calendar'), TREATAS(_before, 'Calendar'[Retail Year], 'Calendar'[Retail Day]))
RETURN
    IF(
        MINX(_days, 'Calendar'[Date]) > _first - 7,
        CALCULATE([Revenue], REMOVEFILTERS('Calendar'), TREATAS(_days, 'Calendar'[Date]))
    )
```

**Revenue Retail Comparable**: This year without week 53, if last year had none. Otherwise 53 weeks are compared with 52

```dax
Revenue Retail Comparable =
VAR _all = ALL('Calendar'[Retail Year], 'Calendar'[Retail Day])
RETURN
    CALCULATE(
        [Revenue],
        KEEPFILTERS(FILTER(_all, ('Calendar'[Retail Year] - 1, 'Calendar'[Retail Day]) IN _all))
    )
```

**Retail Growth**: Format: `+0.0%;-0.0%;0.0%`

```dax
Retail Growth =
VAR _ly = [Revenue Retail LY]
RETURN
    IF(NOT ISBLANK(_ly), DIVIDE([Revenue Retail Comparable] - _ly, _ly))
```

After a year with 53 weeks, some companies compare week 1 with week **2** of the year before, so that the dates are closer. These measures compare the same week numbers. Ask which one they use.

## Working days

**Working Days**: Only days from the first to the last day with data

```dax
Working Days =
VAR _first = CALCULATE(MIN(Sales[Date]), REMOVEFILTERS())
VAR _last = [Last Data Date]
RETURN
    COUNTROWS(FILTER('Calendar', 'Calendar'[Is Working Day] && 'Calendar'[Date] >= _first && 'Calendar'[Date] <= _last))
```

**Revenue per Working Day**: Fair for months with different numbers of working days

```dax
Revenue per Working Day =
DIVIDE([Revenue], [Working Days])
```

If they also sell on free days, those sales are in the number. Ask if that's what they want.

## The user has a calendar table

Use it as it is. Check it first, and tell the user what you find:

- One row for each day, no gaps and no double days.
- It covers all the data, and the year before.
- Its year starts where the user says it does. Show them the first and last day of two years.
- Dates without a time, and the same type as in the sales table.

## What was tested

**Tested** on 2026-12-14 in Power BI Desktop 2.160. The table: every day of five years, with four sets of settings (year from January, March, April and July; weeks from Saturday, Sunday and Monday; all three patterns), against a separate calculation in Python. The measures: 16 choices with the settings above, with a year of 53 weeks and data that stops in November, also against Python. No differences.

Not tested: a real company's calendar, and charts with these columns.
