# Designing a page

How to arrange a page so people find the answer quickly. For the design itself, see [design-your-own.md](../design-system/design-your-own.md). Where the two differ, such as the number of groups or a sidebar, that one wins. Based on Microsoft's report design guidance. The sizes are good defaults, not limits set by Power BI.

## Plan first

1. Who reads this page, and what will they decide from it?
2. What one question does the page answer? Make that answer visible without a click.
3. What do they need next? Put detail on a [drill-through page](page-features.md#drill-through-page) or a [tooltip page](page-features.md#tooltip-page).

## Where things go

People start at the top left, so the most important thing goes there. Don't use that spot for slicers.

| Page type | Layout |
| --- | --- |
| Summary for managers | Title, 3 to 4 cards, one large chart, one or two small charts. 4 to 6 groups in all |
| Analysis | Title and slicers, one main chart, supporting charts, a table at the bottom |
| Daily monitoring | Status cards first, exceptions next, and the time of the last refresh |
| Comparison | The same charts side by side with the same scale |

- **Slicers:** put 1 to 3 at the right end of the title row. With 4 or more, use a column down the left.
- **How many:** aim for 5 to 7 groups. More than 12 visuals is too many, and slow.
- **Cards:** 3 to 4, each with something to compare to, such as last year or a target.

## Sizes

Place everything on multiples of 8.

| | 1280 x 720 | 1920 x 1080 |
| --- | --- | --- |
| Edge margin | 24 | 32 |
| Gap between visuals in a group | 16 | 16 |
| Gap between groups | 24 | 24 |
| Title row height | about 56, or 80 with dropdown slicers | about 72 to 80 |

The gap between the cards and the charts is a gap between groups: 24, not 16. Use one gap size within a row. Don't let visuals overlap.

### Example for 1280 x 720

Four cards, a main chart, a side chart and a table. **Tested** in Desktop with the example data. The table shows 3 rows and then scrolls. If you change a number, check the sums again.

| Visual | x | y | width | height |
| --- | --- | --- | --- | --- |
| Title | 24 | 24 | 816 | 80 |
| Slicer 1 | 856 | 24 | 192 | 80 |
| Slicer 2 | 1064 | 24 | 192 | 80 |
| Cards (one card visual, four measures) | 24 | 120 | 1232 | 96 |
| Main chart | 24 | 240 | 808 | 232 |
| Side chart | 848 | 240 | 408 | 232 |
| Table | 24 | 488 | 1232 | 208 |

## Titles and numbers

- Say what the chart shows or means: "Food makes most of the revenue", not "Bar chart". If the finding can change with filters, use a neutral title or a measure.
- Use clear names. No `Sum of Amount` or `product_name`.
- Keep to 4 font sizes or fewer, and nothing under 9 pt.
- Show $1.2M on a card and full numbers in a table. Align numbers right.

## Choosing charts

Full table: [visuals/choosing.md](../visuals/choosing.md). Common mistakes:

| Avoid | Use |
| --- | --- |
| Bars that don't start at zero | Start at zero |
| Pie with more than 5 slices | Sorted bar chart |
| Two different scales on one chart | Two charts, one above the other |
| Bars in alphabetical order | Largest first, unless the order matters, like months |
| More than 4 lines crossing | Small multiples |
| A gauge for one number | Card with a comparison. A ring is fine for a real percentage |

## Colour

- In a plain report, use one main colour and add a second only when it means something. In a designed one, 2 or 3 bright colours may share the page.
- Use 8 colours at most for categories.
- Keep the same colour for the same thing on every page.
- Use one colour from light to dark for low to high.
- Keep red and green for bad and good, and always add a label or icon. Some people can't tell them apart.
- Set colours in the theme, not on each visual. The [design system](../design-system/design-system.md) has ready ones.

**Contrast:** normal text needs at least 4.5 to 1 against its background. Large text (18 pt, or 14 pt bold), bars, lines and icons need 3 to 1.

| Colour | Background | Contrast | Good for |
| --- | --- | --- | --- |
| `#333333` | White | 12.6 | Text |
| `#767676` | White | 4.5 | Text, but only just |
| `#AAAAAA` | White | 2.3 | Neither |
| `#0F6CBD` (blue) | White | 5.4 | Text and bars |
| `#C94F16` (orange) | White | 4.6 | Text, but only just, and bars |
| `#1A7F37` (green) | White | 5.1 | Text and bars |
| `#B42318` (red) | White | 6.6 | Text and bars |
| `#FFD166` (yellow) | White | 1.4 | Neither |
| `#F3F4F6` | `#1F2937` (dark) | 13.3 | Text |

## Make it work for everyone

### Alt text (Tested)

Screen readers read this aloud. Add it to every visual that shows data. Say the main point, not just the chart type. Put findings that can change with filters in a measure, not in fixed text.

In `visualContainerObjects`, fixed text:

```json
"general": [ { "properties": { "altText": { "expr": { "Literal": { "Value": "'Monthly revenue and profit, 2024 to 2025.'" } } } } } ]
```

Or a measure, so it follows the filters:

```json
"general": [ { "properties": { "altText": { "expr": { "Measure": { "Expression": { "SourceRef": { "Entity": "Sales" } }, "Property": "Alt Products" } } } } } ]
```

```dax
Alt Products =
"Revenue by product. Total " & FORMAT([Revenue], "$#,##0") & ". Best: "
    & CONCATENATEX(TOPN(1, VALUES('Product'[Product]), [Revenue]), 'Product'[Product], ", ") & "."
```

Desktop loaded both and showed the second as a formula in the Alt text box. It wasn't checked with a screen reader. Keep it under about 300 characters. The reader already says the title and chart type, so don't repeat them.

### Keyboard order

`position.tabOrder` sets the order the Tab key follows, lowest first. Number visuals in reading order: left to right, then down.

### Other checks

- Don't rely on colour alone.
- Leave the visual header on, so people can open the data as a table.
- Make buttons at least 24 px high; 44 px is easier to tap.

## If it will be a PDF or printed (Tested)

**File > Export > Export to PDF** in Desktop gives one page for each report page, sharp and in the right colours. But:

- Tables and long bar charts show only the rows you can see. Make them tall enough, or keep the top 10.
- Hidden pages, such as drill-through pages, are left out.
- The filters are the ones chosen at that moment. Put them in a [title](../data-and-model/common-measures.md#words-for-titles-and-notes).
- Page buttons and slicers are printed too.

## Check before finishing

- [ ] The page has a title and a subtitle with the period, not only a name in the menu
- [ ] The main answer is visible as soon as the page opens
- [ ] Nothing overlaps, gaps are even, and groups have more space between them than inside
- [ ] Titles make sense to someone new
- [ ] Bars start at zero and are sorted
- [ ] Every data visual has alt text
- [ ] Tab order follows reading order
- [ ] Extra pages have a button or page navigator
- [ ] Drill-through pages have a Back button
- [ ] It was opened in Desktop and no text is cut off

## Sources

Read 2026-12-13. Microsoft's `powerbi-authoring` guidance for report design (layout, accessibility, common mistakes), version 0.3.25, plus:

- [Accessible reports](https://learn.microsoft.com/en-us/power-bi/create-reports/desktop-accessibility-creating-reports)
- [Accessibility tools](https://learn.microsoft.com/en-us/power-bi/create-reports/desktop-accessibility-creating-tools)
- [Dashboard design tips](https://learn.microsoft.com/en-us/power-bi/create-reports/service-dashboards-design-tips)
