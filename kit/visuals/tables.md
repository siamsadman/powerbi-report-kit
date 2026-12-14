# Table and matrix

## Table

- **Use for:** exact values, or many measures for one category.
- **Fields:** Columns.

## Matrix

- **Use for:** a pivot across rows and columns, with subtotals and drill-down.
- **Fields:** Rows, Columns, Values.
- **Layouts:** Compact (default, indented in one column), Outline (one column per level, totals on top), Tabular (one column per level, flat).
- **Watch out:**
  - Shows 100 columns at most, with no totals beyond that.
  - Header text can't be driven by a measure. Use field parameters to change which fields show.
  - You can't format each hierarchy level separately.
  - Set grand total colours yourself; Learn says the inherited ones may change.

## Both

- **Column width:** Fit to content, Grow to fit, or Fixed width. Auto-sizing only looks at the first 20 columns and 50 rows.
- In the mobile layout, a width of 0 hides a column.
- **Conditional formatting:** background, font colour, data bars, icons, web links.
- **Custom totals:** change a numeric column's total to sum, average, min, max, count, distinct count or none. Desktop does this with a visual calculation: it renames the original column to `<name>_Base`, hides it, and adds a new one under the old name. Expect that in `visual.json`.
- Line breaks in text are ignored unless **Text wrap** is on.

## Sources (read 2026-12-13)

[Tables](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-tables) ·
[Matrix](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-matrix-visual) ·
[Matrix format settings](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-matrix-visual-format-settings) ·
[Matrix limits](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-matrix-visual-considerations)
