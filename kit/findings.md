# Findings: problems met before

Read this before building, and also `Outputs/_work/findings.md` if the project has one. **In a project, add new rows there**, in the same form: a newer kit replaces this file. Only the master copy of the kit adds them here. Newest first, also if you never found the cause. Keep it to things that can happen again in another report.

| Date | What you see | Cause | Fix |
| --- | --- | --- | --- |
| 2026-12-14 | A new shop or clinic doesn't appear in a chart, without any message | The spec has room for a fixed number of rows | [Rows that fit](visuals/deneb.md#it-must-stay-right-with-new-data-tested) |
| 2026-12-14 | The card shows the new target, the charts the old one | The target was typed into the spec | Add the target measure as a field |
| 2026-12-14 | The picture tool finds a report but no pages | The `.pbip` and its `.Report` folder have different names, or Desktop is still loading | Give both the same name, or wait a little |
| 2026-12-14 | A text box loses its last line for one filter choice | The text was only read, not seen, and grows with bigger numbers | [A picture](project-files/checking-and-tools.md#a-picture-of-another-choice) of the longest text |
| 2026-12-14 | An empty cell where 0% belongs | `COUNTROWS` gives blank when nothing matches | `IF([Rate Base] > 0, [Missed Rate] + 0)` ([more](data-and-model/common-measures.md#words-for-titles-and-notes)) |
| 2026-12-14 | "A function 'PLACEHOLDER' has been used in a True/False expression" | A measure inside a `CALCULATE` filter condition | Put the measure in a `VAR` first |
| 2026-12-14 | Text in a Deneb chart is missing, shapes are drawn | A signal was wrapped in `value`, so `fill` wasn't a colour | Write `{"signal": "..."}` directly |
| 2026-12-14 | Rows of a Deneb chart lie on top of each other after filtering | `RANKX` gives ties the same place, and the place sets the position | Break ties by name |
| 2026-12-14 | The last month of a financial year is month 0, in quarter 1 | `Number.Mod(-1, 12)` gives -1 in Power Query, not 11 | Add 12 first: `Number.Mod(m - start + 12, 12)` ([date table](data-and-model/calendars.md#the-date-table)) |
| 2026-12-14 | Sales per working day are far too low when nothing is chosen | Days before the first sale were counted too | Count only from the first to the last day with data ([measure](data-and-model/calendars.md#working-days)) |
| 2026-12-14 | "Up 115.1% on last year" when no year is chosen | Two years are compared with the one year that has an earlier one | Use [`Has Earlier Year`](data-and-model/common-measures.md). All samples have it since 2026-12-14; a project started from an older copy may not |
| 2026-12-14 | "6 products on target" when there's no target | The formula counts `[Target Gap] >= 0`, and a blank counts as 0 | Test `NOT ISBLANK` too, and give nothing when there's no target. Fixed in all samples |
| 2026-12-14 | A donut's colours move to other products when something is filtered | Power BI gives colours in order | One `dataPoint` entry for each product ([how](design-system/orchard.md#rules-that-made-it-work)) |
| 2026-12-14 | `layout` settings of a card, such as one under the other, do nothing | They're in the `default` entry | Put `orientation`, `rowCount` and `columnCount` in an entry without a selector |
| 2026-12-14 | A sentence lists nearly every month: "peaked in Jan and Feb and Mar and…" | `TOPN(2, …)` gives every row that shares second place | A last sort that settles ties ([measure](data-and-model/common-measures.md#words-for-titles-and-notes)), and [try every choice](project-files/checking-and-tools.md#try-every-choice) |
| 2026-12-14 | A line marked "all", or "No. 2", is wrong as soon as something is chosen | `ALLSELECTED` means the chosen ones, not all | `REMOVEFILTERS` or `ALL` ([measures](data-and-model/common-measures.md#share-and-rank)) |
| 2026-12-14 | A dashed average line runs through the numbers of the bars | The numbers stand at the ends of the bars, and some are near the average | Numbers in their own column ([chart](visuals/deneb-examples.md#bars-against-the-average)) |
| 2026-12-14 | A ranked list in HTML Content is in name order, although the visual has a sort | The sort field wasn't among the visual's fields | Also add the sort measure to `tooltips` |
| 2026-12-14 | A month without sales is missing from a chart's axis | Rows where every measure is blank are dropped | Add a measure such as `COUNTROWS('Calendar')` to the chart's fields |
| 2026-12-14 | `powerbi-desktop` shows `pages: []` for a renamed copy of a project | The report folder's name didn't match the `.pbip` | Rename both, and the path inside the `.pbip` |
| 2026-12-14 | Pages look finished, but a reader doesn't know what they are about | Only the menu button named the page | Title and subtitle on every page: [review.md](design-system/review.md#the-three-lines-every-page-needs) |
| 2026-12-14 | A fixed page has new mistakes: a missing last line, cut-off labels, a scroll bar | Deneb and HTML have fixed sizes inside, so they don't shrink with the visual | Change the sizes inside too, and look at every page again |
| 2026-12-14 | A picture of a page has empty charts | `powerbi-desktop` takes it before the page has loaded | Use `page-pictures.ps1`, which waits until the page stops changing |
| 2026-12-14 | A script stops with "Argument types do not match", or a list's `.Address` gives nonsense | PowerShell: `@()` around a `List[object]` can fail, and every list has its own hidden `Address` | Use `.ToArray()`, and `ForEach-Object { $_.Address }` |
| 2026-12-14 | Microsoft Learn answers 429 (too many requests) | It was read too fast. The block lasted a few minutes | Read a few pages at a time, with pauses, as `check-updates.ps1` does |
| 2026-12-13 | Text and lines in a Deneb chart have the first data colour instead of the text colour | `pbiColor('foreground')` doesn't exist, and gives no error | Write the colour itself ([how](visuals/deneb.md#colours)) |
| 2026-12-13 | A heading says "1 animal here now" after a click | Clicking a tile filters the headings too | `NoFilter` from the tiles to the headings ([how](report/page-features.md)) |
| 2026-12-13 | The last day of a step chart isn't drawn | `step-after` gives the last point no width | Use `step` |
| 2026-12-13 | A list of tiles has a scroll bar and nothing to scroll to | Rows for which the measure is empty still take room | `grid-auto-rows:0` and a fixed height ([how](design-system/design-your-own.md#what-went-wrong-in-the-full-test)) |
| 2026-12-13 | The background picture stays as it was after a new look | The picture uses a colour name that the look doesn't have. The script says so, but the line is easy to miss | Read every line `make-theme.ps1` prints |
| 2026-12-13 | The user found the first concept plain and boring | The rules said "Carbon-Light", "one main colour" and "built-in visuals first", so the AI played safe | Design from the subject, and show 3 or 4 different designs ([how](design-system/design-your-own.md)) |
| 2026-12-13 | Every category shows 100% of sales | `[Revenue]` inside `CONCATENATEX` is worked out per category, also in the total | Put the total in a variable before the loop |
| 2026-12-13 | An item changes colour when something is clicked | The chart's colours were sorted by value | Leave out `sort` on `color`, so colours follow the name |
| 2026-12-13 | Empty green arrows in the first year | The formula tests `growth >= 0`, and a blank counts as 0 | Test `ISBLANK` first and write "no last year" |
| 2026-12-13 | `ask-model.ps1` says "still opening" after Desktop has finished, with a `Get-CimInstance` error | That command fails in some shells | Fixed on 2026-12-14: the script now has a second way to find the project. Update the kit if you still see it |
| 2026-12-13 | Every bar or row shows the same number | The two tables aren't linked, or the link is on the wrong column | Add the [relationship](data-and-model/star-schema.md#relationships) |
| 2026-12-13 | Cards say "2K" or "500.0" | Automatic units round hard, and one decimal is also added to small numbers | Totals in money: `labelPrecision` `1L`. Counts and averages: `labelDisplayUnits` `1D`, which shows 1,825 ([how](design-system/design-system.md#cards)) |
| 2026-12-13 | Target reached is 31% everywhere | The targets and the sales weren't on the same scale | Compare the totals of both before building, and ask the user |
| 2026-12-13 | A slicer empties half the page | Targets exist per region, not per product category | Leave that slicer off the page, and make the measure blank at that level |
| 2026-12-13 | "Last year" growth looks terrible in an unfinished year: -23% when the same days gave +15% | The usual `SAMEPERIODLASTYEAR` compares 9 months with 12 | Use the [same-days version](data-and-model/common-measures.md#compared-with-last-year) |
| 2026-12-13 | Rank starts again at 1 in each group | `ALLSELECTED` named only the product column, so the category still filtered it | Name every column of that table the visual shows |
| 2026-12-13 | "A cyclic reference was encountered" at the first refresh, though no query uses itself | Not found. Seen twice on the sample data | Refresh again |
| 2026-12-13 | Tables stay empty after **Refresh now** | There can be two bars, one for relationships and one for data | Select it on both, or run [ask-model.ps1 -Refresh](project-files/checking-and-tools.md#ask-an-open-project) |
| 2026-12-13 | A setting does nothing and gives no error | Its `selector` > `metadata` doesn't match the `queryRef` exactly | Copy the `queryRef` |
| 2026-12-13 | `validate` says all is well, but a page looks wrong or the model doesn't load | It doesn't check looks, the model, or Deneb specs | Run the model check, and look at every page |

More: [mistakes that give no error](report/writing-visuals.md#mistakes-that-give-no-error), [when numbers look wrong](data-and-model/star-schema.md#when-numbers-look-wrong), [when loading fails](data-and-model/data-and-refresh.md#when-loading-fails), [when a report won't open](project-files/pbir-report.md#when-it-wont-open).
