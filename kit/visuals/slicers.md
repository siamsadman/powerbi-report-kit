# Slicers

## Which one?

| Slicer | Use for |
| --- | --- |
| **Slicer** (`slicer`) | Lists, dropdowns, number ranges, dates |
| **Button slicer** | A few choices as buttons, with images |
| **List slicer** | Long or nested lists with images, labels and search |
| **Input slicer** (`textSlicer`) | Typing a value, such as "contains" or `>600` |

## Slicer

- **Styles:** Vertical list (default for text), Dropdown, Tile, Between (default for numbers), Before, After, Relative date, Relative time, Date picker (default for dates).
- **Hierarchies:** only Vertical list and Dropdown.
- **Watch out:**
  - Range slicers filter each row, not totals, and don't accept measures.
  - Relative dates need the date column itself, not its auto hierarchy. They use UTC when published, and weeks start on Sunday.
  - "Last 2 months" counts back from today. **Months (Calendar)** means full months.
  - Date pickers don't filter other date pickers.

## Button slicer

- **Fields:** the field to filter by, plus **Highlight label** (a measure that shows which options still apply).
- Layouts: horizontal, vertical or grid.

## List slicer

- **Fields:** Values; add several, highest level first, for a hierarchy.
- Dropdown mode shows selections as removable pills.
- **Restrict to leaf nodes** allows only the lowest level to be picked.

## Input slicer

- Text: contains all or any, starts with, is, and the "not" versions. Default: **Contains any**.
- Numbers: `1-2`, `>2`, `<2`, `1`.
- With no field, it only collects input for a data function button.

## All slicers

- **Select all** filters nothing. Clearing one item after it stores an "is not" filter, so new values are included automatically.
- For Button and List slicers, **Force selection** needs **Single select** on.
- You can sync slicers across pages. A hidden synced slicer still filters.
- You can paste up to 2,000 values (not into the Input slicer).
- With many slicers, add **Apply all slicers** and **Clear all slicers** buttons to cut queries. They act on every slicer on the page, but not the Filters pane.

## Sources (read 2026-12-13)

[Overview](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-slicers) ·
[Slicer](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-slicer-visual) ·
[Button](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-button-slicer) ·
[List](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-list-slicer) ·
[Input](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-input-slicer) ·
[Relative dates](https://learn.microsoft.com/en-us/power-bi/visuals/desktop-slicer-filter-date-range) ·
[Number and date ranges](https://learn.microsoft.com/en-us/power-bi/create-reports/desktop-slicer-numeric-range) ·
[Apply and clear buttons](https://learn.microsoft.com/en-us/power-bi/create-reports/buttons-apply-all-clear-all-slicers)
