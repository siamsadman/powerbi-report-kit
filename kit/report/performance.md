# Finding and fixing a slow report

Measure first, then fix the slowest thing. Guessing wastes time.

## 1. Measure

**Tested.** Use Performance analyzer in Desktop:

1. Open the slow page.
2. **Optimize > Performance analyzer > Start recording**.
3. Choose **Refresh visuals**, or click the slicer that feels slow.
4. Open the slowest visual in the list to see where its time went.

| What's slow | Meaning | Go to |
| --- | --- | --- |
| **DAX query** | The formula or the model | [Formulas](#3-fix-the-formulas), [Model](#4-fix-the-model) |
| **Direct query** | The database | [DirectQuery](#directquery) |
| **Visual display** | Too much to draw, or a slow custom visual | [Page](#2-fix-the-page) |
| **Other** | Waiting for other visuals | [Page](#2-fix-the-page) |

For scale, the six visuals on the test page took 112 to 318 ms each with 4,386 sales rows. Compare times on the same computer, and measure more than once.

**Copy query** gives you the visual's DAX, which you can run in DAX query view or DAX Studio.

## 2. Fix the page

Usually the quickest win.

- **Fewer visuals.** Each one sends its own query. Aim for 5 to 7 groups, and move detail to a [drill-through page](page-features.md#drill-through-page).
- **One card visual with several numbers**, not several cards.
- **Filter big tables.** Start with a recent period or a [Top N filter](page-features.md#top-n-and-relative-dates). Nobody reads 100,000 rows.
- **Turn off filtering between visuals** where it isn't useful. See [interactions](page-features.md#which-visuals-filter-each-other).
- **Test custom visuals** one at a time, and remove slow ones.
- **Slow slicers:** add an Apply button, so the page updates once. It's in **Optimize > Apply all slicers button**.

## 3. Fix the formulas

Try one change, measure again, and check the result is still the same. These help often, not always.

| Slow | Usually faster | Why |
| --- | --- | --- |
| `CALCULATE([Revenue], FILTER(Sales, Sales[Quantity] > 5))` | `CALCULATE([Revenue], KEEPFILTERS(Sales[Quantity] > 5))` | Filters one column, not the whole table |
| `[Revenue]` written four times | `VAR _r = [Revenue]` used four times | Worked out once |
| `SUMX(Sales, IF(Sales[Quantity] > 5, 1, 0))` | `CALCULATE(COUNTROWS(Sales), KEEPFILTERS(Sales[Quantity] > 5))` | No row-by-row work. Gives blank, not 0, when nothing matches |
| `SUMX(Sales, [Revenue])` | `SUM(Sales[Amount])` | A measure inside a loop is recalculated for each row |
| `IF([Revenue] = 0, BLANK(), [Profit] / [Revenue])` | `DIVIDE([Profit], [Revenue])` | Shorter, and handles zero |

- Loop over the smallest list that works, such as `VALUES('Product'[Product])` instead of `Sales`.
- Don't turn blanks into 0 without a reason. Visuals then have to show every empty combination.

**Checked:** except for the variable example, each pair gave the same numbers for every product and the total in Desktop. Whether they are faster depends on your data, and that wasn't measured.

## 4. Fix the model

A smaller model is nearly always a faster one.

1. **Remove columns nobody uses**, especially ones with many different values, such as IDs, comments and exact times.
2. **Load fewer rows.** Keep only the years people look at.
3. **Split date and time** into two columns, or drop the time.
4. **Use numbers, not text**, for keys that join tables.
5. **Use one sales table with lookup tables around it** (a star shape), not one wide table.
6. **Make extra columns in Power Query**, not with DAX, where possible.
7. **Keep relationships one-way.** Both-way filtering is slower and can give surprising results.
8. **Turn off auto date/time.** It adds a hidden table for every date column. In `model.tmdl`: `annotation __PBI_TimeIntelligenceEnabled = 0`, as in the example.
9. **Summarise** if daily or order-level detail is never used.

## If refreshing is slow

- Filter rows and remove columns in the first steps.
- Keep steps the database can do itself first. See [writing-m.md](../power-query/writing-m.md#speed).
- Turn off loading for helper queries.
- For big tables that mostly grow, use [incremental refresh](../data-and-model/data-and-refresh.md#incremental-refresh).

## DirectQuery

From Microsoft Learn, not tested here.

- Aim for visuals under 5 seconds. Over 30 is too slow to use.
- Add indexes in the database for the columns used in filters and joins.
- Keep measures simple: sums, counts, averages.
- If every key has a match, turn on **Assume referential integrity** for that relationship.
- Keep small lookup tables in Dual mode.
- While building, use **Optimize > Pause visuals** to stop queries until you're ready.

## Sources

Read 2026-12-13.

- [Optimization guide](https://learn.microsoft.com/en-us/power-bi/guidance/power-bi-optimization)
- [Performance analyzer](https://learn.microsoft.com/en-us/power-bi/create-reports/performance-analyzer) and [Optimize ribbon](https://learn.microsoft.com/en-us/power-bi/create-reports/desktop-optimize-ribbon)
- [Reducing import models](https://learn.microsoft.com/en-us/power-bi/guidance/import-modeling-data-reduction) and [star schema](https://learn.microsoft.com/en-us/power-bi/guidance/star-schema)
- [DAX variables](https://learn.microsoft.com/en-us/dax/best-practices/dax-variables)
- [DirectQuery guidance](https://learn.microsoft.com/en-us/power-bi/guidance/directquery-model-guidance)
- Microsoft's `powerbi-authoring` DAX speed patterns, version 0.3.25
