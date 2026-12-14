# Custom visuals

Visuals that don't come with Power BI. Two were **tested** here, both free, certified and from AppSource:

- [Deneb](deneb.md), to design your own charts
- [HTML Content Secure](html-content.md), for cards and layouts in HTML

The other two kinds below come from Microsoft's authoring guidance and weren't tested.

## Should I use one?

- Check the [built-in visuals](choosing.md) first. They're supported, need no download and don't vanish.
- A custom visual is someone else's code running on your data. Some send data to outside services.
- **Prefer certified ones.** Microsoft has checked that they don't contact outside services. They also work in PowerPoint export and email subscriptions, where others don't.
- Many are free only up to a point. "Requires a license" often means too many data points for the free version, so try fewer categories first.
- AppSource visuals can update by themselves without warning.

## Find its internal name

Each visual has an ID, such as `htmlContent443BE3AD55E043BF878BED274D3A6865`. **Never guess it.** A wrong ID passes validation and then draws nothing. Get it in one of these ways:

- Add the visual in Desktop, save, and copy `visualType` from its `visual.json`.
- Open the `.pbiviz` file as a zip and read `visual.guid` in `package.json`.

The field names for `queryState` are in the same zip, in `resources/<ID>.pbiviz.json` under `capabilities.dataRoles`. `powerbi-report-author` doesn't know custom visuals.

## Register it in report.json

| Kind | In `report.json` | `visualType` |
| --- | --- | --- |
| AppSource | `"publicCustomVisuals": [ "<ID>" ]`. Several IDs can go in the list | `<ID>` |
| Your organisation's store | A package in `resourcePackages`, below | `<ID>_OrgStore` |
| A `.pbiviz` file | A package in `resourcePackages`, plus the files | `<ID>` |

**Organisation store.** Keep `path` empty. Don't use the `organizationCustomVisuals` setting: it passes validation, but the visual stays grey.

```json
{
  "name": "<ID>_OrgStore",
  "type": "OrganizationalStoreCustomVisual",
  "items": [ { "name": "resources/<ID>_OrgStore.pbiviz.json", "path": "", "type": "CustomVisualMetadata" } ]
}
```

**A `.pbiviz` file.** Unzip it into `<Name>.Report/CustomVisuals/<ID>/`, so `package.json` is there and the main file is in `resources/`. Then add:

```json
{
  "name": "<ID>",
  "type": "CustomVisual",
  "items": [ { "name": "<ID>.pbiviz.json", "path": "<ID>.pbiviz.json", "type": "CustomVisualMetadata" } ]
}
```

## When it doesn't show

| You see | Do this |
| --- | --- |
| "To see this custom visual, add it to this report first" | The entry in `report.json` is missing |
| An empty grey box | Wrong ID, or `_OrgStore` is missing |
| `PBIR_VISUAL_TYPE_UNKNOWN` from `validate` | Same causes. A passed check still doesn't prove it draws, so open it in Desktop |
| A licence message | Use fewer data points, or buy a licence |
| It's blocked | Your administrator controls which visuals are allowed |

## Sources (read 2026-12-13)

- [Where custom visuals come from](https://learn.microsoft.com/en-us/power-bi/developer/visuals/power-bi-custom-visuals), [importing](https://learn.microsoft.com/en-us/power-bi/developer/visuals/import-visual), [certified](https://learn.microsoft.com/en-us/power-bi/developer/visuals/power-bi-custom-visuals-certified), [organisation store](https://learn.microsoft.com/en-us/power-bi/developer/visuals/power-bi-custom-visuals-organization)
- [Microsoft's Power BI authoring guidance](https://github.com/microsoft/skills-for-fabric), version 0.3.25
