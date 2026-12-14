# Checking data before building

Bad data gives a beautiful report with wrong numbers. Check first, tell the user what you found, then fix it in Power Query. **Never change the source files.**

## Check Excel and CSV files

```powershell
& "kit/tools/check-data.ps1" "C:\Data"
```

Give it a file or a folder. It changes nothing. **Tested** in PowerShell 7 and 5.1 on deliberately messy files. It finds:

- the separator and encoding, rows above the header, empty columns, total rows mixed in with the data
- the type of each column, blanks, and the lowest and highest value
- copies of rows, keys that repeat, the same name written in different ways, spaces around text
- dates written in more than one way, and dates that could be read two ways
- text in number columns, numbers below zero, Excel errors, months spread over columns
- **likely links between tables**, and the values that don't match

It reads the first 50,000 rows of each table (`-MaxRows` changes that). `-NoExamples` leaves values out of the result, for private data. It can't know what's *wrong*, only what looks odd.

## Check a model that's already loaded

Open the project in Desktop and use [ask-model.ps1](../project-files/checking-and-tools.md#ask-an-open-project):

```dax
EVALUATE ROW(
    "Rows", COUNTROWS(Sales),
    "First day", MIN(Sales[Date]),
    "Last day", MAX(Sales[Date]),
    "Without a product", COUNTROWS(FILTER(Sales, ISBLANK(RELATED('Product'[Product])))),
    "Blank amounts", COUNTBLANK(Sales[Amount]),
    "Below zero", COUNTROWS(FILTER(Sales, Sales[Amount] < 0))
)
```

`COLUMNSTATISTICS()` gives the lowest, highest and number of different values of every column at once: `EVALUATE COLUMNSTATISTICS()`.

## Ask the user

These change the numbers, so the user decides. Give your suggestion each time.

| Found | Ask | Usual choice |
| --- | --- | --- |
| Negative amounts | Are these returns? Should revenue include them? | Keep them, and show returns separately |
| Copies of whole rows | Real repeat sales, or loaded twice? | Remove them if an order number is repeated too |
| A code with no match | Which shop is `099`? | Keep the sale and show it as "Unknown" |
| Blank or `N/A` amounts | Is it zero, or not known? | Not known: leave blank and say how many |
| The same name in different ways | Are `Card` and `card` the same? | Yes, use one |
| Dates that could be day or month first | Is `03/04` 3 April or 4 March? | Look at the other rows, and at the country |
| An end date before the start date | Are the two dates mixed up, or is one wrong? | Mixed up: swap them. Not known: leave out of time measures, and say how many |
| Starts before the first full year | Show that part? | Keep the rows, because they may still be open, but don't show or compare those months |
| An unfinished last month or year | Show it? | Yes, with "Data until ..." and a same-days comparison |

Write the answers in `plan.md`.

## Fix it in Power Query

**Tested** on the messy files, unless it says otherwise. How to load files: [data-and-refresh.md](data-and-refresh.md).

| Problem | Step |
| --- | --- |
| Rows above the header | `Table.Skip(Sheet, 2)`, then `Table.PromoteHeaders` |
| Spaces around headers | `Table.TransformColumnNames(Headers, Text.Trim)` |
| Total rows in the data | `Table.SelectRows(Step, each [Invoice No] <> "Total")` |
| Rows loaded twice | `Table.Distinct(Step)` for whole rows, `Table.Distinct(Step, {"Product Code"})` for one per key |
| `card`, ` Card ` | `Table.TransformColumns(Step, {{"Payment", each Text.Proper(Text.Trim(_)), type nullable text}})`. Brand names change too: `bKash` becomes `Bkash`, so fix those with `Table.ReplaceValue` |
| `N/A` or `TBD` in a number column | `Table.TransformColumns(Step, {{"Amount", each try Number.FromText(_, "en-US") otherwise null, type nullable number}})`. It also reads `1,234` |
| Codes like `007` | Type `type text`, never a number |
| Months spread over columns | `Table.UnpivotOtherColumns(Step, {"Region"}, "Month", "Target")` |
| Codes with no match | Add one row to the lookup table: `Table.InsertRows(Stores, Table.RowCount(Stores), {[Store ID = "099", Store = "Unknown", Region = "Unknown"]})` |

**Two date styles in one column.** Try one, then the other. Put the clear style first:

```powerquery
Table.TransformColumns(Step, {{"Date", each
    if Text.Contains(_, "/")
    then Date.FromText(_, [Format = "dd/MM/yyyy", Culture = "en-GB"])
    else Date.FromText(_, [Format = "yyyy-MM-dd", Culture = "en-US"]), type date}})
```

Don't hide problems. `try ... otherwise null` on every column makes a wrong date disappear without a word. Use it where you know why, and count the blanks afterwards.

## Check again after loading

Compare these with the source, without Power BI: number of rows, total amount, first and last date. Any difference needs a reason you can name, such as "18 copies removed".

## Sources

Our own tests on 2026-12-13. Functions: [power-query/](../power-query/index.md).
