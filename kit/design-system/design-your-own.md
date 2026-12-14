# Design each report from its own subject

Part of [building a report](../start-here.md), steps 3 to 5. **Read this before designing anything.**

**There is no house style**, and no forbidden style either. The samples in this kit show how good a page should be, and how its effects are made. Using one, in colours that fit the subject, is fine as **one** of the choices. It's wrong only as the answer to everything. A hospital, a bakery and a solar farm shouldn't get the same page in three colours.

**The samples are for you, not for the user.** Look at them to see how good a page should be. Don't show them, name them, or let the user choose from them: they're other people's subjects with made-up data, and the user would only pick one of ours. The user sees wireframes first, then designs made from their own data. Only if the user asks to see examples may you show them.

| See how far designs can differ | |
| --- | --- |
| [range.html](range.html), [picture](previews/range.png) | Four subjects, four designs: emergency department, library, solar farm, people team. Sketches, not built in Power BI |
| [Paper](previews/Paper.jpg), [project](paper/Paper.pbip) | Yearly review like a printed report: serif type, lines instead of boxes, no menu. Works in Power BI |
| [Three designs of one wireframe](previews/one-wireframe.png) | The same KPIs and charts in the same places, as name tags, a chalk board and a paper register. Sketches |
| [Wireframes](previews/wireframes.png) | What wireframes look like: only boxes with names |
| [Rooms](previews/Rooms.jpg) | Animal shelter, three pages: full-width colour bands, one for each kind of animal. Made with the flow below, and works in Power BI |
| [Midnight](previews/Midnight.jpg), [Aurora](previews/Aurora.jpg), [Harbour](previews/Harbour.jpg), [project](signature/Signature.pbip) | **Full dashboard:** menu (here a sidebar, a bar on top is just as good), KPI cards with their own small picture, donut, ranked bars, glow. Dark blue, purple or light. Many people like this most. Works in Power BI |
| [Orchard](previews/Orchard.jpg), [project](orchard/Orchard.pbip) | Full dashboard **with built-in visuals only**: green band on top, drawn KPI cards, ranked table with tiny charts. [How](orchard.md) |

Paper and Midnight use the same data and the same two visuals (Deneb and HTML Content). Only the design differs.

## The flow

1. **Pool:** list 20 to 40 charts and KPIs that this data can show **and** Power BI can build.
2. **Wireframes:** 3 or 4 outlines of the first page: boxes with names, to show what's on it and where. Nothing about looks.
3. **Designs:** one short question about colours, logo and pictures they like, then 3 or 4 full designs of the wireframe the user picked.
4. **Build the first page**, after a clear yes to the [plan](../start-here.md#4-agree-the-plan), and look at it in Power BI with the user.
5. **The next page:** 3 or 4 wireframes for that page only, made from what's really on the pages so far. The user picks, and it's built in the same design. Repeat until all pages are there.

At 2, 3 and 5 the user picks one, mixes parts, or says **regenerate**. As often as they like.

**Nothing gets into a wireframe or design unless it's in the pool.** So the user never sees a chart their data can't fill, or one Power BI can't make.

**Why in this order:** an outline is quick to make and to throw away. A full design isn't, so make those only when the user agrees with what's on the page. Later pages wait, because the first page still changes while it's being built, and then an outline made earlier is out of date.

## 1. Make a pool from the data

**First settle the numbers.** Data problems that change a number, and what each number means, are decided with the user **before** the pool ([data check](../data-and-model/data-checks.md)). Otherwise a heading such as "Sales doubled" can turn out wrong later.

**Then look at what the data has:**

| Look for | It allows | Without it, leave out |
| --- | --- | --- |
| Dates over more than one year | Growth on last year, bridge, dashed line for last year | Every "+12% on last year" |
| Dates within one period | Trends, months against the average, calendar | Trend lines |
| Hours or weekdays | Day curve, week by hour heat map | |
| Targets, budgets, limits | Target reached, rings, bars against a limit | "On target" labels |
| Groups with 2 to 6 values | Donut, split bar, colour by group | |
| Groups with many values | Ranked list, treemap, top 10 with "other" | A colour for each |
| Two numbers for each item | Bubbles, scatter | |
| Steps or states with dates | Funnel, time in each step | Funnel |
| Customer numbers with dates | New and returning customers, cohorts | |
| Places | Map, map in tiles, ranked places | |
| Text reasons or comments | Reasons, counted | Quotes you made up |

**Then write the pool**, in `Outputs/_work/<report name>/planning/pool.md`. Aim for 20 to 40 lines. Small data gives fewer: don't invent any.

```markdown
| No | Shows | What it says, with real numbers | Fields | Made with | Proof | Worth |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | KPI: sales, with last year | 302.8K, up 15.1% | Amount, Date | HTML | Ready | 3 |
| 2 | Bridge: change by product | Cake brought half of the growth | Amount, Date, Product | Deneb | Ready | 3 |
| 3 | Donut: sales by category | Food 63%, drinks 37% | Amount, Category | Deneb | Ready | 1 |
```

A line belongs in the pool only if **all four** are true:

1. **The fields exist**, and are filled in well enough. Name them.
2. **The number was worked out** from the data. Write it down. The designs use these numbers, so nothing is made up.
3. **It can be built** with a tool the user allowed: [parts list](parts-list.md). If they said no to Deneb or HTML Content, there are no such lines ([what to use instead](orchard.md#what-to-build-with-what)).
4. **It says something.** A trend of three months, or a donut with one part of 95%, isn't worth a line.

**Mix the kinds:** KPIs, trends, rankings, shares, comparisons, patterns in time, relations between two numbers, lists, and findings in words. The same fact can be there twice in different forms, such as sales by product as bars, tiles or a table. Designs can then choose the form that suits them.

**Worth:** 3 = answers a question the user asked, or could change a decision. 2 = explains a 3. 1 = nice to know.

**New parts:** at most one for each wireframe, and build it alone in Power BI first, with the real fields. No model yet? Use a small throwaway project with just those columns. If it doesn't work, or you can't open Desktop, use a Ready or Known part instead.

Say shortly what's in the pool and what the data can't show. Ask if something important is missing. Then agree the pages, and which lines must be on the first page.

## 2. Show wireframes

What's on the page, and where. **Not how it looks:** that comes in the designs. [This is what they look like](previews/wireframes.png).

1. Copy [wireframes.html](wireframes.html) to `Outputs/_work/<report name>/planning/wireframes-1.html`, and change the list and the [page size](#page-size) at the top. Each part has a kind, a place on the page, a name and a pool line. The page draws each one as a box with its name, and says in red if parts overlap or stick out, if the page has no title, or if the KPIs are too close to the charts.
2. Make **3 or 4** that really differ. At least two of these must be different each time: the frame, which part is biggest, what's on the page, how many parts there are.
   - **The first set always has one full dashboard** (samples A and B in the file), unless the user doesn't want one or the page is for paper or a wall.
   - **The menu can be anywhere:** a bar on top, a sidebar, a narrow rail, or none. No place is the standard one. Show at least two in the first set, because its place is decided here.
3. Open it and look, if you can. Then ask: **"Which layout? This is only what's on the page and where. How it looks comes next. You can also mix parts, or say regenerate."**

| Layout | Suits |
| --- | --- |
| **Full dashboard:** menu on top or at the side, a row of KPIs, one big chart, 2 to 5 other parts | People who look often. **Always one of the first set** |
| Story column on the left, proof on the right | A finding, read once a month |
| Row of KPIs, then charts | People who look every day |
| One huge number or chart, little else | A meeting, a wall screen |
| Bands from edge to edge, one for each group | Comparing 3 to 6 groups |
| List on the left, details on the right | Choosing what to do first |
| From start to end, top to bottom | A process: in, during, out |
| Blocks of different sizes | Many small facts of equal weight |

**Rules**

- **Every page has a title and a subtitle**, kind `title`: what the page is about, then its question, period and filters. The same place on every page. The name on the menu button isn't enough, and neither is a finding ([the three lines](review.md#the-three-lines-every-page-needs)). The sample pages Midnight, Aurora, Harbour and Paper only have a finding. Add the title.
- **Outlines only.** Don't draw charts, small pictures in cards, icons, colours or effects, and don't name a chart type or a style. Otherwise the user judges the looks, and the design copies the drawing instead of looking for the best form.
- **Show everything that takes room:** logo, menu with all page names, filters, headings, colour blocks (as a dashed outline), KPIs, charts, tables.
- **Clear names.** "Sales by month, with last year" can be judged, "Chart 1" can't. In `s`, say shortly what's in it. Numbers aren't needed.
- **No fixed number of parts.** Six KPIs and three charts, or one huge number and one chart. Five cards and five charts in every wireframe gives the same report every time.
- Filters at least 120 x 48, menu buttons 36 high. Leave 16 between parts of a group, and 24 or more between groups, such as the KPIs and the charts.
- Would the hardest page in the plan, such as one with a long table, fit this frame? If not, change the frame now.

**Skip this step** if the user asks for it, or sends a picture with the layout they want. Then make the designs from that picture's layout. Can't make files? Draw the wireframes in text.

### Page size

From the answer to "How will they see it?". Set `PAGE` in the wireframes, and the same `width` and `height` in each `page.json`.

| Seen on | Page | Also |
| --- | --- | --- |
| Laptop | 1280 x 720 | |
| Wall screen | 1920 x 1080 | Few parts and big text: read it from 3 metres. No one can click, so no filters or tooltips |
| PDF or paper | 1280 x 720, or A4 upright 794 x 1123 | Light background. No filters, tooltips or scrolling: what isn't on the page isn't there |
| Phone | The laptop page **and** a phone version, 320 wide and as high as needed | One extra wireframe per page: which parts, in which order, one under the other. Built with a `mobile.json` for each visual ([how](../report/page-features.md#phone-layout)) |

Several? Design for the one used most. A wall screen and a laptop need two pages, not one compromise. The A4 size, and exporting it, weren't tried in Power BI.

## 3. Look before you draw

1. **The user's pictures.** Ask now, after the wireframe is picked, not earlier: company colours, a logo, dashboards, websites or brochures they like. None? Go on without, and don't offer the samples instead. For each one, write down its frame, mood, fullness, type and best part. Aim for those, not for a copy.
2. **The subject.** What does it look like in real life? Its places, materials, papers, signs, colours and words. A solar farm has a sky and a day curve. A library has spines and a front door.
3. **The reader.** A night-shift manager needs density and state colours. A board member needs one finding and space. A shop manager needs a list and what to do next.
4. **More ideas, if you can open websites:** dashboard galleries, such as [this one](https://www.magnific.com/free-photos-vectors/power-bi-dashboard-templates-sales). Look for ideas only. Don't copy a design, download pictures, or take logos.

## 4. Make choices

The frame and the places come from the wireframe. Now choose one from each row, for each design, or invent one. Write a reason from the subject or the reader. "It looks modern" isn't a reason.

| | Some choices |
| --- | --- |
| **Mood** | Night control room · printed paper · bright and playful · airy and light · calm and soft · strict and technical · rich and dark |
| **Colour** | From the brand · from the subject · one strong colour and neutrals · 3 or 4 loud blocks · grey, with colour only for problems |
| **Type** | Bahnschrift (technical) · Georgia (printed, serious) · Segoe UI Light in large sizes (airy) · Trebuchet MS (friendly) · Segoe UI (neutral). All come with Windows |
| **Edges** | Cards with a shadow · thin boxes · only lines · only space · large round corners · square corners |
| **Where the eye lands first** | A huge number · a sentence · the main chart · a map · a problem in red |

**The main chart.** Each report needs one picture made for its question, at least twice as big as the others. The wireframe only keeps the place for it. Choose its form in the designs, and draw it as well as you can. It shouldn't be one you'd use for any other report.

| The question | Pictures to think of |
| --- | --- |
| How did we get from there to here? | Bridge (waterfall), timeline with events, slope lines |
| Where do people drop out? | Funnel, with the loss between the steps |
| How does a day, week or year go? | Day curve, calendar, heat map, months above or below average |
| What's in trouble now? | Wall of tiles by state, bars against a limit, table with state labels |
| Who's ahead? | Ranked bars, dumbbells, table with tiny charts |
| What's it made of? | Donut, one long split bar, treemap, 100 little people |
| Will we make it? | Line with a range for the forecast, progress against the time gone |
| Do new customers stay? | Table of months by months (cohorts) |
| What belongs together? | Bubbles, scatter with average lines |
| What does it mean? | Findings, what to do next, what it costs to do nothing |

**Useful small parts:** state labels with a word and a colour, a "how fresh is this" line, a box with who's responsible, tiny lines in table rows, a note on the point that matters, a strip of filters, numbered steps, a short quote from the data.

## 5. Make 3 or 4 different designs

**3 or 4 designs of the chosen wireframe**, not one design in several colours. This is the risk of working from one layout, so be strict about it.

| The wireframe decides. Don't change it | Free in each design |
| --- | --- |
| Which KPIs, charts, filters and texts are there | Everything about looks: colours, fonts, background, edges, cards or no cards |
| Where each one is | The form of every chart, if it shows the same thing: columns or an area, bars, tiles or a donut |
| Which one is biggest | Sizes, a little (about 10%), and how a heading is worded |
| Where the menu is | How the menu looks, and the kind of each KPI card, see below |

- **Each pair of designs must differ in at least four of these:** mood, background, font, edges, the form of the main chart, how groups are marked, where colour is used. Write them in a small table for yourself first.
- If you can describe two designs with the same sentence, replace one. [This is how far apart they can be](previews/one-wireframe.png).
- Wants to move something? That's a new wireframe. Say so, and offer it next to the designs.

Good sets go from safe to daring:

| | |
| --- | --- |
| **A. Closest to what the user showed or said** | Their taste, done well |
| **B. From the subject** | An idea that only fits this report |
| **C. From the reader** | The look in which their answer stands out most |
| **D. The surprise**, if you have a good fourth idea | Something the user wouldn't have asked for. Three strong designs are better than four with a weak one |

**One of the first set is rich and polished:** rounded cards, depth, gradients or glow, KPI cards with small pictures, like [Midnight, Aurora and Harbour](signature.md), with colours from this subject or brand, and with the menu where the wireframe has it. It may be A, B or C. Leave it out only if the user said they want it plain. A no to HTML Content or Deneb is no reason: [Orchard](orchard.md) is rich with built-in visuals only. Draw only what those can do. The **others** must be something else: not two or three of the same kind in other colours.

### KPI cards

More than text. Each set of designs shows at least two kinds of card. Choose by what the number is:

| The number | Card |
| --- | --- |
| Grows over time | Small line or area |
| Separate months or days | Small bars, the last or highest one stronger |
| A share of 100%, or target reached | Ring. Never for another kind of number |
| The most important one | Stands out: colour or a gradient behind it, or a bigger number |
| Nothing to show over time | Only text, with the comparison |

The small picture belongs to the KPI's own pool line, so it needs no extra line, if the dates are there. How to build them: [`Look KPIs`](signature.md#the-parts).

### Draw them

1. One HTML file, `Outputs/_work/<report name>/planning/designs-1.html`, with buttons A, B, C and D. Give each design a short name, and one line about why it suits this report.
2. The size of the page in Power BI, such as 1280 x 720. Use the numbers from the pool. Only an idea and no data yet? Then say clearly that they're made up.
3. Draw each part the way its tool will show it ([parts list](parts-list.md)). Slicers look like plain Power BI slicers.
4. Open it and look, if you can. Then be hard on it:
   - Would a designer put this in their portfolio?
   - Could you swap the subject without changing the design? Then it isn't designed yet.
   - Does the eye land on the finding first? Is there one on this page?
   - Is anything cut off, touching or overlapping?
   - Do the sentences match the numbers?
5. Lay it next to the wireframe. Is everything there, in the same place?
6. Ask: **"Which one? You can also mix parts, or say regenerate."** After the choice, show the plan and ask for [the yes to build](../start-here.md#4-agree-the-plan).

**Don't draw what won't work.** No search boxes, bells, user names, "live" signs or "export" buttons unless they really do something in Power BI.

**Attractive templates often have these faults. Don't copy them:**

| Fault | Instead |
| --- | --- |
| Columns that start at 1,200 instead of 0 | Start at 0. For a bridge, show only the changes ([Paper](previews/Paper.jpg)) |
| Two scales on one chart, left and right | Two small charts under each other |
| Labels on top of lines and dots | Label only the points that matter |
| Red, orange and green as decoration | Keep them for bad, careful and good, with a word or sign |
| Pale grey 9-point text | 12 px or more, and contrast of 4.5 |
| Shapes that aren't measurable, such as mountains or 3D | The same colours on bars, lines or areas |

## 6. When the user answers

| They say | Do this |
| --- | --- |
| **"B"**, about wireframes | Make 3 or 4 designs of B. For a later page: build it |
| **"B"**, about designs | Show the [short plan](../start-here.md#4-agree-the-plan) with it and ask "Shall I build this?" After the yes, build the first page |
| **"B, but with the chart from A"** | Change B and show it, then go on |
| **"Regenerate"**, "new ones", "none of these" | 3 or 4 **new** ones of the **same step**, in the next file: `wireframes-2.html` or `designs-2.html`. New designs keep the wireframe |
| "The layout isn't right after all", "back to wireframes" | Go back one step. Designs that were already shown stay in the folder |
| "Regenerate, but darker", "fewer charts" | New ones that all follow that wish. If it's about what's on the page, go back to the wireframe |
| "Where is X?", "I also want Y" | Check if the data has it. If so, add it to the pool and to the wireframe. If not, say what's missing |
| "More like C" | 3 or 4 variations on C: keep its idea and change the rest |

**New means new.** Keep a list in `plan.md` of every wireframe and design shown: file, letter, name, what's special about it, pool lines, and what the user said. Read the list before you make new ones, and don't bring one back with small changes. Also look at pool lines that weren't used yet. KPIs and charts may come back; the page as a whole must be new.

Ask nothing before regenerating. Just do it, and add one short question to the new ones, such as "Is it the layout or the amount that feels wrong?" After the third round, ask for a picture of something they like.

Never overwrite or delete earlier files. The user may want to go back to A from the first round.

## 7. Build the first page

Put the chosen wireframe and design, with the reasons, in `plan.md`. Then build the model, compare its numbers with [the ones in the design](../start-here.md#when-a-number-differs-from-the-design), and build the look and **only the first page** ([how](#9-how-to-build-it)). The places in the wireframe are the places in Power BI.

Look at it in Desktop next to the design, do the [short review](review.md), and show it to the user. Change it until they're happy. Frame, fonts, cards and the main chart are then proven for all pages.

## 8. Make the next pages, one at a time

**Make the wireframes for a page just before you build that page**, not earlier. The page before it has changed while it was built: parts were added, moved or left out.

1. **Look at what's really there.** Read the finished pages in the report, not the wireframes: which pool lines are used, what was added or dropped, how big the menu and the filters became, and which colour belongs to which group. Write it in `plan.md`, under "On the pages so far".
2. **Update the pool.** Add lines for new wishes. Mark lines that were dropped, and ask if they belong on this page.
3. **Make 3 or 4 wireframes** for this page, in `planning/wireframes-<page>-1.html`. The logo, menu, heading and filters stay where they are. Everything else may differ. Each page answers another question, so it gets another main chart. Don't repeat a chart that's on an earlier page. Only a long table? Two wireframes are enough.
4. The user picks, mixes, or says regenerate. **Picking one is the yes to build it.**
5. **[Save a version](../project-files/checking-and-tools.md#save-a-version-and-go-back)**, then **build it in the same design.** New designs aren't needed: look, fonts, edges and colours are the same on every page, and an item keeps its colour. A kind of part that isn't on a page yet, such as a long table or a map? Draw that part first in the chosen design, or build it and show it.
6. Look at it in Desktop, do the [short review](review.md), show it, and go on with the next page.
7. After the last page, do the [full review](review.md): all pages, also next to each other.

- The menu is the page navigator, so a new page appears in it by itself. In the first wireframe, leave room for all the names in the plan.
- A change on a later page that also counts for earlier ones, such as a new filter? Change them too, and look at them again.

**Another design after the report is built?** Make new designs from the same wireframe. Keep the model and the measures, work on a copy, and replace only the look and the pages.

## 9. How to build it

| Part | Made with | Example |
| --- | --- | --- |
| Frame, colour blocks, lines, icons, logo, sky | Background picture (SVG) | [Paper's](paper/backdrop-template.svg), [Midnight's](backdrop-template.svg), [how](signature.md#how-the-effects-are-made-all-tested) |
| Menu: sidebar, rail or tabs | Page navigator, see-through, upright or lying down | [Sidebar](signature/Signature.Report/definition/pages/overview/visuals/nav/visual.json) |
| A whole story column, cards, tiles, tables with labels, findings | HTML Content and a measure | [Column](paper/Paper.Report/definition/pages/review/visuals/rail/visual.json), [table](paper/Paper.Report/definition/pages/review/visuals/table/visual.json), [more](signature.md#the-parts) |
| Cards, ranked list and findings without HTML Content | Image visuals and a table with SVG measures, native cards | [Orchard](orchard.md#the-parts) |
| The main chart, and any other chart | Deneb | [Bridge](paper/Paper.Report/definition/pages/review/visuals/bridge/visual.json), [months against the average](paper/Paper.Report/definition/pages/review/visuals/months/visual.json), [13 more](../visuals/deneb-examples.md) |
| Filters | Built-in slicers | They don't look like HTML. Plan room for them: 172 x 76, or 120 x 48 without a header (48 is the lowest that works) |
| Long tables, maps | Built-in visuals | [Choosing](../visuals/choosing.md) |

**The look is a small file.** Put `look.json` in `Outputs/_work/<report name>/look/`. It holds only what differs from a ready-made style:

```json
{
  "base": "Soft-Light", "name": "Paper",
  "font": "Segoe UI", "headingFont": "Georgia",
  "canvas": "#f4efe4", "surface": "#f4efe4", "text": "#1f2b27", "textSecondary": "#56615b",
  "border": "#d8cfbc", "grid": "#e0d8c7", "accent": "#17493c", "link": "#17493c",
  "dataColors": ["#17493c", "#c4412d", "#a8740c", "#3c6f95", "#7d4a78", "#6f7f25"],
  "good": "#23714f", "bad": "#b93222",
  "radius": 0, "controlRadius": 0, "showBorder": false, "showShadow": false
}
```

```powershell
& "kit/design-system/make-theme.ps1" -Look "Outputs/_work/Sales/look/look.json" -Report "Outputs/Sales/Sales.Report"
```

This makes the theme, the colours of Deneb charts and the background picture, and adds them to the report. It prints `CHECK:` when text is hard to read or two chart colours are too close. Fix those, or write names next to the colours.

- Start from `Soft-Light` or `Carbon-Light` for a light look and `Soft-Dark` or `Midnight` for a dark one. [palettes.json](palettes.json) has every setting you can change.
- The background picture is your own `backdrop-template.svg`, next to `look.json`. Write `{{canvas}}`, `{{accent}}` or any other colour name from the look, and the script fills it in. You can add your own names too, such as `"sky": "#cfe6f7"`. `{{data1}}`, `{{data2}}` and so on are the chart colours. **Another picture for one page:** name it `backdrop-template-<page name>.svg`, with the name of the page's folder. Pages must use a picture called `backdrop.svg` ([JSON](signature.md#how-the-effects-are-made-all-tested)).
- **Boxes or no boxes:** for a page with lines instead of cards, make `surface` the same as `canvas`, and turn off the border and shadow.
- In HTML Content, take colours from the theme (`var(--pbi-theme-color-1)`), so there's one place to change them.

**Keep the report one family.** All pages of a report share the look, the frame and the styles for cards and headings. Differ between reports, not inside one.

**Headings are measures.** A drawn heading such as "The cats ran out of room" is true for one year only. Write a measure that finds the top item and the number, and words for when there's nothing to tell ("There was room for everyone"). Try it with another year.

**Say what a click may change.** Clicking a tile also filters the headings, which then say "1 animal here now". Add `NoFilter` for headings and totals in [`visualInteractions`](../report/page-features.md).

**New ideas need more looking.** A new Deneb chart can be right in the file and wrong on the page. Look at every one in Desktop, with data, with one item clicked, and with the oldest year chosen.

## What went wrong in the full test

The flow was done once, before wireframes were added to it, for an animal shelter with messy made-up files: 28 pool lines, four designs, a "regenerate" with three more, three pages drawn, and three pages built. An AI also played the user. It came out [close to the drawing](previews/Rooms.jpg). These things had to be fixed on the way:

| What happened | Do this |
| --- | --- |
| A design said "all but one are old or large dogs", which wasn't worked out | Check every sentence in a design against the data, not only the numbers |
| A heading said "more than half" for 48% | Work out words such as half, most, twice and never too |
| A report with three good pages had no page titles. Only the menu said where you were. Seen by a real user | A title and subtitle on every page, from the wireframe on |
| The KPIs stood as close to the charts as the charts to each other | More space between groups than inside them ([how much](review.md#2-the-designer)) |
| A wireframe used days by reason, which wasn't in the pool | Work it out and add the line first |
| A label sat on top of the highest point | Leave room above the peak, also in the chart that's built |
| A split bar was made wider so that a label would fit | Never bend the size of a shape. Shorten the label |
| Eight tiles had a scroll bar, because the other rows are there too, but empty | Give the grid a fixed height, `overflow:hidden`, `grid-template-rows` for the rows you show, and `grid-auto-rows:0` |
| The dark text colour in Deneb turned orange | [Use the colour itself](../visuals/deneb.md#colours), not `pbiColor('foreground')` |

## What was tested

**Tested** in Power BI Desktop 2.160 on 2026-12-13: the Paper page with its own look file, clicking a row, a product that fell, and a year with no earlier year. Also the full flow with the three Rooms pages: numbers compared with the source files, both years, a tile clicked and one kind of animal chosen. Wireframes were tried on the same data: four for the first page, three designs of one of them, and three for the second page. Those designs weren't built in Power BI. Not tested: the flow with a real user and real data, publishing, PDF export, phone view and screen readers, and building any of the four sketches in [range.html](range.html).
