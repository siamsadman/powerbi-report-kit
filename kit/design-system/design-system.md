# Design system

One set of colours, sizes and rules, so every report looks like it belongs together. Based on IBM's **Carbon** and Microsoft's **Fluent**, cut down to what Power BI can use.

**Tested** in Power BI Desktop 2.160 on 2026-12-13: all four styles and one brand theme, each on an overview page and a page of mixed visuals. Export to PDF was tested with Carbon-Light. The published report and printing weren't.

| I want to | Go to |
| --- | --- |
| **Design this report** (the usual start) | [design-your-own.md](design-your-own.md) |
| Copy working parts and effects | [signature.md](signature.md) |
| Start from a plain finished page | [layouts.md](layouts.md) |
| Pick a look | [Styles](#pick-a-style) |
| Put it on a report | [Use it](#put-it-on-a-report) |
| Use a company's colours | [Brand](#add-a-brand) |
| Know which colour means what | [Colours](#colours) |
| Set text sizes and spacing | [Text](#text), [space](#space-and-shape) |
| Style a chart, card or table | [Charts](#charts), [cards](#cards), [tables](#tables) |
| Match Deneb and HTML Content | [Custom visuals](#deneb-and-html-content) |

Where to place things on the page: [page-design.md](../report/page-design.md).

## Pick a style

| Style | Look | Good for |
| --- | --- | --- |
| **Midnight** | Navy, orange and cyan, with glow. [Picture](previews/Midnight.jpg) | **Designed dashboards.** See [signature.md](signature.md) |
| **Aurora** | Purple, pink and blue, with glow. [Picture](previews/Aurora.jpg) | The same |
| **Harbour** | Light, navy sidebar, rounded. [Picture](previews/Harbour.jpg) | The same, and good for printing |
| **Carbon-Light** | Square corners, thin lines, strong blue. [Picture](previews/Carbon-Light.jpg) | Plain reports, dense tables |
| **Carbon-Dark** | The same on near-black. [Picture](previews/Carbon-Dark.jpg) | Screens on a wall, monitoring |
| **Soft-Light** | Rounded corners, light shadow, calmer blue. [Picture](previews/Soft-Light.jpg) | A friendlier look, or next to Microsoft apps |
| **Soft-Dark** | The same on dark grey. [Picture](previews/Soft-Dark.jpg) | Dark mode |

Use one style for the whole report. **Don't pick for the user, and don't settle for Carbon-Light because it's safe.** These are starting points. Usually you make [a look for the report itself](design-your-own.md#9-how-to-build-it), based on one of them. Say that light is easier to print.

The colour tables below are about Carbon and Soft. All colours of all seven styles are in [palettes.json](palettes.json). In the three designed looks, text and chart colours reach the same contrast. In Aurora, pink and light blue can look alike to some colour-blind readers, so write names next to them.

## Put it on a report

Close the report in Desktop, then run this from the `kit` folder's parent (Tested in PowerShell 7 and 5.1):

```powershell
& "kit/design-system/make-theme.ps1" -Style Carbon-Light -Report "MyReport.Report"
```

It copies the theme into the report and changes `report.json`. It also gives Deneb charts the style's config, unless you changed theirs by hand, and colours the background picture of [signature pages](signature.md). If scripts are blocked, start it with `powershell -ExecutionPolicy Bypass -File` and the same text after it.

**By hand:** copy a file from [themes/](themes) and follow [these steps](../report/writing-visuals.md#custom-theme-tested).

Then:

- **Remove colours fixed on visuals.** They beat the theme. Search `definition` for `#`.
- **Don't set colours, fonts or borders on single visuals** unless they carry a meaning. Let the theme do it.
- **If a visual needs its own colour, use a name, not a code**: `good` or `bad` (from a measure), `foreground` (text) or `foregroundNeutralTertiary` (grey). It then changes with the theme (Tested). Last year's line in the [layouts](layouts.md) does this.
- Text boxes follow the theme if `textStyle` has no `color` (Tested).

## Add a brand

```powershell
& "kit/design-system/make-theme.ps1" -Style Soft-Light -Brand "#E4572E" -Name Acme -Report "MyReport.Report"
```

Use several colours like this: `-Brand "#E4572E,#1B998B"`. The script:

- uses the brand colours first in charts, and the first one for buttons and colour scales
- darkens or lightens them until they can be read, and tells you when it did
- leaves out style colours that look too much like the brand
- warns if the brand looks like the "good" or "bad" colour

It doesn't check whether colour-blind readers can tell brand colours apart. Add labels if a chart uses several.

## What's in this folder

| File | What it is |
| --- | --- |
| [palettes.json](palettes.json) | The colours and shape of each style. **Change colours here** |
| [theme-template.json](theme-template.json) | The formatting of every visual, the same for all styles |
| [make-theme.ps1](make-theme.ps1) | Builds a theme from those two |
| [themes/](themes) | The finished themes, and a Deneb config for each |
| [design-your-own.md](design-your-own.md), [range.html](range.html) | How to design each report, and four very different sketches |
| [parts-list.md](parts-list.md) | What can be built with built-in visuals, HTML Content and Deneb, and what's proven |
| [paper/](paper/Paper.pbip) | A working page with its own look file, like a printed report |
| [orchard.md](orchard.md), [orchard/](orchard/Orchard.pbip) | A rich page with built-in visuals only |
| [signature.md](signature.md), [signature/](signature/Signature.pbip) | Two designed pages to copy, in a working project, and a concept page |
| [backdrop-template.svg](backdrop-template.svg) | The sidebar and glow behind those pages |
| [layouts.md](layouts.md), [layouts/](layouts/Layouts.pbip) | Four plain pages to copy, in a working project |

After a change, run the script once for each style with `-Style` only. It replaces the files in `themes/`. File names end in a code that changes with the contents, because Desktop can keep using an old copy of a file with the same name.

## Colours

Use a colour for its **job**, not because it looks nice.

| Job | Name in `palettes.json` | Carbon-Light | Carbon-Dark | Soft-Light | Soft-Dark |
| --- | --- | --- | --- | --- | --- |
| Page background | `canvas` | `#f4f4f4` | `#161616` | `#f5f5f5` | `#1f1f1f` |
| Cards | `surface` | `#ffffff` | `#262626` | `#ffffff` | `#292929` |
| Totals, notes | `surfaceAlt` | `#f4f4f4` | `#393939` | `#f5f5f5` | `#333333` |
| Text | `text` | `#161616` | `#f4f4f4` | `#242424` | `#ffffff` |
| Labels, axes | `textSecondary` | `#525252` | `#c6c6c6` | `#616161` | `#d6d6d6` |
| Lines, borders | `border` | `#e0e0e0` | `#393939` | `#e6e6e6` | `#424242` |
| Buttons, selection | `accent` | `#0f62fe` | `#0f62fe` | `#0f6cbd` | `#0f6cbd` |
| Good | `good` | `#198038` | `#42be65` | `#107c10` | `#54b054` |
| Watch | `neutral` | `#8e6a00` | `#f1c21b` | `#8a5a00` | `#f2c661` |
| Bad | `bad` | `#da1e28` | `#ff8389` | `#c50f1f` | `#f4838d` |
| Lowest value | `low` | `#d0e2ff` | `#002d9c` | `#cfe4fa` | `#0c3b5e` |
| Middle value | `middle` | `#4589ff` | `#4589ff` | `#479ef5` | `#2899f5` |
| Highest value | `high` | `#002d9c` | `#d0e2ff` | `#0c3b5e` | `#cfe4fa` |

All text reaches a contrast of 4.5 to 1 and all chart colours 3 to 1 on cards (checked by script).

### Chart colours, in order

| | 1 | 2 | 3 | 4 | 5 | 6 | 7 | Last |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| **Carbon-Light** | `#0f62fe` | `#9f1853` | `#6929c4` | `#b28600` | `#1192e8` | `#8a3800` | `#009d9a` | `#8d8d8d` |
| **Carbon-Dark** | `#4589ff` | `#d02670` | `#be95ff` | `#8e6a00` | `#33b1ff` | `#ba4e00` | `#08bdba` | `#8d8d8d` |
| **Soft-Light** | `#0f6cbd` | `#91005a` | `#a083c9` | `#89640a` | `#008aa9` | `#9a3d0c` |  | `#8f8f8f` |
| **Soft-Dark** | `#2899f5` | `#e3008c` | `#9470bd` | `#b27c00` | `#00a5af` | `#ca5010` |  | `#8f8f8f` |

- **Keep the order.** It was chosen so that neighbours look different, also to colour-blind readers. Colours further apart can still look alike, so label lines and slices directly when you can.
- **One series needs one colour.** Don't give every bar its own.
- **Same thing, same colour** on every page.
- **Red and green aren't in the list.** They only mean bad and good, and always come with a word, sign or icon.
- The last one is grey, for "Other" or for things in the background.
- More than 7 groups: show the largest and put the rest in "Other".

**From low to high:** use `low`, `middle`, `high`. They're the theme's `minimum`, `center` and `maximum`. In dark styles the lightest colour is the highest.

**Below and above a middle point:** Carbon suggests purple and teal when hot and cold don't fit: `#8a3ffc`, `#e0e0e0`, `#007d79`. On dark: `#be95ff`, `#525252`, `#08bdba`. The middle greys are our choice. Not tested in a chart.

## Text

Segoe UI, because every Windows computer has it. The designed looks use Bahnschrift, also part of Windows, for large numbers and headings. Carbon's own font, IBM Plex, would be replaced on computers without it.

| Use | Size | Weight | Set by |
| --- | --- | --- | --- |
| Page title | 20 pt | Semibold | The text box |
| Line under the page title | 11 pt | Normal | The text box |
| Number on a card | 24 pt | Semibold | Theme |
| Title of a visual | 12 pt | Semibold | Theme |
| Everything else: labels, axes, tables | 10 pt | Normal | Theme |

For a wall screen at 1920 x 1080, make everything about 1.5 times larger.

## Space and shape

- Everything on multiples of 8: 24 at the page edge, 16 between visuals.
- 16 inside each card. This comes from Power BI's base theme.
- Corners: 0 in Carbon. 8 for cards and 4 for buttons in Soft. 14 to 16 in the designed looks.
- Rounded corners need `showBorder` in `palettes.json` to be `true`. With the border off, charts got square corners (Tested).
- Cards sit on a slightly different background. Don't add dividers or boxes in boxes.
- A picture behind the page is fine if it's calm, such as the glow and sidebar in the [signature pages](signature.md). Don't put photos or patterns behind charts.

## Charts

| | Do this |
| --- | --- |
| Title | Say what it shows. The theme hides the automatic second title, which only repeats the field names |
| Legend | On top. None for one series |
| Axes | No axis titles if the title already says it. Few, faint gridlines |
| Lines | 2 px and straight, no dots |
| Bars | Sorted, starting at zero |
| Labels | On the bars, or an axis. Not both |
| Empty chart | Say why, in a note near the slicers, if a choice can lead to no data |

## Cards

One card visual with up to four numbers.

**Rounding:** automatic units turn 1,825 orders into "2K". In `objects` > `value`, with the number's `queryRef` as `metadata`, give money totals `"labelPrecision": 1L` ($302.8K) and counts and averages `"labelDisplayUnits": 1D` (1,825). Example: [cards](layouts/Layouts.Report/definition/pages/summary/visuals/cards/visual.json) (Tested).

Each number needs something to compare with: last year, a target or the average. The theme shows 4 in a row; set `layout` > `maxTiles` on the visual for another number. How to add the comparison: [card with a comparison](../report/writing-visuals.md#card-with-a-comparison-tested).

## Tables

The theme makes columns fill the width. Number headers then sit to the left of their numbers, so **align each number column** in `objects` (Tested). Setting it in the theme didn't work:

```json
"columnFormatting": [ {
  "properties": {
    "alignment": { "expr": { "Literal": { "Value": "'Right'" } } },
    "styleHeader": { "expr": { "Literal": { "Value": "true" } } }
  },
  "selector": { "metadata": "Sales.Revenue" }
} ]
```

`metadata` is the field's `queryRef`. Add one entry for each number column.

## Deneb and HTML Content

**Deneb:** use the matching config from [themes/](themes), such as `Carbon-Dark.deneb.json`, as `jsonConfig`. It sets the text and line colours. In the spec, use `pbiColor(0)` and `pbiColor('good')` rather than fixed colours. None of the [examples](../visuals/deneb-examples.md) depends on one style's colours. Bar and bullet were tested in all four styles, ten others in Carbon-Dark and Soft-Light.

**HTML Content:** use these in your CSS. The [card grid](../visuals/html-content.md#card-grid-tested) already does, and worked in all four styles (Tested).

| For | Write |
| --- | --- |
| Text | `var(--pbi-theme-fg,#161616)` |
| Main colour | `var(--pbi-theme-color-1,#0f62fe)` |
| Good and bad | `var(--pbi-theme-good,#198038)`, `var(--pbi-theme-bad,#da1e28)` |
| Lines | `var(--pbi-theme-bg-light,#e0e0e0)` |
| Under the mouse | `var(--pbi-theme-bg-neutral,#e8e8e8)` |

## Check before finishing

- [ ] One style for the whole report
- [ ] No fixed colours on visuals, except with a reason
- [ ] Red and green only for bad and good, with a word or sign
- [ ] Number columns and their headers aligned right
- [ ] The [review](review.md) is done, and the pages were looked at again after the last fix
- [ ] The [page checklist](../report/page-design.md#check-before-finishing)

## Sources and licences (read 2026-12-13)

- Carbon, by IBM, [Apache 2.0](https://github.com/carbon-design-system/carbon/blob/main/LICENSE): colours from `@carbon/colors` 11.63.0, themes from `@carbon/themes` 11.87.0. Guidance: [chart colours](https://carbondesignsystem.com/data-visualization/color-palettes/), [dashboards](https://carbondesignsystem.com/data-visualization/dashboards/), [chart parts](https://carbondesignsystem.com/data-visualization/chart-anatomy/)
- Fluent UI, by Microsoft, [MIT](https://github.com/microsoft/fluentui/blob/master/LICENSE): most colours of the Soft styles

**Changed from the originals:** a different order of chart colours with fewer of them, some other status colours, Segoe UI, and Power BI sizes. The colours are free to use, but don't present a report as an IBM or Microsoft product.
