# Knowledge base index

**Building a report? Start with [start-here.md](start-here.md), and read [findings.md](findings.md) and `Outputs/_work/findings.md`.** For anything else, find your question below and open that file. Read guides in full. In the long function lists, search for the name and read its whole entry. Collected on 2026-12-13 from Microsoft Learn, Microsoft's report tool and a sample project tested in Power BI Desktop. Each note says where its facts come from. The dates of all sources are in [updates/](updates/updating.md).

## Folders

**Guides**, to read:

| Folder | What's in it |
| --- | --- |
| [project-files/](#project-files) | The files in a project, how to write them, their JSON **schemas**, and how to check them |
| [data-and-model/](#data-and-model) | The **semantic model**: star **schema**, tables, relationships, measures, loading and refreshing data |
| [design-system/](#design-system) | **How reports should look:** designed pages to copy, seven ready styles, brand colours, and rules for text, space and charts |
| [report/](#report) | Building pages: JSON, layout, interactions, SVG, speed |
| [visuals/](#visuals) | Which visual to use, what to watch out for in each, and your own with **Deneb** and **HTML Content** |
| [sharing/](#sharing) | Security, publishing, Git, languages |

**Reference**, to look things up or copy from:

| Folder | What's in it |
| --- | --- |
| [tmdl-properties.md](data-and-model/tmdl-properties.md) | Every **semantic model** object and property |
| [json-schema-properties.md](project-files/json-schema-properties.md) | Every property allowed by the JSON **schema** of each project file |
| [visual-reference/](visual-reference/index.md) | Exact field and setting names, one file per visual |
| [themes/](#themes) | Theme settings and a working theme |
| [dax/](#dax) | Every DAX function |
| [power-query/](#power-query) | Every Power Query function |
| [example/](example/Example.pbip) | A working project tested in Desktop |
| [tools/](project-files/checking-and-tools.md) | Scripts that check the data, the model and the computer |
| [updates/](updates/updating.md) | When each source was read, and how to **update this knowledge base** |

Don't open the files in `StaticResources/SharedResources/BaseThemes/`. They're Microsoft's own, very long, and only there for Desktop.

## Project files

Folder: `project-files/`

| Question | File |
| --- | --- |
| What is each file and folder in a project for? | [project-files/pbip-projects.md](project-files/pbip-projects.md) |
| Can I edit files while Desktop is open? | [project-files/pbip-projects.md](project-files/pbip-projects.md#editing-while-desktop-is-open) |
| Which files must I never edit or commit? | [project-files/pbip-projects.md](project-files/pbip-projects.md#rules-that-prevent-broken-files) |
| What do I copy to a **new computer or project**, and what must be installed? | [project-files/new-computer.md](project-files/new-computer.md) |
| How do I **update the kit** in a project without losing its log? | [project-files/new-computer.md](project-files/new-computer.md#update-the-kit-in-a-project-that-has-an-older-one) |
| How do I **undo** a change, or save a version? | [project-files/checking-and-tools.md](project-files/checking-and-tools.md#save-a-version-and-go-back) |
| How do I start a new project? | [project-files/checking-and-tools.md](project-files/checking-and-tools.md#start-a-new-project) |
| How do I measure a page, or take a picture of every page? | [project-files/checking-and-tools.md](project-files/checking-and-tools.md#measure-and-picture-the-pages) |
| **A number is wrong but there's no error** | [dax/writing-dax.md](dax/writing-dax.md#wrong-numbers-without-an-error), [star-schema.md](data-and-model/star-schema.md#when-numbers-look-wrong) |
| Is the report still right with **next month's data**? | [project-files/checking-and-tools.md](project-files/checking-and-tools.md#try-it-with-new-data), [visuals/deneb.md](visuals/deneb.md#it-must-stay-right-with-new-data-tested) |
| How do I **search for words** the user doesn't want? | [project-files/checking-and-tools.md](project-files/checking-and-tools.md#search-for-words) |
| How do I see a page with **another filter choice**? | [project-files/checking-and-tools.md](project-files/checking-and-tools.md#a-picture-of-another-choice) |
| The user wants a **second report** | [start-here.md](start-here.md#a-second-report) |
| How do I check a report, or look up a name? | [project-files/checking-and-tools.md](project-files/checking-and-tools.md) |
| How do I load data or test a measure by script? | [project-files/checking-and-tools.md](project-files/checking-and-tools.md#ask-an-open-project) |
| How do I check the **semantic model** without opening Desktop? | [project-files/checking-and-tools.md](project-files/checking-and-tools.md#check-the-semantic-model) |
| **Schema:** which `$schema` address and version goes in which file? | [project-files/json-schemas.md](project-files/json-schemas.md) |
| **Schema:** how do I check a file against its schema, and what do the errors mean? | [project-files/json-schemas.md](project-files/json-schemas.md#check-a-file) |
| **Schema:** what can I write in each JSON file, and what's required? | [project-files/json-schema-properties.md](project-files/json-schema-properties.md) |
| How are pages, visuals and bookmarks stored? | [project-files/pbir-report.md](project-files/pbir-report.md) |
| How does a report point to its model? | [project-files/pbir-report.md](project-files/pbir-report.md#linking-to-the-model-definitionpbir) |
| Why won't my report open, or why is a page missing? | [project-files/pbir-report.md](project-files/pbir-report.md#when-it-wont-open) |
| How do I write a table, measure, relationship, role or calendar? | [project-files/tmdl.md](project-files/tmdl.md) |
| What are the TMDL quoting and indentation rules? | [project-files/tmdl.md](project-files/tmdl.md#syntax-rules) |
| What does a TMDL error mean? | [project-files/tmdl.md](project-files/tmdl.md#errors) |

## Data and model

Folder: `data-and-model/`

| Question | File |
| --- | --- |
| **Semantic model:** what is it, and what is it made of? | [data-and-model/semantic-model.md](data-and-model/semantic-model.md) |
| **Semantic model:** import, DirectQuery, Dual, Direct Lake or composite? | [data-and-model/semantic-model.md](data-and-model/semantic-model.md#storage-modes) |
| **Semantic model:** how big can it be? Which compatibility level? | [data-and-model/semantic-model.md](data-and-model/semantic-model.md#size-and-limits) |
| **Semantic model:** what properties and values can each object have? | [data-and-model/tmdl-properties.md](data-and-model/tmdl-properties.md) |
| **Star schema:** which tables do I make, and how do I connect them? | [data-and-model/star-schema.md](data-and-model/star-schema.md) |
| **Star schema:** two dates, many to many, targets, or customers that change? | [data-and-model/star-schema.md](data-and-model/star-schema.md#two-dates-role-playing-tested) |
| Why is a total wrong, repeated or blank? | [data-and-model/star-schema.md](data-and-model/star-schema.md#when-numbers-look-wrong) |
| **Is the data any good**, and how do I clean it? | [data-and-model/data-checks.md](data-and-model/data-checks.md) |
| **Is there a measure to copy**: last year, year to date, share, rank, new customers, stock? | [data-and-model/common-measures.md](data-and-model/common-measures.md) |
| How do I load CSV, Excel, a folder, SQL Server or SharePoint? | [data-and-model/data-and-refresh.md](data-and-model/data-and-refresh.md) |
| Import or DirectQuery? | [data-and-model/data-and-refresh.md](data-and-model/data-and-refresh.md#import-or-directquery) |
| How do I refresh on a schedule, and do I need a gateway? | [data-and-model/data-and-refresh.md](data-and-model/data-and-refresh.md#refreshing-a-published-report) |
| How do I refresh only new data? | [data-and-model/data-and-refresh.md](data-and-model/data-and-refresh.md#incremental-refresh) |
| What do I do when loading fails? | [data-and-model/data-and-refresh.md](data-and-model/data-and-refresh.md#when-loading-fails) |
| How do I write measures, calculation groups and field parameters? | [data-and-model/modeling-and-dax.md](data-and-model/modeling-and-dax.md) |
| **The year doesn't start in January**, or it's in weeks (4-4-5), or other days are free | [data-and-model/calendars.md](data-and-model/calendars.md) |
| The user has **own formulas or rules** | [start-here.md](start-here.md#the-users-own-rules), [my-rules-template.md](my-rules-template.md) |
| How do I make a date table? | [data-and-model/modeling-and-dax.md](data-and-model/modeling-and-dax.md#date-table) |

## Design system

Folder: `design-system/`

| Question | File |
| --- | --- |
| **How do I design a report that fits its subject?** Frames, moods, main charts, its own colours and fonts | [design-system/design-your-own.md](design-system/design-your-own.md), examples in [range.html](design-system/range.html) and [paper/](design-system/paper/Paper.pbip) |
| The user said **no to Deneb or HTML Content**. Can it still look good? | [design-system/orchard.md](design-system/orchard.md), project in [orchard/](design-system/orchard/Orchard.pbip) |
| Which parts and effects can I copy: gradients, rings, sidebars, glow? | [design-system/signature.md](design-system/signature.md), project in [signature/](design-system/signature/Signature.pbip) |
| How do I show wireframes? | [design-your-own.md](design-system/design-your-own.md#2-show-wireframes), [page to copy](design-system/wireframes.html) |
| **Review or improve a report:** titles, context, spacing, sizes, consistency | [design-system/review.md](design-system/review.md) |
| What breaks when somebody filters? | [review.md](design-system/review.md#4-the-stress-test), [try every choice](project-files/checking-and-tools.md#try-every-choice) |
| Which page size: laptop, wall screen, paper, phone? | [design-your-own.md](design-system/design-your-own.md#page-size) |
| What must every page have? | [review.md](design-system/review.md#the-three-lines-every-page-needs) |
| How do I make the second and third page? | [design-your-own.md](design-system/design-your-own.md#8-make-the-next-pages-one-at-a-time) |
| How do I show the user designs? | [design-your-own.md](design-system/design-your-own.md#5-make-3-or-4-different-designs) |
| The user says "regenerate", or picks a design. What now? | [design-your-own.md](design-system/design-your-own.md#6-when-the-user-answers) |
| Which charts can this data support? | [design-your-own.md](design-system/design-your-own.md#1-make-a-pool-from-the-data) |
| **Can Power BI build this part**, and with which tool? | [design-system/parts-list.md](design-system/parts-list.md) |
| Is there a plain page to start from (summary, analysis, targets, detail)? | [design-system/layouts.md](design-system/layouts.md), project in [layouts/](design-system/layouts/Layouts.pbip) |
| How should a report look: colours, text, spacing, charts, cards, tables? | [design-system/design-system.md](design-system/design-system.md) |
| How do I apply a ready theme, or make one from a company's colours? | [design-system.md](design-system/design-system.md#put-it-on-a-report), using [make-theme.ps1](design-system/make-theme.ps1) |
| How do I make Deneb and HTML Content match the theme? | [design-system.md](design-system/design-system.md#deneb-and-html-content) |

## Report

Folder: `report/`

| Question | File |
| --- | --- |
| What exact JSON do I write for a visual, filter, slicer, button or bookmark? | [report/writing-visuals.md](report/writing-visuals.md) |
| How do I show "vs last year" under a number on a card? | [report/writing-visuals.md](report/writing-visuals.md#card-with-a-comparison-tested) |
| Why does my visual look wrong without any error? | [report/writing-visuals.md](report/writing-visuals.md#mistakes-that-give-no-error) |
| How do I arrange a page, and make it readable for everyone? | [report/page-design.md](report/page-design.md) |
| How do I add tooltip pages, drill-through, a phone layout, synced slicers or top N? | [report/page-features.md](report/page-features.md) |
| How do I choose which visuals filter each other? | [report/page-features.md](report/page-features.md#which-visuals-filter-each-other) |
| How do I draw small charts and labels inside a table or card (SVG)? | [report/html-and-svg.md](report/html-and-svg.md) |
| Why is my report slow, and how do I fix it? | [report/performance.md](report/performance.md) |

## Visuals

Folder: `visuals/`. For exact names, use [visual-reference/](visual-reference/index.md).

| Question | File |
| --- | --- |
| Which visual should I use? Which should I avoid? | [visuals/choosing.md](visuals/choosing.md) |
| How many rows or points can a visual show? | [visuals/choosing.md](visuals/choosing.md#data-limits) |
| Which visuals support trend lines, forecasts or small multiples? | [visuals/choosing.md](visuals/choosing.md#analytics-pane) |
| Bar, column, line, area, combo, ribbon, waterfall, pie, donut, treemap, funnel, scatter, Gantt | [visuals/charts.md](visuals/charts.md) |
| Table, matrix, totals, column widths | [visuals/tables.md](visuals/tables.md) |
| Card, KPI, gauge, goals | [visuals/cards-kpi.md](visuals/cards-kpi.md) |
| Slicers, date filters, Apply all button | [visuals/slicers.md](visuals/slicers.md) |
| Azure Maps, shape map, ArcGIS, Bing maps | [visuals/maps.md](visuals/maps.md) |
| Decomposition tree, key influencers, narrative, anomalies, Q&A, R, Python | [visuals/ai-scripts.md](visuals/ai-scripts.md) |
| Text box, shapes, image, buttons, navigators, paginated report, Power Apps, Power Automate | [visuals/other.md](visuals/other.md) |
| **Deneb:** how do I design my own chart with Vega-Lite or Vega? | [visuals/deneb.md](visuals/deneb.md) |
| **Deneb:** are there finished charts to copy, such as bullet, dumbbell or heat map? | [visuals/deneb-examples.md](visuals/deneb-examples.md) |
| **HTML Content:** how do I show HTML and CSS, such as a card grid? | [visuals/html-content.md](visuals/html-content.md) |
| Custom visuals from AppSource or a file | [visuals/custom-visuals.md](visuals/custom-visuals.md) |
| What is a visual called inside `visual.json`, and what are its field and setting names? | [visual-reference/](visual-reference/index.md) |

## Sharing

Folder: `sharing/`

| Question | File |
| --- | --- |
| How do I limit what each reader sees, or hide a column? | [sharing/security.md](sharing/security.md) |
| How do I publish, share and choose workspace roles? | [sharing/publishing.md](sharing/publishing.md) |
| How do I move a report from test to production? | [sharing/publishing.md](sharing/publishing.md#deployment-pipelines) |
| How do I use Git, or publish with a script? | [sharing/git-and-deploy.md](sharing/git-and-deploy.md) |
| How do I show a report in several languages? | [sharing/translations-and-perspectives.md](sharing/translations-and-perspectives.md) |
| How do I give readers a shorter field list? | [sharing/translations-and-perspectives.md](sharing/translations-and-perspectives.md#perspectives) |

## Themes

Folder: `themes/`

| Question | File |
| --- | --- |
| How do I write a theme: colours, fonts, defaults, presets, dark mode? | [themes/theme-files.md](themes/theme-files.md) |
| What can a theme set for pages, the filter pane and every visual? | [themes/shared-settings.md](themes/shared-settings.md) |
| What can a theme set for one kind of visual? | [themes/visual-settings.md](themes/visual-settings.md) |
| Is there a working theme I can copy? | [design-system/themes/](design-system/themes), or a small one to learn from: [themes/Dark-a1b2c3d4.json](themes/Dark-a1b2c3d4.json) |

## DAX

Folder: `dax/`

| Question | File |
| --- | --- |
| Which function do I need, what is its syntax, and what does it return? | [dax/](dax/index.md) |
| How do I write DAX: operators, filters, time, format codes, queries? | [dax/writing-dax.md](dax/writing-dax.md) |
| How do I use visual calculations? | [dax/visual-calculation-functions.md](dax/visual-calculation-functions.md) |

## Power Query

Folder: `power-query/`

| Question | File |
| --- | --- |
| Which function do I need, what is its syntax, and what does it return? | [power-query/](power-query/index.md) |
| How do I write Power Query: steps, types, merging, cleaning, date tables? | [power-query/writing-m.md](power-query/writing-m.md) |
| How do I connect to Snowflake, Dataverse, BigQuery or another service? | [power-query/connectors.md](power-query/connectors.md) |

## Not tested here

These are written from Microsoft's pages. Check them when you first use them.

- **Needs a Power BI account:** publishing, sharing, apps, adding people to roles, scheduled refresh, gateways, deployment pipelines, drill-through between reports.
- **Needs a server or Fabric:** SQL Server and other databases, DirectQuery, Dual, Direct Lake and hybrid tables. Connector examples had their syntax checked only.
- **Needs a sign-in in Desktop:** drawing Azure Maps, running a Power App or Power Automate flow.
- **Needs Esri's terms accepted:** ArcGIS, including its internal name.
- **Needs a download:** custom visuals, except Deneb and HTML Content Secure.
