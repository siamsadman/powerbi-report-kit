# Writing Power Query (M)

Power Query loads and cleans data. Its language is called M. Every function is in [index.md](index.md). This page covers the rules around them.

In a project, M code goes in a table's `partition … = m` block. See [Sales.tmdl](../example/Example.SemanticModel/definition/tables/Sales.tmdl) for a working one.

## Basic shape

```powerquery
let
    Source = #table(type table [Name = text, Amount = number], {{"Tea", 5}, {"Cake", 12}}),
    Filtered = Table.SelectRows(Source, each [Amount] > 6)
in
    Filtered
```

- Steps are separated by commas. There's no comma before `in`.
- **Upper and lower case matter** everywhere: `Table.SelectRows` works, `table.selectrows` doesn't.
- Names with spaces are written `#"Changed Type"`.
- Comments: `// one line` or `/* several lines */`.

## Values

| Kind | Example |
| --- | --- |
| Text | `"Tea"`. A quote inside: `"say ""hi"""`. Line break: `"#(lf)"` |
| Number | `5`, `2.5` |
| True/false, empty | `true`, `false`, `null` |
| Date, date and time | `#date(2025, 12, 31)`, `#datetime(2025, 12, 31, 9, 30, 0)` |
| Length of time | `#duration(1, 0, 0, 0)` is one day |
| List | `{1, 2, 3}`, `{1..10}`, `{"a".."z"}` |
| Record | `[Name = "Tea", Price = 5]` |
| Function | `(x) => x * 2` |

`each [Amount] > 6` is short for `(_) => _[Amount] > 6`, where `_` is the current row or item.

**Reading values:** `MyRecord[Name]`, `MyList{0}` (counting starts at 0), `MyTable{0}[Name]`. Add `?` to get null instead of an error when something is missing: `MyRecord[Colour]?`.

## Operators

| Operator | Use |
| --- | --- |
| `+` `-` `*` `/` | Numbers, and dates with durations |
| `&` | Joins text, lists, records or tables |
| `=` `<>` `<` `<=` `>` `>=` | Compare |
| `and` `or` `not` | Logic, in lowercase |
| `??` | Use the right side if the left is null |
| `is` `as` | Test a type, require a type |

Numbers and text don't mix: `1 + "2"` is an error. Use `Text.From(1) & "2"`.

## Column types

Use these in `Table.TransformColumnTypes` and `Table.AddColumn`:

| Data | Type in M | Type in TMDL |
| --- | --- | --- |
| Whole number | `Int64.Type` | `int64` |
| Decimal number | `type number` | `double` |
| Money, 4 fixed decimals | `Currency.Type` | `decimal` |
| Percentage | `Percentage.Type` | `double` |
| Text | `type text` | `string` |
| Date | `type date` | `dateTime` |
| Date and time | `type datetime` | `dateTime` |
| True/false | `type logical` | `boolean` |

## Patterns that were run

These ran in Power BI Desktop on 2026-12-13.

**Clean up a table**

```powerquery
let
    Source = #table({"name ", "amount", "date"}, {{" tea", "5.50", "31/12/2025"}, {"cake ", "x", "01/02/2025"}}),
    Trimmed = Table.TransformColumnNames(Source, Text.Trim),
    Cleaned = Table.TransformColumns(Trimmed, {{"name", each Text.Proper(Text.Trim(_)), type text}}),
    Typed = Table.TransformColumnTypes(Cleaned, {{"amount", type number}, {"date", type date}}, "en-GB"),
    NoErrors = Table.ReplaceErrorValues(Typed, {{"amount", null}})
in
    NoErrors
```

Always give the culture (`"en-GB"` here) when text holds dates or decimals. Otherwise the result depends on the computer.

**Group and total**

```powerquery
let
    Source = #table(type table [Category = text, Amount = number], {{"Food", 5}, {"Food", 7}, {"Drinks", 3}}),
    Grouped = Table.Group(Source, {"Category"}, {
        {"Total", each List.Sum([Amount]), type number},
        {"Rows", each Table.RowCount(_), Int64.Type}
    })
in
    Grouped
```

**Merge two tables**

```powerquery
let
    Sales = #table(type table [Key = Int64.Type, Amount = number], {{1, 5}, {2, 7}, {9, 1}}),
    Products = #table(type table [Key = Int64.Type, Product = text], {{1, "Tea"}, {2, "Cake"}}),
    Merged = Table.NestedJoin(Sales, {"Key"}, Products, {"Key"}, "Match", JoinKind.LeftOuter),
    Expanded = Table.ExpandTableColumn(Merged, "Match", {"Product"})
in
    Expanded
```

To list rows with no match, use `JoinKind.LeftAnti`.

**Turn month columns into rows**

```powerquery
let
    Source = #table({"Product", "Jan", "Feb"}, {{"Tea", 1, 2}, {"Cake", 3, 4}}),
    Rows = Table.UnpivotOtherColumns(Source, {"Product"}, "Month", "Amount")
in
    Rows
```

**Build a date table**

```powerquery
let
    Start = #date(2025, 1, 1),
    End = #date(2025, 12, 31),
    Days = List.Dates(Start, Duration.Days(End - Start) + 1, #duration(1, 0, 0, 0)),
    Dates = Table.FromList(Days, Splitter.SplitByNothing(), type table [Date = date]),
    Year = Table.AddColumn(Dates, "Year", each Date.Year([Date]), Int64.Type),
    Month = Table.AddColumn(Year, "Month", each Date.ToText([Date], [Format = "MMM", Culture = "en-US"]), type text),
    MonthNo = Table.AddColumn(Month, "Month Number", each Date.Month([Date]), Int64.Type)
in
    MonthNo
```

**Handle errors**

```powerquery
let
    Values = {"12", "abc"},
    Safe = List.Transform(Values, each try Number.FromText(_, "en-US") otherwise null),
    Reason = (try Number.FromText("abc", "en-US"))[Error][Message]
in
    [Safe = Safe, Reason = Reason]
```

**Your own function, and repeating a step until done**

```powerquery
let
    AddTax = (amount as number, optional rate as nullable number) as number => amount * (1 + (rate ?? 0.1)),
    Doubling = List.Generate(() => 1, each _ < 100, each _ * 2)
in
    [Taxed = AddTax(100), TaxedMore = AddTax(100, 0.2), Doubling = Doubling]
```

## Surprises found while testing

- **The model ignores upper and lower case.** "Tea" and "TEA" are different in Power Query but become one value once loaded, spelled like the first one.
- Fuzzy matching (`Table.FuzzyNestedJoin` and similar) needs the columns typed as text first.
- `Arrow.Document` can't read what `Arrow.ToBinary` makes, and froze a refresh. Use `Arrow.FromBinary`.
- `Value.Firewall` stopped the refresh. Don't use it in your own queries.

## Loading data

CSV, Excel sheet and folder loading were tested. The database and online ones weren't. Full queries, parameters and refresh are in [data-and-refresh.md](../data-and-model/data-and-refresh.md).

| Source | Code |
| --- | --- |
| CSV file | `Csv.Document(File.Contents("C:\Data\sales.csv"), [Delimiter = ",", Encoding = 65001])` |
| Excel sheet | `Excel.Workbook(File.Contents("C:\Data\sales.xlsx"), null, true){[Item = "Sheet1", Kind = "Sheet"]}[Data]` |
| All files in a folder | `Folder.Files("C:\Data")` |
| SQL Server table | `Sql.Database("server", "database"){[Schema = "dbo", Item = "Sales"]}[Data]` |
| Web API | `Json.Document(Web.Contents("https://example.com", [RelativePath = "api/sales", Query = [year = "2025"]]))` |
| SharePoint files | `SharePoint.Files("https://company.sharepoint.com/sites/Team", [ApiVersion = 15])` |

- After a CSV or an Excel sheet, use `Table.PromoteHeaders` and then set the types.
- Use full file paths. Power BI Desktop doesn't accept relative ones.
- For web sources, keep the first address fixed and put the changing parts in `RelativePath` and `Query`.
- **Never type a password or key into M.** Power BI stores sign-in details separately.

## Speed

Power Query sends steps to the database when it can, which is called query folding. It's much faster on large tables.

- Filter rows and remove columns as early as possible.
- Put steps that can't be sent, such as `Table.Buffer` and `Table.AddIndexColumn`, last.

## Date format codes

Used in `Date.ToText` and `Date.FromText`, as `[Format = "dd/MM/yyyy", Culture = "en-GB"]`.

| Code | Gives | Code | Gives |
| --- | --- | --- | --- |
| `d` / `dd` | 5 / 05 | `yy` / `yyyy` | 25 / 2025 |
| `ddd` / `dddd` | Mon / Monday | `H` / `HH` | Hour, 24-hour clock |
| `M` / `MM` | 6 / 06 | `h` with `tt` | Hour with AM/PM |
| `MMM` / `MMMM` | Jun / June | `mm` / `ss` | Minutes / seconds |

**Different from DAX:** in M, `MM` is months and `mm` is minutes.

## Common mistakes

| Mistake | Do this |
| --- | --- |
| Wrong letter case in a name | Match it exactly |
| Text compared with different case | `Text.Contains(a, b, Comparer.OrdinalIgnoreCase)` |
| Rounding looks off: 2.5 becomes 2 | `Number.Round(x, 0, RoundingMode.AwayFromZero)` |
| "Today" is wrong after publishing | The Power BI service uses UTC. Convert from `DateTimeZone.UtcNow()` |
| New column has no type | Give the type as the last argument of `Table.AddColumn` |
| Refresh breaks when a column is missing | Pass `MissingField.Ignore` or `MissingField.UseNull` |

## Sources

[M language](https://learn.microsoft.com/en-us/powerquery-m/) · [Operators](https://learn.microsoft.com/en-us/powerquery-m/operators) · [Types](https://learn.microsoft.com/en-us/powerquery-m/type-conversion) · [Errors](https://learn.microsoft.com/en-us/powerquery-m/errors) · [Local and UTC time](https://learn.microsoft.com/en-us/powerquery-m/m-local-fixed-utc-variants) · [Date formats](https://learn.microsoft.com/en-us/powerquery-m/custom-date-and-time-format-strings) · [Query folding](https://learn.microsoft.com/en-us/power-query/query-folding-basics)
