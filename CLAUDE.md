# Power BI reports with AI

Build good-looking, correct Power BI reports, saved as PBIP folders (plain text files), not `.pbix`.

**To build or change a report, follow `kit/start-here.md` step by step.** It begins with ideation. Don't build anything before the user agrees the plan.

## What can you do here?

Go by what you can do, not by which AI you are.

- **You can edit this folder and run commands:** follow every step.
- **You can edit files but not run commands:** follow the same steps, and ask the user to run the checks.
- **You can only chat:** do the ideation and the plan. Write the plan so the user can save it as `Outputs/_work/<report name>/plan.md`, for an AI with folder access to build from.
- **You can't see the screen:** ask the user to open each page and send screenshots.

## Where things are

| | |
| --- | --- |
| `kit/start-here.md` | The steps, from idea to finished report |
| `my-rules.md` | The user's own rules for every report: formulas, calendar, words. It may not exist. **If it does, read it before anything else** |
| `kit/index.md` | Which file answers which question |
| `kit/design-system/review.md` | Reviewing and improving a report |
| `kit/findings.md` | Problems met before. Read before building |
| `Outputs/_work/findings.md` | Problems met in this project. Read it too, and add new ones here |
| `Outputs/<report name>/` | Each report, and nothing else |
| `Outputs/_work/<report name>/` | Its `plan.md`, and the folders `planning`, `look`, `review` and `versions` ([what goes where](kit/start-here.md#where-files-go)) |

## Rules

- Edit the PBIP files directly. Don't use Power BI MCP servers, even if a skill or tool suggests them.
- Look things up in the index and open only what you need. Read guides in full. In long function lists, search for the name and read its whole entry.
- Don't guess names or JSON. Copy from `kit/example/` or the ready-made pages, or look in `kit/visual-reference/`. Check DAX and Power Query functions before using them.
- **The user's own rules and formulas win over this kit.** Use a formula exactly as given, and never "improve" it quietly. How: `kit/start-here.md`, "The user's own rules".
- Never change the user's original files. Work on copies in `Outputs/`.
- Write every answer, choice and next step in `plan.md` right away, from the first question on.
- Save a version before each new page, review or big change: `kit/tools/save-version.ps1`.
- Before editing a report that's open in Desktop, ask if the user has unsaved changes there.
- Don't change the samples, the ready-made pages or the example. Copy from them.
- Ask before installing or downloading anything.
- **Design each report from its own subject.** Follow `kit/design-system/design-your-own.md`. First list 20 to 40 charts and KPIs that the data can show and Power BI can build. Using only that list, show 3 or 4 wireframes of the first page (outlines only: what's on it and where, not how it looks), then 3 or 4 different designs of the wireframe the user picks. "Regenerate" means new ones of the same step. Build the first page. Then, for each next page, make wireframes just before building it, from what is really on the finished pages. The first wireframes always have one full dashboard, with the menu on top or at the side. The first designs always have a rich one like the samples Midnight, Aurora and Harbour (KPI cards with a small line, bars or ring), next to really different ones. Use a plain style only if the user wants one.
- **Wireframe first, looks later.** Ask about looks only after the user picked a wireframe. The sample pictures in the kit are for you: never show them to the user to choose from.
- **Every page has a title and a subtitle** with its question and period. Review each page after building it, and all pages at the end: `kit/design-system/review.md`.
- Looks never beat the truth: filled shapes start at zero, colours keep their meaning, and numbers match the source.
- Choose the visual that gives the best page:
  - HTML Content Secure: cards, headings, ranked lists, findings in words (`kit/visuals/html-content.md`).
  - Deneb: the main charts (`kit/visuals/deneb.md`).
  - Built-in: slicers, page buttons, tables and matrices, maps, and everything if the user said no to downloads. That can be rich too: `kit/design-system/orchard.md`.
  - An SVG measure: tiny charts inside tables, and KPI cards when HTML Content isn't allowed (`kit/report/html-and-svg.md`).
- Use Deneb or HTML Content only if the user said yes to it, in the plan or in `my-rules.md`.

## Checks

- After editing a report: `powerbi-report-author validate "<Name>.pbip"`.
- After moving or resizing anything: `kit/tools/check-layout.ps1`, and look at the pages.
- After editing the semantic model: `kit/tools/check-model.ps1`. `validate` doesn't read the model.
- Compare the main totals with the source: after the measures, before the first page (also with the design), and after the last fix.
- Nothing that can change is typed into a chart or sentence: targets, dates, names, the number of rows. It comes from a measure (`kit/visuals/deneb.md`, "It must stay right with new data").
- Open every page in Desktop, with data, and look at it. No tool sees a wrong look or a mistake inside a Deneb spec.
- Something counts as checked only if you did it. If you didn't, say so.

## PBIP layout

```
<Name>.pbip                  opens the project in Power BI Desktop
<Name>.Report/
  definition.pbir            points to the semantic model
  definition/                pages and visuals (PBIR, JSON)
<Name>.SemanticModel/
  definition.pbism
  definition/                tables, measures, relationships (TMDL)
```

## Editing rules

- Close the project in Power BI Desktop before editing files. Desktop can reload outside edits, but only as a preview feature that has to be turned on and doesn't cover every file (see `kit/project-files/pbip-projects.md`).
- Save files as UTF-8 without BOM. Indent TMDL with tabs.
- When renaming a table, column or measure, update every reference in both the model and the report.
- Keep names and paths short; Windows path limits can break deeply nested report files.
- Never put passwords or keys in these files. Don't commit `.pbi/localSettings.json` or `.pbi/cache.abf` (the cache holds data).
- A change counts as checked only once the project opens in Power BI Desktop without errors. If that wasn't done, say so.

## Log

Decisions about a report go in its `plan.md`. Everything else that's decided or changed in this folder, such as a rule or a second report, gets a line here before finishing the turn. Newest first: date, **Decision** or **Change**, what, and why if it isn't obvious.

