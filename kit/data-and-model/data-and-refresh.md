# Loading real data and keeping it fresh

How to connect files and databases, and what has to be set up so a published report updates. CSV, Excel and folder loading were **tested** in Desktop, with totals checked. Anything about databases, gateways or the Power BI service comes from Microsoft Learn and wasn't tested here.

## Before loading

- Load only the columns and rows the report needs. It's easy to add more later.
- Use one table for events (sales) and one for each thing they're about (products, dates). See [modeling-and-dax.md](modeling-and-dax.md).
- **Never put passwords or keys in these files.** Desktop asks for sign-in details and stores them separately.

## Put the location in a parameter

**Tested.** Then moving the files, or switching from a test to a live server, is one change. In `definition/expressions.tmdl`:

```tmdl
/// Folder that holds the source files
expression DataFolder = "C:\Data" meta [IsParameterQuery=true, Type="Text", IsParameterQueryRequired=true]

	annotation PBI_ResultType = Text
```

Use a full path. Desktop doesn't accept relative ones.

## Files (Tested)

Each block goes under `source =` in the table's `partition`, as in the [example](../example/Example.SemanticModel/definition/tables/Sales.tmdl). Every column in the result also needs a `column` in the table.

**CSV**

```powerquery
let
	Source = Csv.Document(File.Contents(DataFolder & "\sales.csv"), [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]),
	Headers = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
	Types = Table.TransformColumnTypes(Headers, {{"Order Date", type date}, {"Region", type text}, {"Amount", Currency.Type}}, "en-US")
in
	Types
```

- `65001` is UTF-8. With the wrong number, letters like é come out garbled.
- `"en-US"` says how dates and decimals are written in the file. Use the file's own format, such as `"en-GB"` for 31/12/2025.
- `QuoteStyle.Csv` allows line breaks inside quoted text.

**Excel sheet**

```powerquery
let
	Source = Excel.Workbook(File.Contents(DataFolder & "\regions.xlsx"), null, true),
	Sheet = Source{[Item = "Regions", Kind = "Sheet"]}[Data],
	Headers = Table.PromoteHeaders(Sheet, [PromoteAllScalars = true]),
	Types = Table.TransformColumnTypes(Headers, {{"Region", type text}, {"Manager", type text}, {"Target", Int64.Type}})
in
	Types
```

- For an Excel table, use its name and `Kind = "Table"`. It's safer than a sheet, because notes and blank rows around it are ignored. The headers are already in place, so skip `Table.PromoteHeaders`. **Tested.**
- Keep the second setting `null`. With `true`, numbers and dates can be read differently on another computer.
- Old `.xls` and `.xlsb` files need an extra Microsoft driver. Save them as `.xlsx` instead.

**All CSV files in a folder**

```powerquery
let
	Files = Folder.Files(DataFolder & "\monthly"),
	Csvs = Table.SelectRows(Files, each Text.Lower([Extension]) = ".csv" and not Text.StartsWith([Name], "~")),
	Read = Table.AddColumn(Csvs, "Data", each Table.PromoteHeaders(Csv.Document([Content], [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]), [PromoteAllScalars = true])),
	Combined = Table.Combine(Read[Data]),
	Types = Table.TransformColumnTypes(Combined, {{"Order Date", type date}, {"Region", type text}, {"Amount", Currency.Type}}, "en-US")
in
	Types
```

New files are picked up at the next refresh. All files need the same column names.

## Databases and online files (not tested)

There was no database server to test with. Check these when you first use them.

| Source | Code |
| --- | --- |
| SQL Server | `Sql.Database(Server, Database){[Schema = "dbo", Item = "Sales"]}[Data]` |
| One SharePoint or OneDrive file | `Excel.Workbook(Web.Contents("https://company.sharepoint.com/sites/Team/Shared Documents/regions.xlsx"), null, true)` |
| SharePoint files | `SharePoint.Files("https://company.sharepoint.com/sites/Team", [ApiVersion = 15])` |

- For one SharePoint file, copy the path from Excel (**File > Info > Copy path**) and remove `?web=1` from the end.
- For SQL Server, filter rows and pick columns first, so the server does that work. If **View Native Query** is available on the last step in Power Query Editor, it does.

## Import or DirectQuery?

Use **Import** unless you have a clear reason not to.

| | Import | DirectQuery |
| --- | --- | --- |
| Where the data is | Copied into the model | Stays in the database |
| Speed | Fast | Depends on the database |
| How fresh | Last refresh | Live, apart from short-term caching |
| Choose it when | Nearly always | The data is too big to copy, must stay put, or must be nearly live |
| Limits | 1 GB model without Premium or Fabric | 1 million rows per query, 4 minutes per query, fewer Power Query and DAX features |

- You can mix them: large sales table in DirectQuery, small lookup tables set to **Dual**.
- A whole Import model can't simply be switched to DirectQuery. Decide early.
- DirectQuery from a server on your own network needs a gateway too. Everyone sees the same rows unless you add [roles](../sharing/security.md).
- Aim for under 5 seconds per visual. Over 30 is a poor experience.
- No automatic year, quarter and month drill-down, so use a date table.
- In TMDL it's `mode: import`, `mode: directQuery` or `mode: dual` in the partition. Only `import` was tested with data. More, including Direct Lake and size limits: [semantic-model.md](semantic-model.md#storage-modes).

## Refreshing a published report

1. Publish from Desktop.
2. In the Power BI service, open the semantic model's **Settings**.
3. Enter the sign-in details for each source. They aren't published with the report.
4. If a source is on a computer or private network, connect a gateway.
5. Turn on **Refresh**, set the time zone and times, and choose who gets failure emails.
6. Run **Refresh now** once and check **Refresh history**.

| Limit | Pro | Premium or Fabric |
| --- | --- | --- |
| Scheduled refreshes a day | 8 | 48 |
| Longest refresh | 2 hours | 5 hours |

- After **4 failures in a row**, Power BI turns the schedule off.
- After **2 months** with nobody opening the report, it pauses.

### Do I need a gateway?

A gateway is a small Windows program that lets Power BI reach data on your own network.

| Data is in | Gateway? |
| --- | --- |
| A file on your PC, such as `C:\Data` | Yes |
| A server in the office | Yes |
| OneDrive for work or SharePoint Online, by web address | No |
| A cloud database Power BI can reach directly | No |
| Office data **and** cloud data joined in one query | Yes, for both |

- **Standard:** shared, managed, and works with DirectQuery. Put it on a computer that's always on.
- **Personal:** one person, import only.
- A model can only use one gateway connection, so set up all its private sources there.

**Simplest setup for files:** keep them in SharePoint or OneDrive for work, so no gateway is needed.

**Set it up** (from Learn):

1. In the service, open **Settings > Manage connections and gateways > New > On-premises**.
2. Enter the server and database **exactly as they are in the report**. `SERVER\INSTANCE` and its IP address count as different, and then the gateway isn't offered.
3. Add everyone who publishes with this source to its user list.
4. In the model's settings, choose the connection under **Gateway and cloud connections** and select **Apply**.

Every private source in the model must be added, or the gateway isn't offered at all.

## Incremental refresh

For large tables. Only recent data is reloaded and older data is kept. Works with Pro; the live option needs Premium.

**What was tested:** Desktop opened the text below and loaded only the 2025 rows. The policy itself only runs after publishing, and that wasn't tested.

1. Add two parameters with exactly these names to `expressions.tmdl`. Desktop loads only this range:

```tmdl
expression RangeStart = #datetime(2025, 1, 1, 0, 0, 0) meta [IsParameterQuery=true, Type="DateTime", IsParameterQueryRequired=true]

	annotation PBI_ResultType = DateTime

expression RangeEnd = #datetime(2026, 1, 1, 0, 0, 0) meta [IsParameterQuery=true, Type="DateTime", IsParameterQueryRequired=true]

	annotation PBI_ResultType = DateTime
```

2. Filter the table. The date column must be `type datetime`. Use `>=` on one side and `<` on the other, or some rows load twice:

```powerquery
Table.SelectRows(Types, each [Order Date] >= RangeStart and [Order Date] < RangeEnd)
```

3. Add the policy to the table, right after the `table` line. This keeps 3 years and reloads the last 2 months. `sourceExpression` is the same query as the partition:

```tmdl
	refreshPolicy
		policyType: basic
		rollingWindowGranularity: year
		rollingWindowPeriods: 3
		incrementalGranularity: month
		incrementalPeriods: 2
		sourceExpression =
				let
					...
				in
					Window
```

- The source must be able to filter by date itself, as SQL databases do. With one big CSV file, the whole file is still read every time.
- After publishing, **don't publish the model again from Desktop**. That removes the stored history. Change only the model's definition with a tool such as ALM Toolkit (Premium).
- You can't download the model back as a `.pbix`.

## When loading fails

| Message or sign | Likely cause |
| --- | --- |
| Can't find the file | Wrong folder, or a relative path |
| Column of the table wasn't found | A column was renamed in the source |
| Couldn't convert to Number or Date | The wrong culture, such as `"en-US"` for a UK file |
| Strange letters | Wrong `Encoding` |
| Works in Desktop, fails online | No sign-in details or gateway set up |
| Tables are empty after opening a PBIP | Normal. PBIP files hold no data, so choose **Refresh now**. There can be two bars, one for relationships and one for data; select it on both |
| "A cyclic reference was encountered during evaluation" on the first refresh, though no query uses itself | Seen on 2 first refreshes of the sample data on 2026-12-13, while the same files loaded normally at other times. Close the message and refresh again; that worked. Cause not found. If it keeps coming back, look for a query that really does refer to itself |

## Sources

Read 2026-12-13.

- [CSV](https://learn.microsoft.com/en-us/power-query/connectors/text-csv), [Excel](https://learn.microsoft.com/en-us/power-query/connectors/excel), [SharePoint and OneDrive files](https://learn.microsoft.com/en-us/power-query/sharepoint-onedrive-files)
- [Data refresh](https://learn.microsoft.com/en-us/power-bi/connect-data/refresh-data) and [scheduled refresh](https://learn.microsoft.com/en-us/power-bi/connect-data/refresh-scheduled-refresh)
- [Data gateways](https://learn.microsoft.com/en-us/power-bi/connect-data/service-gateway-onprem)
- [DirectQuery](https://learn.microsoft.com/en-us/power-bi/connect-data/desktop-directquery-about) and [storage modes](https://learn.microsoft.com/en-us/power-bi/connect-data/service-dataset-modes-understand)
- [Incremental refresh](https://learn.microsoft.com/en-us/power-bi/connect-data/incremental-refresh-overview), [setting it up](https://learn.microsoft.com/en-us/power-bi/connect-data/incremental-refresh-configure) and [advanced options](https://learn.microsoft.com/en-us/power-bi/connect-data/incremental-refresh-xmla)
