# HTML and SVG in reports

Power BI has no built-in HTML visual, and text boxes don't accept HTML. There are two ways to show your own graphics:

| | SVG images from a measure | HTML Content visual |
| --- | --- | --- |
| What it is | A picture drawn by DAX, shown as an image | A custom visual from AppSource, made by Daniel Marsh-Patrick |
| Works in | Tables, matrices, new cards, image visuals | Its own visual only |
| Needs installing | No | Yes, Desktop downloads it |
| Can do | Bars, small line charts, rings, labels | Any layout, CSS, links, tooltips, clicking to filter |
| Can't do | Links or clicking inside the picture | Depends on the edition (see its guide) |
| Checked here | **Tested** in Desktop 2.160 | Secure edition **Tested** in Desktop 2.160. Regular edition not tested |
| Guide | This page | [html-content.md](../visuals/html-content.md) |

Use SVG first. Use HTML Content when you need layout or clicking. For a custom **chart** in a visual of its own, use [Deneb](../visuals/deneb.md).

## SVG images (Tested)

1. Write a measure that returns `data:image/svg+xml;utf8,` followed by the SVG.
2. Give the measure `dataCategory: ImageUrl`. Without it you see the text, not the picture.
3. Put it in a visual.

### Rules

- **Write colours as `rgb(15,108,189)`.** That worked in every place tested:

| Colour written as | Table, matrix | New card, image visual |
| --- | --- | --- |
| `rgb(15,108,189)` | Works | Works |
| `#0F6CBD` | Works in a table | Works |
| `%230F6CBD` | Works | **Shape disappears** |

- Use single quotes inside the SVG, so they don't clash with DAX's double quotes.
- Include `xmlns='http://www.w3.org/2000/svg'` and a `viewBox`.
- Turn numbers into text with `FORMAT(x, "0.0", "en-US")`. Otherwise some languages write a comma as the decimal point, which breaks the drawing.
- Gradients work in image visuals and tables: `<linearGradient id='g'>` and `fill='url(#g)'`. Write the `#` as it is.
- A whole KPI card can be one SVG in an image visual: [working page](../design-system/orchard.md).
- Return nothing for empty rows, or you get a picture for every item.
- Total rows show a picture too. Use `ISINSCOPE` if you don't want one.
- SVG doesn't follow the theme. Colours are whatever the measure says.
- Text loaded into a column is reported to be cut at about 32,766 characters. That comes from community posts, not Microsoft.

### Bar

````
measure 'SVG Bar' = ```
		VAR _max = MAXX(ALLSELECTED('Product'[Product]), [Revenue])
		VAR _w = FORMAT(DIVIDE([Revenue], _max) * 100, "0", "en-US")
		RETURN
			IF(
				NOT ISBLANK([Revenue]),
				"data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 20'>"
					& "<rect width='100' height='20' rx='4' fill='rgb(229,231,235)'/>"
					& "<rect width='" & _w & "' height='20' rx='4' fill='rgb(15,108,189)'/></svg>"
			)
		```
	dataCategory: ImageUrl
````

`ALLSELECTED` must name the column used for the rows. With `Product[Product]` in a matrix of categories, every bar was full.

### Small line chart

````
measure 'SVG Line' = ```
		VAR _t = ADDCOLUMNS(SUMMARIZE('Calendar', 'Calendar'[Month Start]), "@v", [Revenue])
		VAR _d = FILTER(_t, NOT ISBLANK([@v]))
		VAR _minX = MINX(_d, 'Calendar'[Month Start])
		VAR _maxX = MAXX(_d, 'Calendar'[Month Start])
		VAR _minY = MINX(_d, [@v])
		VAR _maxY = MAXX(_d, [@v])
		VAR _points =
			CONCATENATEX(
				_d,
				VAR _x = 2 + 96 * DIVIDE(INT('Calendar'[Month Start] - _minX), INT(_maxX - _minX), 0)
				VAR _y = 28 - 26 * DIVIDE([@v] - _minY, _maxY - _minY, 0.5)
				RETURN FORMAT(_x, "0.0", "en-US") & "," & FORMAT(_y, "0.0", "en-US"),
				" ",
				'Calendar'[Month Start], ASC
			)
		RETURN
			IF(
				NOT ISEMPTY(_d),
				"data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 30'>"
					& "<polyline points='" & _points & "' fill='none' stroke='rgb(76,194,255)' stroke-width='1.5'/></svg>"
			)
		```
	dataCategory: ImageUrl
````

### Label

````
measure 'SVG Label' = ```
		VAR _good = [Profit Margin] >= 0.45
		VAR _text = IF(_good, "On target", "Below")
		VAR _fill = IF(_good, "rgb(26,127,55)", "rgb(180,35,24)")
		RETURN
			"data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 24'>"
				& "<rect width='100' height='24' rx='12' fill='" & _fill & "'/>"
				& "<text x='50' y='16' font-family='Segoe UI' font-size='12' fill='white' text-anchor='middle'>" & _text & "</text></svg>"
		```
	dataCategory: ImageUrl
````

### Ring

````
measure 'SVG Ring' = ```
		VAR _pct = MIN(MAX([Profit Margin], 0), 1)
		VAR _len = 2 * PI() * 40
		VAR _on = FORMAT(_pct * _len, "0.0", "en-US")
		VAR _all = FORMAT(_len, "0.0", "en-US")
		RETURN
			"data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'>"
				& "<circle cx='50' cy='50' r='40' fill='none' stroke='rgb(229,231,235)' stroke-width='12'/>"
				& "<circle cx='50' cy='50' r='40' fill='none' stroke='rgb(15,108,189)' stroke-width='12' stroke-dasharray='" & _on & " " & _all & "' transform='rotate(-90 50 50)'/>"
				& "<text x='50' y='56' font-family='Segoe UI' font-size='18' text-anchor='middle' fill='rgb(255,255,255)'>" & FORMAT(_pct, "0%") & "</text></svg>"
		```
	dataCategory: ImageUrl
````

The text is white, for a dark background. Change its `fill` on a light one.

### In a table or matrix

Add the measure to `Values` like any other. Set the picture size for the whole visual:

```json
"objects": { "grid": [ { "properties": {
  "imageHeight": { "expr": { "Literal": { "Value": "24D" } } },
  "imageWidth": { "expr": { "Literal": { "Value": "100D" } } }
} } ] }
```

### In an image visual

```json
"visualType": "image",
"objects": { "image": [ { "properties": {
  "sourceType": { "expr": { "Literal": { "Value": "'imageData'" } } },
  "sourceField": { "expr": { "Measure": { "Expression": { "SourceRef": { "Entity": "Sales" } }, "Property": "SVG Ring" } } }
} } ] }
```

### In a new card

`show` must be in the same entry as the picture, with the `default` selector. In an entry of its own, with no selector, nothing appeared.

```json
"objects": { "image": [ {
  "properties": {
    "show": { "expr": { "Literal": { "Value": "true" } } },
    "imageType": { "expr": { "Literal": { "Value": "'imageData'" } } },
    "imageData": { "expr": { "Measure": { "Expression": { "SourceRef": { "Entity": "Sales" } }, "Property": "SVG Ring" } } }
  },
  "selector": { "id": "default" }
} ] }
```

A square picture in the default position (left) worked. A wide line chart with `position` set to `'Bottom'` didn't appear; I didn't find out why.

## HTML Content visual

For cards, lists and layouts with your own HTML and CSS, tooltips and clicking to filter. It has its own guide: [html-content.md](../visuals/html-content.md).

## Sources (read 2026-12-13)

- [Images in tables](https://learn.microsoft.com/en-us/power-bi/create-reports/power-bi-images-tables)
- [Community post on the text limit](https://community.fabric.microsoft.com/t5/Desktop/SVG-text-being-cut-when-imported/td-p/4103871)
