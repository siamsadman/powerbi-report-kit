# HTML Content visual

A free custom visual by Daniel Marsh-Patrick that shows HTML from a measure. Use it for cards, lists and layouts that Power BI's own visuals can't do. From the visual's [documentation](https://html-content.com/docs/category/getting-started) for version 2.0.

**Tested** means it ran in Power BI Desktop 2.160 on 2026-12-13, with the Secure edition. The Regular edition, exporting and the published report weren't tested.

| I want to | Go to |
| --- | --- |
| Choose between Secure and Regular | [Editions](#which-edition) |
| Put it in a report | [Add it](#add-it-to-a-project) |
| **Copy designed cards, rings, lists and headings** | [Signature pages](../design-system/signature.md#the-parts) |
| Copy a simple card grid | [Cards](#card-grid-tested) |
| Make a table or clickable rows | [Table](#table-tested), [rows with bars](#rows-with-bars-tested) |
| Add tooltips or clicking to filter | [Tooltips](#tooltips-tested), [filtering](#clicking-to-filter-tested) |
| Use the report's colours | [Theme colours](#follow-the-report-theme) |
| Look up a setting | [Settings](#settings-under-objects) |
| Find out why something is missing | [When it looks wrong](#when-it-looks-wrong) |

For a picture inside a table or card, use an [SVG measure](../report/html-and-svg.md) instead. For a chart, use [Deneb](deneb.md).

## How it works

1. A measure returns HTML for **one row**.
2. The columns in **Context** decide how many rows there are.
3. The **row template** goes around each row, and the **body template** goes around all of them.
4. The **stylesheet** holds the CSS.

Before version 2.0, people built everything in one giant measure. Don't: with no rows, clicking to filter and report page tooltips can't work.

The result looks like this, so these are the names to use in CSS:

```html
<div id="htmlContent">
  <div class="htmlViewerEntry">row 1</div>
  <div class="htmlViewerEntry">row 2</div>
</div>
```

With your own row template, `htmlViewerEntry` is added to the row's outer element. A row also gets the class `hover` under the mouse, and `unselected` when another row is picked.

## Which edition

| | Secure (certified) | Regular |
| --- | --- | --- |
| `visualType` | `htmlContent443BE3AD55E043BF878BED274D3A6865` | `htmlContent443BE3AD55E043BF878BED274D3A6855` |
| Export to PDF and PowerPoint | Yes | No |
| Images, fonts and pages from the web | No | Yes, if the other site allows it |
| Scripts | Removed | Run, but not officially supported |
| Unsafe HTML | Removed | Kept. You must trust everything in the measure |

Only the 65 and 55 near the end differ. **Start with Secure.** It was called "HTML Content (lite)" before version 2.0. Some organisations block visuals that aren't certified. Both need Desktop from July 2024 or later.

## Add it to a project

1. In `report.json`, add `"publicCustomVisuals": [ "htmlContent443BE3AD55E043BF878BED274D3A6865" ]`. Desktop downloads the visual when the report opens, without a Microsoft sign-in (Tested).
2. Write a measure that returns HTML. It doesn't need a data category.
3. Use the visual. The field key is `content`, and nothing under `objects` is required:

```json
"visual": {
  "visualType": "htmlContent443BE3AD55E043BF878BED274D3A6865",
  "query": { "queryState": {
    "content": { "projections": [ {
      "field": { "Measure": { "Expression": { "SourceRef": { "Entity": "Sales" } }, "Property": "HTML Text" } },
      "queryRef": "Sales.HTML Text", "nativeQueryRef": "HTML Text"
    } ] }
  } },
  "drillFilterOtherVisuals": true
}
```

### Fields

| Key | Name in Desktop | Takes |
| --- | --- | --- |
| `content` | Values | One measure or column holding HTML |
| `sampling` | Context (called Granularity before 2.0) | Columns that make one row per value. Needed for clicking to filter |
| `tooltips` | Tooltips | Measures |

### Writing the measure

- Use **single quotes** for HTML attributes. Double quotes must be doubled in DAX.
- Return `BLANK()` for rows you don't want. They're dropped.
- Format numbers with `FORMAT(x, "#,0", "en-US")`, especially in widths, so a decimal comma can't break the CSS.
- Write symbols as codes, such as `&#9650;` for ▲ (Tested).

## Card grid (Tested)

Six cards with a coloured edge, a big number and green or red growth. The heading total and the CSS come from measures too.

````
measure 'HTML Cards' = ```
		VAR _up = [Revenue Growth] >= 0
		RETURN
			IF(
				NOT ISBLANK([Revenue]),
				"<div class='card'><div class='name'>" & SELECTEDVALUE('Product'[Product]) & "</div>"
					& "<div class='big'>" & FORMAT([Revenue], "$#,0,.0K", "en-US") & "</div>"
					& "<div class='" & IF(_up, "up", "down") & "'>" & IF(_up, "&#9650; ", "&#9660; ") & FORMAT([Revenue Growth], "0.0%", "en-US") & " vs last year</div></div>"
			)
		```
````

````
measure 'HTML Body' = ```
		"<h2>Revenue " & FORMAT([Revenue], "$#,0", "en-US") & "</h2><div class='grid'>{{content}}</div>"
		```
````

````
measure 'HTML Css' = ```
		"h2{margin:0 0 8px;color:var(--pbi-theme-fg,#333)}"
			& ".grid{display:grid;grid-template-columns:repeat(3,1fr);gap:10px}"
			& ".card{padding:10px 12px;border-radius:8px;border:1px solid var(--pbi-theme-bg-light,#E5E7EB);border-left:4px solid var(--pbi-theme-color-1,#0F6CBD);color:var(--pbi-theme-fg,#333)}"
			& ".name{font-size:12px;opacity:.7}.big{font-size:24px;font-weight:600}"
			& ".up{font-size:12px;color:var(--pbi-theme-good,#1A7F37)}.down{font-size:12px;color:var(--pbi-theme-bad,#B42318)}"
			& ".card:hover{background:var(--pbi-theme-bg-neutral,#F3F4F6)}"
		```
````

Fields: `HTML Cards` in `content`, `Product[Product]` in `sampling`, `Units Sold` in `tooltips`. Then:

```json
"objects": {
  "templates": [ { "properties": {
    "bodyTemplate": { "expr": { "Measure": { "Expression": { "SourceRef": { "Entity": "Sales" } }, "Property": "HTML Body" } } },
    "rowTemplate": { "expr": { "Literal": { "Value": "'{{row}}'" } } }
  } } ],
  "stylesheet": [ { "properties": {
    "stylesheet": { "expr": { "Measure": { "Expression": { "SourceRef": { "Entity": "Sales" } }, "Property": "HTML Css" } } }
  } } ],
  "crossFilter": [ { "properties": { "enabled": { "expr": { "Literal": { "Value": "true" } } } } } ]
}
```

- A measure can drive `bodyTemplate`, `stylesheet` and `noDataMessage`, but **not** `rowTemplate`.
- A measure in `bodyTemplate` or `stylesheet` sees the whole filter, not one row. Here it gives the total.
- Change `repeat(3,1fr)` for another number of columns.
- Lines and text follow the theme, and worked in light and dark (Tested). The shading under the mouse wasn't checked.

## Table (Tested)

The measure returns a whole `<tr>`, the row template is just `{{row}}`, and the body template holds the table:

```tmdl
	measure 'HTML Table Row' = "<tr><td>" & SELECTEDVALUE('Product'[Product]) & "</td><td>" & FORMAT([Revenue], "$#,0") & "</td></tr>"
```

Body template: `<table><thead><tr><th>Product</th><th>Revenue</th></tr></thead><tbody>{{content}}</tbody></table>`

```css
#htmlContent table { width: 100%; border-collapse: collapse }
#htmlContent td,
#htmlContent th { padding: 6px; text-align: left; border-bottom: 1px solid #E5E7EB }
```

## Rows with bars (Tested)

The measure returns one row's HTML, and the column in `sampling` makes the rows:

````
measure 'HTML Row' = ```
		VAR _w = FORMAT(DIVIDE([Revenue], MAXX(ALLSELECTED('Product'[Product]), [Revenue])) * 100, "0", "en-US")
		RETURN
			IF(
				NOT ISBLANK([Revenue]),
				"<b>" & SELECTEDVALUE('Product'[Product]) & "</b> <span class='num'>" & FORMAT([Revenue], "$#,##0") & "</span>"
					& "<div class='track'><div class='fill' style='width:" & _w & "%'></div></div>"
			)
		```
````

```json
{
  "visualType": "htmlContent443BE3AD55E043BF878BED274D3A6865",
  "query": {
    "queryState": {
      "content": {
        "projections": [
          {
            "field": {
              "Measure": {
                "Expression": {
                  "SourceRef": {
                    "Entity": "Sales"
                  }
                },
                "Property": "HTML Row"
              }
            },
            "queryRef": "Sales.HTML Row",
            "nativeQueryRef": "HTML Row"
          }
        ]
      },
      "sampling": {
        "projections": [
          {
            "field": {
              "Column": {
                "Expression": {
                  "SourceRef": {
                    "Entity": "Product"
                  }
                },
                "Property": "Product"
              }
            },
            "queryRef": "Product.Product",
            "nativeQueryRef": "Product"
          }
        ]
      }
    }
  },
  "objects": {
    "templates": [
      {
        "properties": {
          "bodyTemplate": {
            "expr": {
              "Literal": {
                "Value": "'<h3>Revenue by product</h3>{{content}}'"
              }
            }
          },
          "rowTemplate": {
            "expr": {
              "Literal": {
                "Value": "'<div class=\"card\">{{row}}</div>'"
              }
            }
          }
        }
      }
    ],
    "stylesheet": [
      {
        "properties": {
          "stylesheet": {
            "expr": {
              "Literal": {
                "Value": "'.card{padding:8px;margin:0 0 6px;border-radius:6px;background:var(--pbi-theme-bg-light,#eee);color:var(--pbi-theme-fg,#333)}\n.num{float:right;color:var(--pbi-theme-color-1,#0F6CBD)}\n.track{height:6px;margin-top:6px;background:rgb(75,85,99);border-radius:3px}\n.fill{height:6px;background:var(--pbi-theme-color-2,#C94F16);border-radius:3px}'"
              }
            }
          }
        }
      }
    ],
    "crossFilter": [
      {
        "properties": {
          "enabled": {
            "expr": {
              "Literal": {
                "Value": "true"
              }
            }
          }
        }
      }
    ]
  }
}
```

Clicking a product filtered the table beside it and faded the other rows.

## Clicking to filter (Tested)

Needs a column in `sampling` and `crossFilter` > `enabled` set to `true`.

- Clicking a row filters the other visuals and fades the other rows. Clicking it again clears it.
- To fade them your own way, set `useTransparency` to `false` and style `.htmlViewerEntry.unselected`. This worked: `filter: grayscale(1); opacity: .3`.
- **Switch it off for one part** with `data-hc-suppress`, for example on a button or note: `<td data-hc-suppress='all'>`. Clicking that cell did nothing (Tested). Values: `filter`, `context-menu`, `tooltip`, `all`, or several with spaces between.
- Right-clicking a row offers drill-through, if a page for it exists (not tested).

## Tooltips (Tested)

**One per row:** add measures to `tooltips`. Hovering shows the Context columns and those measures. Report page tooltips use the Context columns (not tested).

**On any element,** even with a single measure. Add the class `tooltipEnabled` and pairs of title and value with the same ending:

````
measure 'HTML Tip' = ```
		"<p style='font-size:18px'>Total <b class='tooltipEnabled' data-tooltip-title-a='Units' data-tooltip-value-a='" & FORMAT([Units Sold], "#,0") & "' data-tooltip-title-b='Profit' data-tooltip-value-b='" & FORMAT([Profit], "$#,0") & "'>" & FORMAT([Revenue], "$#,0") & "</b></p>"
		```
````

## Follow the report theme

**Text is black unless you set it**, even in a dark theme. In testing, text without a colour was almost invisible on a dark page. Set `color` in your CSS for everything, including headings in `bodyTemplate`.

The visual gives your CSS the theme's colours. Add a fallback, since a theme may not set them all:

```css
.value { color: var(--pbi-theme-color-1, #0F6CBD); }
.down  { color: var(--pbi-theme-bad, #B42318); }
```

| Group | Names after `--pbi-theme-` |
| --- | --- |
| Data colours | `color-1`, `color-2` and so on. Here 1 **is** the first data colour |
| Text and background | `fg`, `fg-neutral-secondary`, `fg-neutral-tertiary`, `fg-selected`, `bg`, `bg-light`, `bg-neutral`, `hyperlink` |
| Status | `good`, `neutral`, `bad` |
| Colour scale | `min`, `center`, `max` |

In Windows high contrast, `#htmlContent` gets the class `pbi-theme-hc`. Only `fg`, `bg`, `fg-selected` and `hyperlink` mean something then.

## Markdown (Tested)

Set `contentFormatting` > `format` to `'markdown'`. Headings, lists, bold, italic and tables all worked. Use `UNICHAR(10)` for line breaks and leave an empty line before a list or table:

````
measure 'HTML Markdown' = ```
		"## Summary" & UNICHAR(10) & UNICHAR(10) & "- Revenue is **" & FORMAT([Revenue], "$#,0") & "**" & UNICHAR(10) & "- Margin is *" & FORMAT([Profit Margin], "0%") & "*" & UNICHAR(10) & UNICHAR(10) & "| Item | Value |" & UNICHAR(10) & "| --- | --- |" & UNICHAR(10) & "| Units | " & FORMAT([Units Sold], "#,0") & " |"
		```
````

## Settings (under `objects`)

| Card | Setting | Default | Meaning |
| --- | --- | --- | --- |
| `templates` | `bodyTemplate` | `{{content}}` | HTML around all rows. Can be a measure |
| | `rowTemplate` | empty, works as `<div>{{row}}</div>` | HTML around each row, with `{{row}}` for its content |
| `stylesheet` | `stylesheet` | empty | CSS. Can be a measure |
| `contentFormatting` | `format` | `html` | Or `markdown` |
| | `fontFamily`, `fontSize`, `fontColour`, `align` | Segoe UI, 11, black, left | Text defaults. Note the spelling of `fontColour`. **Ignored when a stylesheet is used** |
| | `overrideInlineStyling` | false | Makes those defaults beat styles in the HTML. For text pasted from Word or Outlook |
| | `hyperlinks` | false | Lets links open. Only http and https |
| | `userSelect` | false | Lets readers select text |
| | `noDataMessage` | "No data available to display" | Can be a measure |
| | `renderMode` | `rebuild` | Or `reconcile`, to keep unchanged rows |
| | `showRawHtml` | false | Shows the HTML as text |
| | `enableDiagnostics` | false | See [below](#when-it-looks-wrong) |
| `crossFilter` | `enabled` | false | Click a row to filter other visuals |
| | `useTransparency`, `transparencyPercent` | true, 70 | Fades rows that aren't selected |
| `compatibility` | `legacyRendering` | false | Old look of version 1. Leave it out |

- Leave `stylesheet.test` alone. It does nothing.
- Numbers need `D` (`"50D"`). Text goes in single quotes inside the value. Line breaks in CSS are written `\n`.
- `fontColour` uses the normal colour shape: `{ "solid": { "color": { "expr": … } } }`.

## What Secure removes

**Removed completely:**

- `<script>`, `<iframe>`, `<object>`, `<embed>`, `<link>`, `<meta>`, `<form>`, and their contents. In SVG also `<use>` and `<foreignObject>`.
- Any element with a handler such as `onclick`. The whole element goes, not just the handler (Tested).
- `href` on links, unless `hyperlinks` is on (Tested).
- In CSS: `@import`, `@font-face`, `attr()`, and web addresses in `url()`. `@media`, `@supports` and `@keyframes` are fine.

**Pictures** must be inside the HTML:

| Kind | Write |
| --- | --- |
| PNG, JPEG, GIF, WebP, BMP | `data:image/png;base64,...` only |
| SVG in an `<img>` | `data:image/svg+xml;utf8,<svg ...>` (Tested) or base64 |
| SVG straight in the HTML | `<svg>...</svg>` (Tested) |

**Also kept** (Tested): `<details>`, `<progress>`, `<meter>`, and SVG `<animate>` on a width. `<details>` opens and closes, but shows no little arrow.

Normal text, list, table and SVG elements are kept. Full lists: [accepted tags](https://html-content.com/docs/accepted-tags), [all rules](https://html-content.com/docs/sanitization).

## Scripts (Regular edition only, not tested)

`<script>` and handlers such as `onclick` run. The author says this works but isn't officially supported.

- Put shared functions in one `<script>` in the body template. Rows should only call them.
- A row must have exactly one outer element, with its script and pop-ups inside it.
- With `rebuild`, every script runs again at each update. With `reconcile`, only those in changed rows do.
- Never show text typed by other people in this edition. It could contain a script.

## When it looks wrong

Turn on `enableDiagnostics`. While editing, an icon on the visual (or Ctrl+D) opens a window with the final HTML, what Secure removed and why, messages, and events. Readers never see it. (From the documentation.)

| You see | Likely cause |
| --- | --- |
| An element is missing | It isn't allowed, or has a handler such as `onclick` |
| All CSS is gone | A `//` comment. CSS only allows `/* */` |
| Text is invisible | No `color` set on a dark page |
| Cards smaller than planned, with scrollbars | The visual's own edge. Set `padding` to 0 ([how](../design-system/signature.md#how-the-effects-are-made-all-tested)) |
| Only one row | No column in `sampling` |
| The picture is missing | A web address, or a PNG without `;base64,` |
| A link is plain text | `hyperlinks` is off |
| Font settings do nothing | A stylesheet is used, so set the font there |
| Different from an old example | The example was for version 1, with other default styles and one more `<div>` per row |

**Can't be done in either edition:** scripts loaded from another site, pop-up windows, cookies and saved data, or reading data that isn't in the visual's fields. An `<iframe>` never shows in Desktop. With the Regular edition it may work after publishing, if the other site allows it.

## Sources (read 2026-12-13)

- HTML Content documentation, version 2.0: [worked example](https://html-content.com/docs/simple-example), [project file guide](https://html-content.com/docs/pbir-guide), [editions](https://html-content.com/docs/visual-editions), [fields](https://html-content.com/docs/data-roles), [templates](https://html-content.com/docs/properties-templates), [stylesheet](https://html-content.com/docs/properties-stylesheet), [content settings](https://html-content.com/docs/properties-content-formatting), [interactivity](https://html-content.com/docs/interactivity), [theme colours](https://html-content.com/docs/theme-colors), [what Secure removes](https://html-content.com/docs/sanitization), [scripts](https://html-content.com/docs/scripting), [diagnostics](https://html-content.com/docs/diagnostics), [limits](https://html-content.com/docs/limitations), [questions](https://html-content.com/docs/faq), [old rendering](https://html-content.com/docs/properties-compatibility), [changes](https://html-content.com/docs/change-log)
- [Example reports by others](https://html-content.com/docs/data-stories), for ideas
