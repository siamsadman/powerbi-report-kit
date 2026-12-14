# PBIP projects: folders, opening, editing outside Desktop

## What's in a project

```
<Name>.pbip            optional shortcut to a report folder
<Name>.Report/         see pbir-report.md
<Name>.SemanticModel/  see below and tmdl.md
.gitignore             ignores **/.pbi/localSettings.json and **/.pbi/cache.abf
```

- Open the project from the `.pbip` or straight from a report's `definition.pbir`. One folder can hold several reports and models.
- PBIX to PBIP and back is possible only through Desktop's **File > Save as**, not by script.

## Semantic model folder

What a semantic model is and what goes in it: [semantic-model.md](../data-and-model/semantic-model.md). The `$schema` address for each JSON file: [json-schemas.md](json-schemas.md).

| File | Purpose | Edit by hand? |
| --- | --- | --- |
| `definition.pbism` | **Required.** Settings and format version. `1.0` = TMSL only; `4.0`+ = TMSL or TMDL. [Its properties](json-schema-properties.md#definitionpbism) | Yes |
| `definition/` | The model as TMDL. Replaces `model.bim` | Yes |
| `model.bim` | The model as TMSL (older format) | Yes |
| `diagramLayout.json` | Diagram view | **No** |
| `.platform` | Links the item to Fabric Git | Leave alone |
| `DAXQueries/`, `TMDLScripts/` | Saved query and script tabs (`.dax`, `.tmdl`) | Yes |
| `.pbi/cache.abf` | Local data cache. Without it the project opens with no data | No; don't commit |
| `modelReference.json` | Points to a model in Analysis Services instead of holding one | Only for that case |
| `.pbi/localSettings.json` | Per-user settings | No; don't commit |
| `.pbi/editorSettings.json` | Editor settings shared with others | Leave alone |
| `.pbi/unappliedChanges.json` | Pending Power Query edits | Apply or discard in Desktop first |

## Editing while Desktop is open

This works, but the reload feature is in **preview**.

Needs: Desktop August 2026 or later, with **Options > Preview features > Detect and reload external PBIP changes** turned on, then a restart.

1. Save in Desktop first.
2. Edit and save the files.
3. Select **Apply external changes** in Desktop's banner. Unsaved Desktop changes are lost.

Limits:

- Not editable outside Desktop during the preview: `definition.pbir`, `report.json`, `mobileState.json`, `semanticModelDiagramLayout.json`. Learn doesn't say whether `report.json` here means only the legacy file or also `definition/report.json`. Safest: close Desktop before editing either.
- It reloads the whole report or model, resets filters, and never reloads `cache.abf`.
- If `unappliedChanges.json` exists, applying it overwrites query edits made outside Desktop.

## Rules that prevent broken files

- UTF-8 **without BOM**. Desktop writes CRLF line endings, so turn on Git `autocrlf`.
- Windows paths are limited to 260 characters by default. Use a short root folder and short table names.
- Don't edit auto date/time tables. A date column added outside Desktop doesn't get one.
- On composite or Direct Lake models, customising synced objects needs `changedProperties`, and removing them needs the `PBI_RemovedChildren` annotation.

## Not supported

Sensitivity labels, report linguistic schema, Power BI Report Server's Desktop, saving straight to OneDrive or SharePoint, deploying to Azure or SQL Server Analysis Services.

## Sources (read 2026-12-13)

- [Projects overview](https://learn.microsoft.com/en-us/power-bi/developer/projects/projects-overview)
- [Semantic model folder](https://learn.microsoft.com/en-us/power-bi/developer/projects/projects-dataset)
- [Edit files externally](https://learn.microsoft.com/en-us/power-bi/developer/projects/projects-external-editing)
