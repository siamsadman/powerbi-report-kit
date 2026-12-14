# JSON schemas of the project files

Which `$schema` address goes in which file, how the versions work, and how to check a file. Every property of every file is listed in [json-schema-properties.md](json-schema-properties.md). Parts marked **Tested** were tried in Power BI Desktop 2.160 on 2026-12-13.

| I want to | Go to |
| --- | --- |
| Copy the right `$schema` line | [Which schema for which file](#which-schema-for-which-file) |
| Know which version to use | [Versions](#versions) |
| Check my files | [Check a file](#check-a-file) |
| See all properties and allowed values | [json-schema-properties.md](json-schema-properties.md) |
| Write a file from scratch | [Smallest files that work](#smallest-files-that-work) |

## What a schema is

A JSON schema is a rule book for one kind of file. It says which properties exist, which are needed, and which values are allowed. The `$schema` line at the top of a file says which rule book it follows.

The semantic model isn't JSON. Its files are TMDL and have no `$schema` line; their rules are in [tmdl-properties.md](../data-and-model/tmdl-properties.md). Only `definition.pbism` next to them has one.

## Which schema for which file

Every address starts with `https://developer.microsoft.com/json-schemas/fabric/` and ends with `/schema.json`. The middle part is in the table:

| File | Needed? | Middle of the address | Newest |
| --- | --- | --- | --- |
| `<Name>.pbip` | No | `pbip/pbipProperties/1.0.0` | 1.0.0 |
| `.platform` | For Fabric Git | `gitIntegration/platformProperties/2.0.0` | 2.1.0 |
| **Report** | | | |
| `definition.pbir` | **Yes** | `item/report/definitionProperties/2.0.0` | 2.0.0 |
| `definition/version.json` | **Yes** | `item/report/definition/versionMetadata/1.0.0` | 1.0.0 |
| `definition/report.json` | **Yes** | `item/report/definition/report/3.3.0` | 3.3.0 |
| `definition/reportExtensions.json` | No | `item/report/definition/reportExtension/1.0.0` | 1.0.0 |
| `pages/pages.json` | No | `item/report/definition/pagesMetadata/1.1.0` | 1.1.0 |
| `pages/<page>/page.json` | **Yes** | `item/report/definition/page/2.1.0` | 2.1.0 |
| `visuals/<visual>/visual.json` | **Yes** | `item/report/definition/visualContainer/2.13.0` | 2.13.0 |
| `visuals/<visual>/mobile.json` | No | `item/report/definition/visualContainerMobileState/2.8.0` | 2.8.0 |
| `bookmarks/bookmarks.json` | No | `item/report/definition/bookmarksMetadata/1.0.0` | 1.0.0 |
| `bookmarks/<name>.bookmark.json` | No | `item/report/definition/bookmark/2.1.0` | 2.1.0 |
| `.pbi/localSettings.json` | No | `item/report/localSettings/1.0.0` | 1.0.0 |
| **Semantic model** | | | |
| `definition.pbism` | **Yes** | `item/semanticModel/definitionProperties/1.0.0` | 1.0.0 |
| `modelReference.json` | No | `item/semanticModel/modelReference/2.0.0` | 2.0.0 |
| `.pbi/localSettings.json` | No | `item/semanticModel/localSettings/1.1.0` | 1.1.0 |
| `.pbi/editorSettings.json` | No | `item/semanticModel/editorSettings/1.0.0` | 1.0.0 |
| `.pbi/unappliedChanges.json` | No | `item/semanticModel/unappliedChanges/1.0.0` | 1.0.0 |

**"Newest"** is what Microsoft had published on 2026-12-13.

**Themes** use another place:

`https://raw.githubusercontent.com/microsoft/powerbi-desktop-samples/main/Report%20Theme%20JSON%20Schema/reportThemeSchema-2.160.json`

Change the number to match your Desktop version. More in [theme-files.md](../themes/theme-files.md#shape-of-the-file).

**No public schema:** `diagramLayout.json`, `.pbi/daxQueries.json`, `.pbi/tmdlscripts.json`, and the old single-file `report.json` and `model.bim`. Don't edit the first three by hand.

**Shared schemas** are used inside the others and never go in a `$schema` line: `visualConfiguration` (what's in `visual`), `filterConfiguration`, `formattingObjectDefinitions` and `semanticQuery` (how fields and filters are written).

## Versions

There are **two different versions** in these files. Don't mix them up:

| | Example | Says |
| --- | --- | --- |
| The number in the `$schema` address | `page/2.1.0` | Which properties this file may use |
| The `version` property | `"version": "4.0"` in `definition.pbir` | Which format the folder uses |

**The `version` property:**

| File | Value | Means |
| --- | --- | --- |
| `.pbip` | `1.0` | The only one in use |
| `definition.pbir` | `4.0` or higher | Report in separate files. `1.0` is the old single file |
| `definition.pbism` | `4.0` or higher | Model in TMDL allowed. `1.0` is `model.bim` only |
| `version.json` | `2.0.0` | Report format |
| `.platform` | `2.0` | Under `config` |

**The schema number** has three parts, such as 2.13.0:

- The middle number goes up when something is added, often with the monthly Desktop release. The notes are in the [changelogs](https://github.com/microsoft/json-schemas/blob/main/fabric/item/report/README.md).
- The first number goes up for bigger changes, such as a new way to write a theme's version.

**Which to use:** copy the numbers from a project your Desktop just saved, or from the [example](../example/Example.pbip). You don't have to keep files at the newest number. An older one is fine as long as the file uses only what that version has.

- `report.json`, `page.json`, `visual.json` and the other files in `definition/` must match their address **exactly**.
- `.pbip`, `definition.pbir`, `definition.pbism` and the `.pbi` files accept any number with the same first part.

**What Desktop did with other numbers (Tested on `visual.json`):** it opened both an older number (2.0.0) and one that doesn't exist (2.99.0) without a message. So a project that opens doesn't prove the number is right. Online, Fabric may be stricter; that wasn't tested.

## Check a file

| Check | Covers | Doesn't cover |
| --- | --- | --- |
| `powerbi-report-author validate` | `.pbip` and everything in the report | **The semantic model** |
| `Test-Json`, below | Any single file, such as `definition.pbism` | Files that use shared schemas |
| [Model check](checking-and-tools.md#check-the-semantic-model) | All TMDL files | DAX and Power Query mistakes |
| VS Code | Any file, while you type | Mistakes between files |

### The report

```powershell
powerbi-report-author validate "MyReport.pbip"
```

What its messages mean (Tested):

| Message | Meaning |
| --- | --- |
| `must NOT have additional properties (property: "colour")` | That name isn't allowed there. Check spelling and place |
| `/displayOption must be equal to constant` | The value isn't in the allowed list. It appears once for each allowed value |
| `must have required property` | Something needed is missing |
| `PBIR_JSON_FILE_NO_SCHEMA` | No `$schema` line |
| `PBIR_SCHEMA_UNREACHABLE` | **A warning only:** the address is wrong or you're offline, so that file was **not checked** |

It reports "succeeded" even when `definition.pbism` or a TMDL file is broken (Tested). Check those separately.

### One file, such as `definition.pbism` (Tested)

In PowerShell 7:

```powershell
$text = Get-Content "MyReport.SemanticModel/definition.pbism" -Raw; Test-Json -Json $text -Schema (Invoke-WebRequest ($text | ConvertFrom-Json).'$schema').Content
```

`True` means it's fine. Otherwise it names the wrong property. This also works for `.pbip`, `.platform`, `definition.pbir`, `version.json`, `pages.json` and `bookmarks.json`. For `report.json`, `page.json`, `visual.json` and bookmarks, use `validate`.

### In Desktop (Tested)

| Mistake | What happens |
| --- | --- |
| Wrong property in `page.json` | Empty report, and a window: "Your report has issues that could not be resolved". It names the property and the file |
| Wrong property in `definition.pbism`, or version `1.0` with TMDL files | A window titled "Issues were found", and the project doesn't open |

Close Desktop and fix the file. Don't save.

## Smallest files that work

These hold only what's needed. All passed `validate` or `Test-Json`.

`MyReport.pbip`:

```json
{
  "$schema": "https://developer.microsoft.com/json-schemas/fabric/pbip/pbipProperties/1.0.0/schema.json",
  "version": "1.0",
  "artifacts": [ { "report": { "path": "MyReport.Report" } } ]
}
```

`MyReport.SemanticModel/definition.pbism`:

```json
{
  "$schema": "https://developer.microsoft.com/json-schemas/fabric/item/semanticModel/definitionProperties/1.0.0/schema.json",
  "version": "4.2"
}
```

`MyReport.Report/definition.pbir`:

```json
{
  "$schema": "https://developer.microsoft.com/json-schemas/fabric/item/report/definitionProperties/2.0.0/schema.json",
  "version": "4.0",
  "datasetReference": { "byPath": { "path": "../MyReport.SemanticModel" } }
}
```

`definition/version.json`:

```json
{
  "$schema": "https://developer.microsoft.com/json-schemas/fabric/item/report/definition/versionMetadata/1.0.0/schema.json",
  "version": "2.0.0"
}
```

`definition/pages/pages.json`:

```json
{
  "$schema": "https://developer.microsoft.com/json-schemas/fabric/item/report/definition/pagesMetadata/1.1.0/schema.json",
  "pageOrder": [ "overview" ],
  "activePageName": "overview"
}
```

`definition/pages/overview/page.json`:

```json
{
  "$schema": "https://developer.microsoft.com/json-schemas/fabric/item/report/definition/page/2.1.0/schema.json",
  "name": "overview",
  "displayName": "Overview",
  "displayOption": "FitToPage",
  "height": 720,
  "width": 1280
}
```

For `report.json`, copy [the example's](../example/Example.Report/definition/report.json), because it has to list the theme files. For visuals, see [writing-visuals.md](../report/writing-visuals.md).

`powerbi-report-author scaffold` makes all the report files for you. See [checking-and-tools.md](checking-and-tools.md#start-a-new-project).

## Find newer versions

Look in [the schema folder on GitHub](https://github.com/microsoft/json-schemas/tree/main/fabric/item/report/definition), where each kind of file has one folder per version. Or open any address from the table in a browser. Desktop writes newer numbers itself when you save.

## Sources (read 2026-12-13)

- [Microsoft's published schemas](https://github.com/microsoft/json-schemas/tree/main/fabric) and their [release notes](https://github.com/microsoft/json-schemas/blob/main/fabric/item/report/README.md)
- [Report folder](https://learn.microsoft.com/en-us/power-bi/developer/projects/projects-report) and [semantic model folder](https://learn.microsoft.com/en-us/power-bi/developer/projects/projects-dataset) on Learn
- Tests on a copy of the example project
