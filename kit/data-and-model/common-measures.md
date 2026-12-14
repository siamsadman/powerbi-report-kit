# Common measures to copy

Copy what the report needs and change the names. Each one was **run** in Desktop on 2026-12-13 on the [layouts](../design-system/layouts.md) model, with data that stops on 15 September 2025, so that unfinished periods were tested too. Place Among All, Growth All Products, Best Months and Recent Growth were run on 2026-12-14 on the [signature](../design-system/signature.md) model.

They expect a `Sales` table, a `[Revenue]` measure, and a `Calendar` date table that covers whole years ([how](modeling-and-dax.md#date-table)). Put them in TMDL as in this [example](../design-system/layouts/Layouts.SemanticModel/definition/tables/Sales.tmdl), each with a `///` line that says what it means.

Before using any: ask what the number means **exactly**. With or without returns, tax and cancelled orders?

## Basics

**Orders**: How many sales. Use the order number if one order has several rows. Format: `#,##0`

```dax
Orders =
COUNTROWS(Sales)
```

**Average Sale**: Money per sale. Format: `$#,##0.00`

```dax
Average Sale =
DIVIDE([Revenue], [Orders])
```

**Revenue per Day**: Fair comparison of periods with different lengths. Counts only days with sales. Format: `$#,##0`

```dax
Revenue per Day =
AVERAGEX(FILTER(VALUES('Calendar'[Date]), NOT ISBLANK([Revenue])), [Revenue])
```

## Compared with last year

The usual `CALCULATE([Revenue], SAMEPERIODLASTYEAR('Calendar'[Date]))` compares an unfinished year with the **whole** year before. In the test it showed **-23%** when the same days gave **+15%**. The measures below avoid that. The ready-made pages already do.

**Last Data Date**: Used by the measures below. Format: `d mmm yyyy`

```dax
Last Data Date =
CALCULATE(MAX(Sales[Date]), REMOVEFILTERS())
```

**Revenue LY Same Days**: Last year, but only up to the same day the data reaches this year. **Use this one when the current year isn't finished**. Format: `$#,##0`

```dax
Revenue LY Same Days =
VAR _last = [Last Data Date]
VAR _days = FILTER(VALUES('Calendar'[Date]), 'Calendar'[Date] <= _last)
RETURN
    IF([Has Earlier Year], CALCULATE([Revenue], SAMEPERIODLASTYEAR(_days)))
```

**Has Earlier Year**: True when the **whole** choice has an earlier year in the data. Without it, choosing no year compares two years with one, and the title says "up 115% on last year" when it's 15%.

```dax
Has Earlier Year =
VAR _first = CALCULATE(MIN(Sales[Date]), REMOVEFILTERS())
RETURN
    EDATE(MIN('Calendar'[Date]), -12) > EOMONTH(_first, -1)
```

**Growth Same Days**: Growth for an unfinished year. Format: `+0.0%;-0.0%;0.0%`

```dax
Growth Same Days =
VAR _ly = [Revenue LY Same Days]
RETURN
    IF(NOT ISBLANK(_ly) && NOT ISBLANK([Revenue]), DIVIDE([Revenue] - _ly, _ly))
```

## Other periods

**Revenue YTD**: Year so far. Stops at the last day with data instead of drawing a flat line into the future. Format: `$#,##0`

```dax
Revenue YTD =
IF(MIN('Calendar'[Date]) <= [Last Data Date], TOTALYTD([Revenue], 'Calendar'[Date]))
```

**Revenue FYTD**: The same for a financial year that ends on 30 June. For quarters, names such as FY26, last year, and years in weeks: [calendars.md](calendars.md). Format: `$#,##0`

```dax
Revenue FYTD =
IF(MIN('Calendar'[Date]) <= [Last Data Date], TOTALYTD([Revenue], 'Calendar'[Date], "6-30"))
```

**Revenue Last Month**: The month before. Format: `$#,##0`

```dax
Revenue Last Month =
CALCULATE([Revenue], DATEADD('Calendar'[Date], -1, MONTH))
```

**Revenue 12 Months**: Last 12 months, to see the trend without the seasons. Format: `$#,##0`

```dax
Revenue 12 Months =
VAR _end = MIN(MAX('Calendar'[Date]), [Last Data Date])
RETURN
    IF(MIN('Calendar'[Date]) <= _end, CALCULATE([Revenue], DATESINPERIOD('Calendar'[Date], _end, -12, MONTH)))
```

**Revenue 3 Month Average**: A smoother line. Divides by the months that have data. Format: `$#,##0`

```dax
Revenue 3 Month Average =
VAR _end = MIN(MAX('Calendar'[Date]), [Last Data Date])
VAR _span = DATESINPERIOD('Calendar'[Date], _end, -3, MONTH)
VAR _months = CALCULATETABLE(FILTER(VALUES('Calendar'[Month Start]), NOT ISBLANK([Revenue])), _span)
RETURN
    IF(MIN('Calendar'[Date]) <= _end, DIVIDE(CALCULATE([Revenue], _span), COUNTROWS(_months)))
```

**Running Total**: Everything since the start. Format: `$#,##0`

```dax
Running Total =
VAR _end = MAX('Calendar'[Date])
RETURN
    IF(MIN('Calendar'[Date]) <= [Last Data Date], CALCULATE([Revenue], 'Calendar'[Date] <= _end))
```

## Share and rank

**Share of Total**: Part of what the reader has selected. Use `REMOVEFILTERS` instead of `ALLSELECTED` for part of everything. Format: `0.0%`

```dax
Share of Total =
DIVIDE([Revenue], CALCULATE([Revenue], ALLSELECTED('Product')))
```

**Share of Category**: Part of the group it belongs to. Format: `0.0%`

```dax
Share of Category =
DIVIDE([Revenue], CALCULATE([Revenue], REMOVEFILTERS('Product'[Product])))
```

**Rank**: 1 is the largest. Name every product column the visual shows inside `ALLSELECTED`, or each group starts again at 1. Format: `0`

```dax
Rank =
IF(HASONEVALUE('Product'[Product]) && NOT ISBLANK([Revenue]), RANKX(ALLSELECTED('Product'[Category], 'Product'[Product]), [Revenue]))
```

**Place Among All**: Also right when the reader chose only a few. `ALLSELECTED` would call number 7 "No. 2" when two are chosen. Use this one in sentences. Format: `0`

```dax
Place Among All =
IF(HASONEVALUE('Product'[Product]) && NOT ISBLANK([Revenue]), RANKX(ALL('Product'[Category], 'Product'[Product]), [Revenue]))
```

**Growth All Products**: For a line or note that says "all". With `ALLSELECTED` it would be the average of the **chosen** products, and the word "all" would be wrong. Format: `+0%;-0%;0%`

```dax
Growth All Products =
CALCULATE([Revenue Growth], REMOVEFILTERS('Product'))
```

**Running Share**: Adds up the shares from the largest down, to show how few products make most of the revenue. Format: `0.0%`

```dax
Running Share =
VAR _this = [Revenue]
VAR _all = ADDCOLUMNS(ALLSELECTED('Product'[Category], 'Product'[Product]), "@r", [Revenue])
RETURN
    IF(HASONEVALUE('Product'[Product]), DIVIDE(SUMX(FILTER(_all, [@r] >= _this), [@r]), SUMX(_all, [@r])))
```

## New and returning

**New Products**: Had their first sale ever in this period. Use your customer column to count new customers. Format: `#,##0`

```dax
New Products =
VAR _from = MIN('Calendar'[Date])
VAR _to = MAX('Calendar'[Date])
VAR _first = ADDCOLUMNS(VALUES(Sales[Product Key]), "@first", CALCULATE(MIN(Sales[Date]), REMOVEFILTERS('Calendar')))
RETURN
    COUNTROWS(FILTER(_first, [@first] >= _from && [@first] <= _to))
```

**Returning Products**: Sold in this period and also before it. Format: `#,##0`

```dax
Returning Products =
VAR _from = MIN('Calendar'[Date])
RETURN
    COUNTROWS(FILTER(VALUES(Sales[Product Key]), NOT ISBLANK(CALCULATE(MIN(Sales[Date]), 'Calendar'[Date] < _from))))
```

## Stock and balances

**Closing Balance**: For stock, bank balances and head count. These must **not** be added up over time: the year shows the last day's amount. Format: `#,##0`

```dax
Closing Balance =
CALCULATE(SUM(Sales[Quantity]), LASTNONBLANK('Calendar'[Date], CALCULATE(SUM(Sales[Quantity]))))
```

## Present on a day

**Tested.** How many are there on a day, when each row has a start and an end: animals in a shelter, patients, staff, open orders, rooms in use.

```dax
In Shelter =
VAR _day = MAX('Calendar'[Date])
RETURN
	CALCULATE(
		COUNTROWS(Animals),
		REMOVEFILTERS('Calendar'),
		Animals[Arrived] <= _day,
		Animals[Left] > _day || ISBLANK(Animals[Left])
	) + 0

Most at Once = MAXX(VALUES('Calendar'[Date]), [In Shelter])

Days Over = COUNTROWS(FILTER(VALUES('Calendar'[Date]), [In Shelter] > [Places Available])) + 0
```

- For a month or a year, it gives the number on the last day. Don't add days up.
- Someone who leaves on the day isn't counted here. Use `>=` if they should be. Ask the user.
- The data must also hold those who arrived before the first day you show, or the first weeks are too low.
- With two dates in one table, link both to the calendar. The second link is inactive, and a measure switches it on with `USERELATIONSHIP`.

## Words for titles and notes

**Chosen Filters**: Says what the page is filtered to.

```dax
Chosen Filters =
VAR _year = IF(ISFILTERED('Calendar'[Year]), CONCATENATEX(VALUES('Calendar'[Year]), 'Calendar'[Year], ", ", 'Calendar'[Year]), "All years")
VAR _cat = IF(ISFILTERED('Product'[Category]), CONCATENATEX(VALUES('Product'[Category]), 'Product'[Category], ", ", 'Product'[Category]), "all categories")
RETURN
    _year & ", " & _cat
```

**Headline**: A title that states the finding and follows the filters.

```dax
Headline =
VAR _g = [Growth Same Days]
RETURN
    IF(ISBLANK(_g), "Revenue by month", "Revenue is " & IF(_g >= 0, "up ", "down ") & FORMAT(ABS(_g), "0%") & " on last year")
```

**Best Months**: The top two in a sentence. The last sort settles ties: without it, `TOPN(2, …)` gives **every** month that shares second place, and the sentence runs out of its box. Change `DESC` to `ASC` for the lowest (keep the last `ASC`).

```dax
Best Months =
VAR _months = FILTER(ADDCOLUMNS(VALUES('Calendar'[Month Start]), "@r", [Revenue]), NOT ISBLANK([@r]))
VAR _top = TOPN(2, _months, [@r], DESC, 'Calendar'[Month Start], ASC)
RETURN
    IF(COUNTROWS(_months) > 2, "Best months: " & CONCATENATEX(_top, FORMAT('Calendar'[Month Start], "MMM yyyy", "en-US"), " and ", 'Calendar'[Month Start], ASC))
```

**Recent Growth**: The last three full months against the same months a year earlier. Put it next to the growth of the whole period: "up 138%" hides it when growth has fallen to 49%. It doesn't follow a date filter. Format: `+0.0%;-0.0%;0.0%`

```dax
Recent Growth =
VAR _end = EOMONTH([Last Data Date] + 1, -1)
VAR _now = CALCULATE([Revenue], DATESINPERIOD('Calendar'[Date], _end, -3, MONTH))
VAR _was = CALCULATE([Revenue], DATESINPERIOD('Calendar'[Date], EOMONTH(_end, -12), -3, MONTH))
RETURN
    IF(NOT ISBLANK(_now) && NOT ISBLANK(_was), DIVIDE(_now - _was, _was))
```

Then [try every sentence with every choice](../project-files/checking-and-tools.md#try-every-choice).

**Who Got Worse**: Compares only those that have an earlier figure, and names the ones that don't. Otherwise "no other clinic got worse" also speaks for a clinic that wasn't open last year. Here for a rate where higher is worse.

```dax
Who Got Worse =
VAR _all = ADDCOLUMNS(ALL(Clinic[Clinic]), "@now", [Missed Rate], "@was", [Missed Rate LY])
VAR _old = FILTER(_all, NOT ISBLANK([@now]) && NOT ISBLANK([@was]))
VAR _new = FILTER(_all, NOT ISBLANK([@now]) && ISBLANK([@was]))
VAR _bad = FILTER(_old, [@now] > [@was])
RETURN
    SWITCH(
        TRUE(),
        ISEMPTY(_old), "Nothing to compare with yet",
        ISEMPTY(_bad), "None got worse",
        "Worse: " & CONCATENATEX(_bad, Clinic[Clinic], ", ", Clinic[Clinic])
    )
        & IF(NOT ISEMPTY(_new), ". No earlier figures: " & CONCATENATEX(_new, Clinic[Clinic], ", ", Clinic[Clinic]))
```

(Run on 2026-12-14 on a clinic model, with its own measure names.)

**0% or empty?** `COUNTROWS` gives blank when nothing matches, so a rate of 0% becomes an empty cell. Next to the user's own formula, make a second measure for the pages. It shows 0% where there was something to count, and stays empty where there wasn't:

```dax
Missed Rate Shown =
IF([Rate Base] > 0, [Missed Rate] + 0)
```

**Round once**, from the exact number. 37.46% is 37%. Rounded to 37.5 first, it becomes 38%.

**No Data Note**: Shown when the filters leave nothing.

```dax
No Data Note =
IF(ISBLANK([Revenue]), "No sales for this choice. Clear a filter to see more.", "")
```

## Targets

`Revenue Target`, `Target Reached`, `Target Gap` and `Target Status` are in the [layouts model](../design-system/layouts/Layouts.SemanticModel/definition/tables/Sales.tmdl). For targets that come from a file, see [targets in a star schema](star-schema.md). Compare an unfinished period with the target **so far**, not the whole year's.

## Check a measure

1. Run it with [ask-model.ps1](../project-files/checking-and-tools.md#ask-an-open-project), by year, by month and by the main group.
2. Compare the total with the source file.
3. Look at the first period, the last one, one with no data, and the total row. That's where mistakes hide.
4. **Changing a measure that's already used?** Write down its results first, by group and in total, and run the same query after the change. Every difference needs a reason. Try the new version first with `DEFINE MEASURE` in a [query](../dax/writing-dax.md#queries), next to the old one.
5. Signs of a mistake: the same number on every row, two measures that are always equal, every rank 1, only blanks. More in [wrong numbers without an error](../dax/writing-dax.md#wrong-numbers-without-an-error).

## Sources

Our own formulas. Functions: [dax/](../dax/index.md).
