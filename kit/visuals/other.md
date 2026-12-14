# Text, images, buttons and embedded apps

## Text box

- Typed text, lists, and live measure values in the same box ("Total sales: $5.2M").

## Shapes

- Rectangles, lines, arrows and so on. They can act as page links.

## Image

- Sources: upload, URL, OneLake file, or a data field.
- Fit, Fill, Center or Stretch. Separate looks for default, hover and pressed.
- URLs must open without a sign-in, except OneLake links. Large images slow the report.

## Button

- **Actions:** Back, Bookmark, Drill through, Page navigation, Bookmark navigation, Q&A, Web URL, Apply all slicers, Clear all slicers, Data function.
- **States you can style:** default, hover, press, disabled, loading.
- An action's value can't be a numeric measure.
- A **data function** button sends slicer or field values to a Fabric function, for example to write data back. In Desktop it can't run until the report is published.

## Page navigator and bookmark navigator

- Rows of buttons that follow your pages or bookmarks automatically, including names and order.
- Bookmark navigators can show one bookmark group.
- Only one bookmark is active per report, so two navigators on a page can show the wrong selection.

## Paginated report visual

- Shows a paginated (print-style) report inside the page. Map fields to its parameters.
- **Watch out:**
  - Readers need access to the paginated report too. Keep both in one workspace.
  - Filters don't apply automatically unless you turn on **Auto-apply filters**.
  - 30,000 values at most per field. No report subscription or export.

## Power Apps visual

- Runs a Power App inside the report, sharing its data and filters. The default limit is 1,000 data points and the maximum is 30,000.
- Set it up in Desktop, because you choose or make the app there and need to sign in. The internal name and field key are in [visual-reference](../visual-reference/index.md#not-listed-by-the-tool). Running an app wasn't tested.

## Power Automate visual

- A button that runs a flow with the filtered data, up to 1,000 records.
- Create the flow from inside the report, and give readers permission to run it.
- Doesn't work in embedded analytics, publish to web, or export.
- It also needs a sign-in to set up. Its name and field key are in [visual-reference](../visual-reference/index.md#not-listed-by-the-tool). Running a flow wasn't tested.
- To try the button while editing, hold **Ctrl** and click.

## Sources (read 2026-12-13)

[Text boxes and shapes](https://learn.microsoft.com/en-us/power-bi/create-reports/power-bi-reports-add-text-and-shapes) ·
[Image](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-image-visual) ·
[Buttons](https://learn.microsoft.com/en-us/power-bi/create-reports/desktop-buttons) ·
[Data function buttons](https://learn.microsoft.com/en-us/power-bi/create-reports/translytical-task-flow-button) ·
[Navigators](https://learn.microsoft.com/en-us/power-bi/create-reports/button-navigators) ·
[Paginated report](https://learn.microsoft.com/en-us/power-bi/visuals/paginated-report-visual) ·
[Power Apps](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-visualization-powerapp) ·
[Power Automate](https://learn.microsoft.com/en-us/power-bi/create-reports/power-bi-automate-visual) ·
[Data limits](https://learn.microsoft.com/en-us/power-bi/visuals/power-bi-data-points)
