# Deneb charts to copy

Thirteen charts, all **Tested** in Power BI Desktop 2.160 on 2026-12-13 with the fields of the [example project](../example/Example.pbip), filtered to 2025. Read [deneb.md](deneb.md) first: it shows how to put a spec into a visual.

| Chart | Good for |
| --- | --- |
| [Bar with labels](#bar-with-labels) | Ranking, with exact values |
| [Area with the last value](#area-with-the-last-value) | A trend and where it stands now |
| [Bullet: value and target](#bullet-value-and-target) | Did each one reach its target? |
| [Dumbbell: before and after](#dumbbell-before-and-after) | Change between two points in time |
| [Above or below a target](#above-or-below-a-target) | Who is over or under a target |
| [Bars against the average](#bars-against-the-average) | Who is above or below the average of all |
| [Heat map](#heat-map) | Patterns across two groups |
| [Scatter with average lines](#scatter-with-average-lines) | How two measures relate |
| [Small multiples](#small-multiples) | The same trend for many groups |
| [Big number with a trend](#big-number-with-a-trend) | A headline number with context |
| [Donut with the total](#donut-with-the-total) | A few parts of a whole |
| [Striped bars](#striped-bars) | Forecasts, or readers who can't tell colours apart |
| [Field parameter](#field-parameter) | Letting readers pick the field |
| [The same bars in Vega](#the-same-bars-in-vega) | Full control |

## To use one

1. Copy the spec and change the field names to the names in your visual.
2. Use one config for all charts: the one for your style in the [design system](../design-system/design-system.md#deneb-and-html-content), or the plain one [below](#config-for-all-of-them).
3. Put both in `visual.json` with [the script](deneb.md#put-a-spec-in-a-visual).
4. Give the visual a title in Power BI, not in the spec, so it matches the other visuals.

## Config for all of them

With a [design system](../design-system/design-system.md#deneb-and-html-content) theme, use that theme's `.deneb.json` file instead. The one below is for light reports without it.

```json
{
  "view": {"stroke": "transparent"},
  "font": "Segoe UI",
  "axis": {
    "domain": false,
    "ticks": false,
    "labelFontSize": 11,
    "labelPadding": 6,
    "title": null,
    "gridOpacity": 0.25
  },
  "tick": {"color": "#374151"}
}
```

It removes the frame, axis lines, ticks and axis titles. `tick` colours the target marks in the bullet chart. The Vega example used an empty config.

Text is **black** unless you set it. For a dark page, use `Carbon-Dark.deneb.json` or `Soft-Dark.deneb.json` from the [design system](../design-system/design-system.md#deneb-and-html-content) (Tested with the bar and bullet charts).

## Bar with labels

**Fields:** `Product[Product]`, `[Revenue]`

Click to filter, and shows highlights from other visuals. Needs `enableSelection` and `enableHighlight` set to `true`.

```json
{
  "data": {"name": "dataset"},
  "transform": [{"calculate": "pbiFormat(datum['Revenue'], '$#,0,.0K')", "as": "label"}],
  "encoding": {
    "y": {"field": "Product", "type": "nominal", "sort": {"field": "Revenue", "order": "descending"}},
    "x": {"type": "quantitative", "axis": null}
  },
  "layer": [
    {
      "mark": {"type": "bar", "opacity": 0.3, "cornerRadiusEnd": 4, "color": {"expr": "pbiColor(0)"}, "tooltip": true},
      "encoding": {"x": {"field": "Revenue"}}
    },
    {
      "mark": {"type": "bar", "cornerRadiusEnd": 4, "color": {"expr": "pbiColor(0)"}, "tooltip": true},
      "encoding": {
        "x": {"field": "Revenue__highlight"},
        "opacity": {"condition": {"test": {"field": "__selected__", "equal": "off"}, "value": 0}, "value": 1}
      }
    },
    {
      "mark": {"type": "text", "align": "left", "dx": 6},
      "encoding": {"x": {"field": "Revenue"}, "text": {"field": "label"}}
    }
  ]
}
```

## Area with the last value

**Fields:** `Calendar[Month Start]`, `[Revenue]`

The shading is the theme's first colour. `fillOpacity` sets how see-through it is.

```json
{
  "data": {"name": "dataset"},
  "encoding": {
    "x": {
      "field": "Month Start",
      "type": "temporal",
      "axis": {"format": "MMM", "formatType": "pbiFormat", "grid": false}
    },
    "y": {
      "field": "Revenue",
      "type": "quantitative",
      "axis": {"format": "$#0,.K", "formatType": "pbiFormat", "tickCount": 4}
    }
  },
  "layer": [
    {
      "mark": {
        "type": "area",
        "interpolate": "monotone",
        "line": {"color": {"expr": "pbiColor(0)"}},
        "color": {"expr": "pbiColor(0)"},
        "fillOpacity": 0.15
      }
    },
    {
      "transform": [
        {"window": [{"op": "rank", "as": "r"}], "sort": [{"field": "Month Start", "order": "descending"}]},
        {"filter": "datum.r == 1"}
      ],
      "layer": [
        {"mark": {"type": "point", "filled": true, "size": 70, "color": {"expr": "pbiColor(0)"}}},
        {
          "mark": {"type": "text", "dy": -12, "align": "right", "fontWeight": "bold"},
          "encoding": {"text": {"field": "Revenue", "format": "$#,0,.0K", "formatType": "pbiFormat"}}
        }
      ]
    }
  ]
}
```

## Bullet: value and target

**Fields:** `Product[Product]`, `[Revenue]`, `[Revenue Target]`

Green when the target is reached, red when not, from the theme.

```json
{
  "data": {"name": "dataset"},
  "encoding": {
    "y": {"field": "Product", "type": "nominal"},
    "x": {"type": "quantitative", "axis": {"format": "$#0,.K", "formatType": "pbiFormat", "tickCount": 4}}
  },
  "layer": [
    {
      "mark": {"type": "bar", "height": {"band": 0.4}, "tooltip": true},
      "encoding": {
        "x": {"field": "Revenue"},
        "color": {
          "condition": {"test": "datum['Revenue'] >= datum['Revenue Target']", "value": {"expr": "pbiColor('good')"}},
          "value": {"expr": "pbiColor('bad')"}
        }
      }
    },
    {
      "mark": {"type": "tick", "thickness": 3, "height": {"band": 0.75}, "tooltip": true},
      "encoding": {"x": {"field": "Revenue Target"}}
    }
  ]
}
```

## Dumbbell: before and after

**Fields:** `Product[Product]`, `[Revenue LY]`, `[Revenue]`

Grey is last year, colour is this year. Say so in the title, since there is no legend.

```json
{
  "data": {"name": "dataset"},
  "encoding": {
    "y": {"field": "Product", "type": "nominal", "sort": {"field": "Revenue", "order": "descending"}},
    "x": {
      "type": "quantitative",
      "scale": {"zero": false},
      "axis": {"format": "$#0,.K", "formatType": "pbiFormat", "tickCount": 4}
    }
  },
  "layer": [
    {
      "mark": {"type": "rule", "strokeWidth": 3},
      "encoding": {"x": {"field": "Revenue LY"}, "x2": {"field": "Revenue"}}
    },
    {
      "mark": {"type": "point", "filled": true, "size": 110, "opacity": 1, "color": "#8d8d8d", "tooltip": true},
      "encoding": {"x": {"field": "Revenue LY"}}
    },
    {
      "mark": {
        "type": "point",
        "filled": true,
        "size": 110,
        "opacity": 1,
        "color": {"expr": "pbiColor(0)"},
        "tooltip": true
      },
      "encoding": {"x": {"field": "Revenue"}}
    }
  ]
}
```

## Above or below a target

**Fields:** `Product[Product]`, `[Profit Margin]`, `[Margin Target]`

The target is a measure, such as `Margin Target = 0.35`, not a number in the chart. Then cards and charts always show the same one. (Tested again like this on 2026-12-14, with other fields.) `padding` on the scale leaves room for the labels.

```json
{
  "data": {"name": "dataset"},
  "transform": [{"calculate": "datum['Profit Margin'] - datum['Margin Target']", "as": "gap"}],
  "encoding": {
    "y": {"field": "Product", "type": "nominal", "sort": {"field": "gap", "order": "descending"}},
    "x": {"field": "gap", "type": "quantitative", "axis": null, "scale": {"padding": 35}}
  },
  "layer": [
    {
      "mark": {"type": "bar", "cornerRadiusEnd": 3, "tooltip": true},
      "encoding": {
        "color": {
          "condition": {"test": "datum.gap >= 0", "value": {"expr": "pbiColor('good')"}},
          "value": {"expr": "pbiColor('bad')"}
        }
      }
    },
    {
      "mark": {
        "type": "text",
        "align": {"expr": "datum.gap >= 0 ? 'left' : 'right'"},
        "dx": {"expr": "datum.gap >= 0 ? 5 : -5"}
      },
      "encoding": {"text": {"field": "gap", "format": "+0.0%;-0.0%", "formatType": "pbiFormat"}}
    }
  ]
}
```

## Bars against the average

**Tested** on 2026-12-14, dark page, with all products and with one category chosen.

**Fields:** `Product[Product]`, `[Revenue Growth]`, [`[Growth All Products]`](../data-and-model/common-measures.md#share-and-rank)

A dashed line for all products. The numbers stand in their own column at the right, 64 px wide, so the line never runs through them. With numbers at the ends of the bars it does, as soon as one value is near the average.

```json
{
  "data": {"name": "dataset"},
  "transform": [{"filter": "isValid(datum['Revenue Growth'])"}],
  "encoding": {"y": {"field": "Product", "type": "nominal", "sort": {"field": "Revenue Growth", "op": "max", "order": "descending"}}},
  "layer": [
    {
      "mark": {"type": "bar", "cornerRadiusEnd": 4, "height": {"band": 0.6}, "color": {"expr": "pbiColor(0)"}, "tooltip": true},
      "encoding": {"x": {"field": "Revenue Growth", "type": "quantitative", "axis": null, "scale": {"zero": true, "range": [0, {"expr": "width - 64"}]}}}
    },
    {
      "mark": {"type": "rule", "strokeDash": [4, 4], "strokeWidth": 1.5},
      "encoding": {"x": {"field": "Growth All Products", "type": "quantitative", "aggregate": "max"}, "y": null}
    },
    {
      "mark": {"type": "text", "align": "right", "fontWeight": "bold"},
      "encoding": {"x": {"value": {"expr": "width"}}, "text": {"field": "Revenue Growth", "format": "+0%;-0%;0%", "formatType": "pbiFormat"}}
    },
    {
      "transform": [{"aggregate": [{"op": "max", "field": "Growth All Products", "as": "all"}]}, {"calculate": "'All products ' + pbiFormat(datum.all, '+0%;-0%;0%')", "as": "name"}],
      "mark": {"type": "text", "align": {"expr": "scale('x', datum.all) > width / 2 ? 'right' : 'left'"}, "baseline": "bottom"},
      "encoding": {"x": {"field": "all", "type": "quantitative"}, "y": {"value": -4}, "text": {"field": "name"}}
    }
  ]
}
```

- `"y": null` on the line draws it once, from top to bottom. Without it, every row gets its own flat line.
- The line says "all", so its measure must use `REMOVEFILTERS`, not `ALLSELECTED`.

## Heat map

**Fields:** `Calendar[Month]`, `Calendar[Month Number]`, `Product[Product]`, `[Revenue]`

`Month Number` is only there to sort the months. The colours are the theme's lowest and highest, so use a theme from the [design system](../design-system/design-system.md). In a dark theme the highest value is the lightest.

```json
{
  "data": {"name": "dataset"},
  "mark": {"type": "rect", "cornerRadius": 3, "tooltip": true},
  "encoding": {
    "x": {"field": "Month", "type": "ordinal", "sort": {"field": "Month Number"}, "scale": {"paddingInner": 0.06}, "axis": {"labelAngle": 0}},
    "y": {"field": "Product", "type": "nominal", "scale": {"paddingInner": 0.06}},
    "color": {"field": "Revenue", "type": "quantitative", "scale": {"scheme": "pbiColorLinear"}, "legend": null}
  }
}
```

## Scatter with average lines

**Fields:** `Product[Product]`, `Product[Category]`, `[Revenue]`, `[Profit Margin]`, `[Units Sold]`

The dashed lines split the chart into four groups.

```json
{
  "data": {"name": "dataset"},
  "encoding": {
    "x": {
      "field": "Revenue",
      "type": "quantitative",
      "scale": {"zero": false, "padding": 30},
      "axis": {"format": "$#0,.K", "formatType": "pbiFormat", "tickCount": 4, "title": "Revenue"}
    },
    "y": {
      "field": "Profit Margin",
      "type": "quantitative",
      "scale": {"zero": false, "padding": 20},
      "axis": {"format": "0%", "formatType": "pbiFormat", "tickCount": 4, "title": "Margin"}
    }
  },
  "layer": [
    {
      "mark": {"type": "circle", "opacity": 0.85, "tooltip": true},
      "encoding": {
        "size": {"field": "Units Sold", "type": "quantitative", "legend": null, "scale": {"range": [100, 700]}},
        "color": {
          "field": "Category",
          "type": "nominal",
          "scale": {"scheme": "pbiColorNominal"},
          "legend": {"orient": "top", "title": null}
        }
      }
    },
    {"mark": {"type": "text", "dy": -16}, "encoding": {"text": {"field": "Product"}}},
    {
      "mark": {"type": "rule", "strokeDash": [4, 4], "opacity": 0.5},
      "encoding": {"x": {"aggregate": "mean", "field": "Revenue"}, "y": null}
    },
    {
      "mark": {"type": "rule", "strokeDash": [4, 4], "opacity": 0.5},
      "encoding": {"y": {"aggregate": "mean", "field": "Profit Margin"}, "x": null}
    }
  ]
}
```

## Small multiples

**Fields:** `Calendar[Month Start]`, `Product[Product]`, `[Revenue]`

Small multiples don't resize by themselves. Set `width` and `height` for **one** panel; these fit a visual 405 wide and 330 high. Each panel has its own scale, so compare shapes, not heights.

```json
{
  "data": {"name": "dataset"},
  "facet": {"field": "Product", "type": "nominal", "title": null, "header": {"labelFontWeight": "bold"}},
  "columns": 3,
  "spacing": 14,
  "spec": {
    "width": 95,
    "height": 75,
    "mark": {"type": "line", "interpolate": "monotone", "color": {"expr": "pbiColor(0)"}},
    "encoding": {
      "x": {"field": "Month Start", "type": "temporal", "axis": null},
      "y": {"field": "Revenue", "type": "quantitative", "scale": {"zero": false}, "axis": null}
    }
  },
  "resolve": {"scale": {"y": "independent"}}
}
```

## Big number with a trend

**Fields:** `Calendar[Month Start]`, `[Revenue]`

The number is the sum of the rows. That's wrong for averages and percentages: use a separate card for those.

```json
{
  "data": {"name": "dataset"},
  "layer": [
    {
      "mark": {"type": "area", "interpolate": "monotone", "opacity": 0.25, "color": {"expr": "pbiColor(0)"}},
      "encoding": {
        "x": {"field": "Month Start", "type": "temporal", "axis": null},
        "y": {
          "field": "Revenue",
          "type": "quantitative",
          "axis": null,
          "scale": {"domainMin": 0, "range": [{"expr": "height"}, {"expr": "height*0.5"}]}
        }
      }
    },
    {
      "transform": [{"aggregate": [{"op": "sum", "field": "Revenue", "as": "total"}]}],
      "mark": {
        "type": "text",
        "align": "left",
        "baseline": "top",
        "fontSize": 40,
        "fontWeight": "bold",
        "x": 8,
        "y": 8
      },
      "encoding": {"text": {"field": "total", "format": "$#,0,.0K", "formatType": "pbiFormat"}}
    }
  ]
}
```

## Donut with the total

**Fields:** `Product[Category]`, `[Revenue]`

The radius is in pixels, so change it when the visual's size changes.

```json
{
  "data": {"name": "dataset"},
  "layer": [
    {
      "mark": {
        "type": "arc",
        "innerRadius": 75,
        "outerRadius": 110,
        "cornerRadius": 4,
        "padAngle": 0.02,
        "tooltip": true
      },
      "encoding": {
        "theta": {"field": "Revenue", "type": "quantitative", "stack": true},
        "color": {
          "field": "Category",
          "type": "nominal",
          "scale": {"scheme": "pbiColorNominal"},
          "legend": {"orient": "bottom", "title": null}
        }
      }
    },
    {
      "transform": [{"aggregate": [{"op": "sum", "field": "Revenue", "as": "total"}]}],
      "mark": {"type": "text", "fontSize": 24, "fontWeight": "bold"},
      "encoding": {"text": {"field": "total", "format": "$#0,.K", "formatType": "pbiFormat"}}
    }
  ]
}
```

## Striped bars

**Fields:** `Product[Product]`, `[Revenue]` renamed to `Revenue.$`

Shows a pattern fill, and how a full stop in a name turns into `_`.

```json
{
  "data": {"name": "dataset"},
  "mark": {
    "type": "bar",
    "fill": {"expr": "pbiPatternSVG('diagonal-stripe-3', pbiColor(0), 'transparent')"},
    "stroke": {"expr": "pbiColor(0)"}
  },
  "encoding": {
    "y": {"field": "Product", "type": "nominal"},
    "x": {
      "field": "Revenue_$",
      "type": "quantitative",
      "axis": {"formatType": "pbiFormatAutoUnit", "tickCount": 4}
    }
  }
}
```

## Day curve with a limit

**Tested.** One step for each day, a dashed line for the limit, and everything above it dark. The highest day gets a label. [Picture](../design-system/previews/Rooms.jpg), first page.

Fields: `Date`, `In Shelter` (how many are [present on that day](../data-and-model/common-measures.md#present-on-a-day)) and `Places Available`.

```json
{
  "data": {"name": "dataset"},
  "encoding": {
    "x": {
      "field": "Date",
      "type": "temporal",
      "axis": {
        "format": "MMM",
        "formatType": "pbiFormat",
        "grid": false,
        "tickCount": "month",
        "labelAlign": "left",
        "labelOffset": 6,
        "domain": false,
        "ticks": false,
        "labelColor": "#231a2b",
        "labelFontSize": 13,
        "labelFlush": false,
        "labelExpr": "datum.index>0&&month(datum.value)==0?'':datum.label",
        "title": null
      }
    }
  },
  "layer": [
    {
      "mark": {"type": "area", "interpolate": "step", "color": "#fff7ec", "opacity": 0.62},
      "encoding": {"y": {"field": "In Shelter", "type": "quantitative", "stack": null, "axis": null, "scale": {"nice": false, "zero": true}}}
    },
    {
      "transform": [{"calculate": "max(datum['In Shelter'],datum['Places Available'])", "as": "t"}],
      "mark": {"type": "area", "interpolate": "step", "color": "#231a2b", "opacity": 1},
      "encoding": {
        "y": {"field": "t", "type": "quantitative", "stack": null, "axis": null, "scale": {"nice": false, "zero": true}},
        "y2": {"field": "Places Available"}
      }
    },
    {
      "mark": {"type": "line", "color": "#231a2b", "strokeWidth": 1.5, "strokeDash": [6, 5]},
      "encoding": {"y": {"field": "Places Available", "type": "quantitative", "stack": null, "axis": null, "scale": {"nice": false, "zero": true}}}
    },
    {
      "transform": [{"calculate": "datum['Places Available']*1.9", "as": "t"}],
      "mark": {"type": "point", "opacity": 0, "tooltip": null},
      "encoding": {"y": {"field": "t", "type": "quantitative", "stack": null, "axis": null, "scale": {"nice": false, "zero": true}}}
    },
    {
      "mark": {"type": "bar", "opacity": 0, "tooltip": true},
      "encoding": {"y": {"field": "In Shelter", "type": "quantitative", "stack": null, "axis": null, "scale": {"nice": false, "zero": true}}}
    },
    {
      "transform": [
        {
          "window": [{"op": "row_number", "as": "r"}],
          "sort": [{"field": "In Shelter", "order": "descending"}, {"field": "Date", "order": "ascending"}]
        },
        {"filter": "datum.r==1"},
        {"calculate": "time(datetime(year(datum['Date']),clamp(month(datum['Date']),1,10),date(datum['Date'])))", "as": "px"},
        {"calculate": "datum['In Shelter']+' on '+pbiFormat(datum['Date'],'d MMMM')", "as": "t"}
      ],
      "mark": {"type": "text", "dy": -12, "fontSize": 17, "fontWeight": "bold", "color": "#231a2b"},
      "encoding": {
        "x": {"field": "px", "type": "temporal"},
        "y": {"field": "In Shelter", "type": "quantitative", "stack": null, "axis": null, "scale": {"nice": false, "zero": true}},
        "text": {"field": "t"}
      }
    }
  ],
  "config": {"view": {"stroke": null}},
  "padding": 0
}
```

- The colours are for a coloured band. Change `#231a2b` (text and above the limit) and `#fff7ec` (the area).
- Use `step`, not `step-after`. With `step-after`, the last day has no width, so a last day over the limit isn't drawn.
- The layer with `*1.9` draws nothing. It only keeps room above the limit. For several charts under each other, use one number for all of them, or heights can't be compared.
- `labelExpr` hides a second "Jan" at the right edge.
- Every day must be in the data. A line chart also draws days without a row, and then the shape is wrong. The measure returns 0 for empty days.

## Dots from young to old

**Tested.** Three values in order for each row, such as young, adult and senior. The size of the dot shows the order, so colour is free for the row. [Picture](../design-system/previews/Rooms.jpg), second page.

Fields: `Species`, `Age`, `Age Order` (1, 2, 3) and `Days to Adoption`.

```json
{
  "data": {"name": "dataset"},
  "transform": [
    {"filter": "isValid(datum['Days to Adoption'])"},
    {"calculate": "datum['Species']+'s'", "as": "k"},
    {"calculate": "pbiFormat(datum['Days to Adoption'],datum['Days to Adoption']==floor(datum['Days to Adoption'])?'0':'0.0')", "as": "l"},
    {"calculate": "datum['Age Order']==3", "as": "old"},
    {"calculate": "lower(datum['Age'])", "as": "a"}
  ],
  "encoding": {
    "y": {
      "field": "k",
      "type": "nominal",
      "sort": ["Dogs", "Cats", "Rabbits", "Birds"],
      "title": null,
      "scale": {"paddingOuter": 0.35},
      "axis": {
        "labelFontSize": 20,
        "labelFontWeight": "bold",
        "labelColor": "#fff7ec",
        "domain": false,
        "ticks": false,
        "labelPadding": 110,
        "labelAlign": "left",
        "minExtent": 110,
        "labelLimit": 200
      }
    }
  },
  "layer": [
    {
      "mark": {"type": "line", "strokeWidth": 4, "opacity": 0.5},
      "encoding": {
        "x": {"field": "Days to Adoption", "type": "quantitative", "axis": null, "scale": {"zero": true, "nice": false}},
        "detail": {"field": "k"},
        "color": {
          "condition": [
            {"test": "datum['Species']=='Cat'", "value": {"expr": "pbiColor(0)"}},
            {"test": "datum['Species']=='Dog'", "value": {"expr": "pbiColor(1)"}},
            {"test": "datum['Species']=='Rabbit'", "value": {"expr": "pbiColor(2)"}}
          ],
          "value": {"expr": "pbiColor(3)"}
        }
      }
    },
    {
      "mark": {"type": "circle", "opacity": 1, "tooltip": true},
      "encoding": {
        "x": {"field": "Days to Adoption", "type": "quantitative", "axis": null, "scale": {"zero": true, "nice": false}},
        "color": {
          "condition": [
            {"test": "datum['Species']=='Cat'", "value": {"expr": "pbiColor(0)"}},
            {"test": "datum['Species']=='Dog'", "value": {"expr": "pbiColor(1)"}},
            {"test": "datum['Species']=='Rabbit'", "value": {"expr": "pbiColor(2)"}}
          ],
          "value": {"expr": "pbiColor(3)"}
        },
        "size": {"field": "Age Order", "type": "ordinal", "scale": {"domain": [1, 2, 3], "range": [200, 530, 1020]}, "legend": null}
      }
    },
    {
      "transform": [{"filter": "datum.old"}],
      "mark": {"type": "text", "align": "left", "dx": 26, "fontSize": 20, "fontWeight": "bold", "color": "#fff7ec"},
      "encoding": {"x": {"field": "Days to Adoption", "type": "quantitative", "axis": null, "scale": {"zero": true, "nice": false}}, "text": {"field": "l"}}
    },
    {
      "transform": [{"filter": "!datum.old"}],
      "mark": {"type": "text", "dy": 24, "fontSize": 14, "color": "#fff7ec"},
      "encoding": {"x": {"field": "Days to Adoption", "type": "quantitative", "axis": null, "scale": {"zero": true, "nice": false}}, "text": {"field": "l"}}
    },
    {
      "transform": [{"filter": "datum['Species']=='Dog'"}],
      "mark": {"type": "text", "dy": -26, "fontSize": 14, "color": "#fff7ec"},
      "encoding": {"x": {"field": "Days to Adoption", "type": "quantitative", "axis": null, "scale": {"zero": true, "nice": false}}, "text": {"field": "a"}}
    }
  ],
  "config": {"view": {"stroke": null}},
  "padding": {"left": 0, "right": 60, "top": 6, "bottom": 4}
}
```

- Colours are given by name, so they stay the same when something is filtered.
- The words above the dots belong to one row (`Dog`). Choose a row that always has data.
- Two values that are nearly the same put their labels on top of each other. Then label only the last dot.

## Field parameter

**Fields:** The fields of the parameter `Show by`, `[Revenue]`

Needs `fieldParameters` in the query and two settings. See [the guide](deneb.md#field-parameters).

```json
{
  "data": {"name": "dataset"},
  "transform": [{"flatten": ["Show by", "Show by__names"]}],
  "mark": {"type": "bar", "tooltip": true},
  "encoding": {
    "y": {"field": "Show by", "type": "nominal", "title": null},
    "x": {"field": "Revenue", "type": "quantitative", "axis": {"formatType": "pbiFormatAutoUnit", "tickCount": 4}}
  }
}
```

## The same bars in Vega

**Fields:** `Product[Product]`, `[Revenue]`

Needs `provider` set to `'vega'` and `enableSelection` set to `true`. Vega needs the size, scales and axes written out.

```json
{
  "padding": 5,
  "autosize": {"type": "fit", "contains": "padding"},
  "signals": [{"name": "width", "update": "denebContainer.width"}, {"name": "height", "update": "denebContainer.height"}],
  "data": [{"name": "dataset"}],
  "scales": [
    {
      "name": "x",
      "type": "linear",
      "domain": {"data": "dataset", "field": "Revenue"},
      "range": "width",
      "nice": true
    },
    {
      "name": "y",
      "type": "band",
      "domain": {"data": "dataset", "field": "Product"},
      "range": "height",
      "padding": 0.25
    }
  ],
  "axes": [
    {"orient": "left", "scale": "y"},
    {
      "orient": "bottom",
      "scale": "x",
      "tickCount": 4,
      "encode": {"labels": {"update": {"text": {"signal": "pbiFormat(datum.value, '$#0,.K')"}}}}
    }
  ],
  "marks": [
    {
      "type": "rect",
      "from": {"data": "dataset"},
      "encode": {
        "enter": {"tooltip": {"signal": "datum"}},
        "update": {
          "y": {"scale": "y", "field": "Product"},
          "height": {"scale": "y", "band": 1},
          "x": {"scale": "x", "value": 0},
          "x2": {"scale": "x", "field": "Revenue"},
          "fill": {"signal": "pbiColor(0)"},
          "opacity": {"signal": "datum.__selected__ == 'off' ? 0.3 : 1"}
        }
      }
    }
  ]
}
```
