# Checking a report, and looking things up

`powerbi-report-author` is Microsoft's command-line tool for report files. It isn't an MCP server. These notes are for version 0.5.0. Not installed? See [new-computer.md](new-computer.md).

## Steps after every edit

1. **Validate the report.** Finds broken JSON, wrong field names and missing files, without opening Desktop.

   ```powershell
   powerbi-report-author validate "MyReport.pbip"
   ```

   It doesn't check the semantic model. What its messages mean: [json-schemas.md](json-schemas.md#check-a-file).

2. **Check the semantic model**, if you changed it. See [below](#check-the-semantic-model).
3. **Open the `.pbip` in Desktop** and select **Refresh now**, or [refresh by script](#ask-an-open-project). A new project has no data until then.
4. **Look at every page.** The validator can't see a wrong colour or an empty matrix row. On 2026-12-13 it passed a sample that had both.

## Check the semantic model

`validate` says "succeeded" even with a broken TMDL file (Tested). This reads the model files with Desktop's own library, without opening Desktop:

```powershell
& "kit/tools/check-model.ps1" "Outputs/Sales/Sales.SemanticModel"
```

`PROBLEM` means Desktop can't load the model. `LOOK` points at things that load but often give wrong numbers: tables without a relationship, keys of different types, filters that go both ways, no date table, measures without a format.

Add `-Report "Outputs/Sales/Sales.Report"` to check also that every field on the pages exists in the model, and that no setting points at a field the visual doesn't have. `validate` doesn't: it passed a card with a measure that isn't in the model (Tested).

| It finds (Tested) | Example message |
| --- | --- |
| Wrong property names | `hidden is not a supported property in the current context!` with the file and line |
| Wrong values | `Failed to convert the value 'integer' to the expected type DataType!` |
| Links to columns that don't exist | `Property ToColumn of object "relationship r" refers to an object which cannot be found` |
| A compatibility level that's too low | `1600 is below the minimal compatability level of 1702 needed for` … |

**It doesn't check** DAX, Power Query, or whether the data loads. For that, open the project and refresh. Tested with Desktop from the Microsoft Store. It also looks in the normal installer's folder.

For `definition.pbism`, see [checking one file](json-schemas.md#one-file-such-as-definitionpbism-tested).

## Ask an open project

This runs DAX on a project that's open in Desktop, through the connection Desktop offers to other programs. Use it to load the data, test measures and compare totals (Tested in PowerShell 7 and 5.1):

```powershell
& "kit/tools/ask-model.ps1" -Name Sales -Refresh -Query 'EVALUATE SUMMARIZECOLUMNS(''Calendar''[Year], "Revenue", [Revenue])'
```

- `-Name` is the start of the project's name, if several are open.
- `-File "checks.dax"` runs a file. It can hold several `EVALUATE` queries.
- `-Refresh` loads the data, like **Refresh now**. The pages then show it too, although the yellow bar can stay until you change page.
- It only reads, except for `-Refresh`. Model changes go in the files.

## Try every choice

A sentence or number that's right for everything can be wrong for one choice, and looking at two or three filters doesn't find that. Run every measure that makes text, or a place or average in a sentence, for **all** choices at once. Save this as a file in a temporary folder, with your own names, and run it with `-File`:

```dax
// Every choice, longest text first
EVALUATE
ADDCOLUMNS(
    CROSSJOIN(VALUES('Calendar'[Year]), VALUES('Product'[Product])),
    "Text", [Best Months], "Length", LEN([Best Months]), "Place", [Place Among All])
ORDER BY [Length] DESC

// The two smallest at once
EVALUATE
CALCULATETABLE(
    ROW("Text", [Best Months]),
    TREATAS(TOPN(2, ALL('Product'[Product]), [Revenue], ASC, 'Product'[Product], ASC), 'Product'[Product]))

// Nothing chosen that has data
EVALUATE
CALCULATETABLE(ROW("Text", [Best Months]), FILTER(ALL('Product'[Product]), FALSE()))
```

| Look at | Often wrong |
| --- | --- |
| The longest texts | A list that grew because of a tie. Does it fit its box? |
| The shortest, and the blank ones | Half a sentence, "up 0%" |
| The smallest groups | "50% late" from two orders |
| Two at once | "No. 2" of the two chosen, "all" that means the chosen ones, a subtitle that doesn't say something is chosen |

More than 50 rows? Add `-Rows 200`. Does one HTML measure make several sentences? Give each sentence its own measure, or its text can't be read here. (Tested on the sample project. On a real report it found three mistakes that pictures of two filters had missed.)

## A picture of another choice

A text can be right and still not fit. To see a page with another choice:

1. Copy the report's folder to a temporary folder, with `.pbi`, and open the copy in Desktop. Never do this in the user's report.
2. In the copy, find the slicers' `visual.json` under `pages/`. Replace the chosen value, such as `'Last 4 weeks'`, with `'Year to date'`. A slicer without a choice has no `filter` yet: take it from one that has.
3. `page-pictures.ps1 -Name Sales -Out "Outputs/_work/Sales/review/page 1/year to date" -Reload`. Loaded data counts as an unsaved change. In your own copy, `-Force` is fine.

Take at least: the longest text, the shortest period, the longest period. (Tested with three choices on three pages. It showed four mistakes that reading all the texts had missed.)

**Use another name for the copy,** so the tools don't mix it up with the user's open report. Rename the `.pbip` **and** the `.Report` folder, and change the `path` in the `.pbip`. With only one renamed, no pages are found.

## Try it with new data

Will new data arrive? Then the report has to work next month, not only today. Do this once, before the final review:

1. Copy the report **and** the data files to a temporary folder. Point the copy to the copied files. Never change the user's data.
2. Add to the copied files: a later month (copy the rows of the last month with later dates and new IDs), and one new item of each kind that can grow, such as a shop or a product.
3. Change each target a little.
4. Refresh the copy and take pictures of all pages.

| Look for | Often wrong |
| --- | --- |
| The new item | Missing, or drawn over the axis |
| Dates and periods in titles | Still the old month |
| The target | New in the cards, old in the charts |
| Sentences | Still about the old situation |

(Tested on two reports: numbers, dates and sentences followed. In both, a new clinic was missing, and in one the target was typed into five charts.)

## Search for words

The user wants "missed visits", never "no-shows"? Search before you show a page, and at the end:

```powershell
& "kit/tools/find-words.ps1" "Outputs/Sales" "no-show", "client"
```

`SEEN` is what readers see, also the report's name. `LOOK` is a name of a measure, a description, or a comparison with the data. Values from the data itself, such as a status in a slicer, aren't searched: look at the pages. It changes nothing. (Tested in PowerShell 7 and 5.1.)

## Measure and picture the pages

```powershell
& "kit/tools/check-layout.ps1" "Outputs/Sales/Sales.Report"
& "kit/tools/page-pictures.ps1" -Name Sales -Out "Outputs/_work/Sales/review/page 1/before"
```

**`check-layout.ps1`** reads the positions from the files, without Desktop. It finds pages without a title, overlaps, parts outside the page, edges that are almost in line, uneven gaps, too little space under the KPIs, missing alt text, and menus or filters that move between pages (Tested in PowerShell 7 and 5.1). `LOOK` can be on purpose.

**`page-pictures.ps1`** saves every page of the open report as a PNG, with data. `-Reload` first loads changed report files, so Desktop can stay open. Unsaved changes in Desktop would be lost, so it stops when Desktop reports any, until you add `-Force`. That stop was only tested with a made-up answer from Desktop, so **ask the user first** anyway. Changed measures need closing and opening. It uses Microsoft's `powerbi-desktop` command-line tool, which isn't an MCP server ([install](new-computer.md#check-the-computer)). It takes about 30 to 40 seconds a page (Tested with version 1.0.0).

How to use both: [review.md](../design-system/review.md).

## Save a version and go back

```powershell
& "kit/tools/save-version.ps1" "Outputs/Sales" -Note "before page 2"
& "kit/tools/save-version.ps1" "Outputs/Sales" -List
& "kit/tools/save-version.ps1" "Outputs/Sales" -Restore "2026-12-14 1530"
```

Makes a small zip in `Outputs/_work/Sales/versions/`. Going back replaces the pages, the model, the look and the background, and first saves how it is now. `plan.md`, the pool, the wireframes and the designs stay. The loaded data isn't in the zip, so select **Refresh now** if it's missing.

- It refuses to go back while the report is open in Desktop. Ask the user to close it.
- Ask before going back if the user changed anything since that version.
- Desktop must have saved its changes, or they aren't in the files yet.

**Tested** in PowerShell 7 and 5.1: after going back, every file was the same as before, added pages were gone, and the project opened in Desktop. Using Git? Then a commit does the same.

## Look up a name instead of guessing

| To find | Command |
| --- | --- |
| All visual types | `powerbi-report-author catalog list` |
| A visual's fields | `powerbi-report-author catalog describe barChart` |
| A visual's formatting groups | `powerbi-report-author formatting list-objects barChart` |
| Settings in one group | `powerbi-report-author formatting describe-object barChart legend` |
| A setting by name | `powerbi-report-author formatting search barChart "color"` |
| Any property of a project file | [json-schema-properties.md](json-schema-properties.md) |
| Any property of the semantic model | [tmdl-properties.md](../data-and-model/tmdl-properties.md) |
| How to write a value | `powerbi-report-author expr encode --kind color "#0F6CBD"` |

The same information is saved in [visual-reference/](../visual-reference/index.md).

## Start a new project

```powershell
powerbi-report-author scaffold "MyFolder" --name MyReport --model-path ../MyReport.SemanticModel
```

This makes the report only. Copy the model structure from [example/](../example/Example.pbip).

## Opening a project

With Desktop from the Microsoft Store, the tool's `preview` command couldn't find it. Pointing the tool at Desktop's `.exe` opened the report, but **data wouldn't load** ("Microsoft.PowerBI.OleDb is not registered").

**What works:** open the `.pbip` the normal way, by double-clicking it or with:

```powershell
Invoke-Item "MyReport.pbip"
```

## Sources

All of these commands were run on 2026-12-13.
