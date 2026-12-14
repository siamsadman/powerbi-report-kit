# PBIR: the report folder

PBIR is the default report format. It splits the report into one JSON file per page, visual and bookmark. The older PBIR-Legacy format is a single `report.json` at the top of the report folder and doesn't support outside editing.

## Files

```
<Name>.Report/
  definition.pbir               REQUIRED: points to the model
  definition/
    version.json                REQUIRED
    report.json                 REQUIRED: report filters, theme, formatting
    reportExtensions.json       report-level measures
    pages/
      pages.json                page order, active page
      <page>/
        page.json               REQUIRED per page: size, page filters
        visuals/<visual>/
          visual.json           REQUIRED per visual: position, query, formatting
          mobile.json           mobile layout
    bookmarks/
      bookmarks.json            order and groups
      <name>.bookmark.json
  StaticResources/RegisteredResources/   themes, images, private visuals
  CustomVisuals/                         private custom visuals only
```

## Linking to the model (`definition.pbir`)

```json
{
  "$schema": "https://developer.microsoft.com/json-schemas/fabric/item/report/definitionProperties/2.0.0/schema.json",
  "version": "4.0",
  "datasetReference": { "byPath": { "path": "../Sales.SemanticModel" } }
}
```

- `version`: `1.0` = legacy only; `4.0` or higher = legacy or PBIR.
- `byPath`: relative path with `/`. Desktop opens the model for editing too.
- `byConnection`: a model in a Fabric workspace; the model isn't editable. Required when deploying through the Fabric REST API, where `"connectionString": "semanticmodelid=<id>"` is enough.

## Rules

- Every file starts with a `$schema` URL that also sets its version. Which address goes in which file, and how to check it: [json-schemas.md](json-schemas.md). Every property: [json-schema-properties.md](json-schema-properties.md).
- Page, visual and bookmark names: letters, digits, underscores and hyphens only. Desktop **silently ignores** folders with other characters.
- Default names are 20-character IDs. Renaming is allowed but can break references. Restart Desktop afterwards.
- A resource file only loads if `report.json` has an entry for it. Replacing an already registered file is supported.
- `pageBinding.name` must be unique in the report. Watch for this when copying pages.
- A copied bookmark loses settings for visuals that don't exist in the new report.
- Filters, slicer selections and similar settings can store **real data values** in these files. Check before sharing.
- `annotations` (name/value pairs on report, page or visual) are ignored by Desktop, so scripts can use them.

## When it won't open

- **Blocking error** (bad schema, missing required property): Desktop names the file. Fix it and reopen.
- **Non-blocking error** (such as a wrong `activePageName`): Desktop fixes it and warns you.

## Finding a visual's folder

Turn on **Options > Report settings > Report objects > Copy object names when right clicking**, then right-click the visual and choose **Copy object name**.

## Limits (enforced by the service)

1,000 pages per report, 1,000 visuals per page, 1,000 resource files, 300 MB of resources, 300 MB of report files.

## Legacy conversion

Saving an edited legacy report converts it to PBIR automatically. Backups are kept for 30 days in Desktop and 28 days in the service.

## Sources (read 2026-12-13)

- [Report folder and PBIR](https://learn.microsoft.com/en-us/power-bi/developer/projects/projects-report)
- [Published JSON schemas](https://github.com/microsoft/json-schemas/tree/main/fabric/item/report/definition) (GitHub, linked from Learn)
