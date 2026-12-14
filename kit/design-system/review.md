# Review and improve a report

Building makes a report correct. This step makes it **clear and well made**. You look at it twice: first as a **senior analyst**, who asks whether a reader understands it, then as a **designer**, who makes it neat. In that order, because new titles and notes need room.

**When**

| | How much |
| --- | --- |
| After each page is built | Short: that page only, steps 1 to 5, and the first three lines of the [stress test](#4-the-stress-test). So the next page doesn't copy a mistake |
| After the last page | Full: all pages, also [next to each other](#3-between-the-pages), and the whole [stress test](#4-the-stress-test) |
| The user says "review my report" | Full, also for a report made without this kit. Work on a copy in `Outputs/` |

## Steps

**First [save a version](../project-files/checking-and-tools.md#save-a-version-and-go-back)**, `-Note "before review"`, so every fix can be undone.

1. **Measure:**

   ```powershell
   & "kit/tools/check-layout.ps1" "Outputs/Sales/Sales.Report"
   ```

2. **Take a picture of every page**, with data, and look at each one:

   ```powershell
   & "kit/tools/page-pictures.ps1" -Name Sales -Out "Outputs/_work/Sales/review/page 1/before"
   ```

   One folder for each page you review (`page 1`, `page 2`, `final`). In it: `before`, `after`, and one for each filter you try, such as `2017`. Taking them again? Use the same folder, so the new ones replace the old. Never `second`, `third` or `test2`.

   An empty chart means the picture was too early: take it again. Can't run this? Ask the user for a screenshot of each page. Never review from the files alone.
3. **Analyst**, [below](#1-the-analyst). Write down what you find. Change nothing yet.
4. **Designer**, [below](#2-the-designer). The same.
5. **Fix and look again.** Fix the [clear mistakes](#what-you-may-change), validate, take new pictures, and look at **every** page again. Moving one part often breaks another. Did a measure or filter change? Compare the main totals with the source again.
6. **Show the user** the before and after pictures and two short lists: what you fixed, and what needs their choice.

**Two rounds at most.** Then show what's left. A review always finds something, so stop when a reader wouldn't notice.

## What you may change

| Kind | Examples | Rule |
| --- | --- | --- |
| **Clear mistake**, if the fix moves or resizes parts by about 10% at most | No page title, no period, text cut off, overlap, edges not in line, too little space between groups, a number without a unit, a label that mixes two periods | Fix it, then say so |
| **Improvement** | A tooltip page, a new note, another chart form, a much bigger or smaller part, removing a chart, other colours | Put it on the list. The user picks |
| **Not in a review** | What a number means, the chosen layout, the chosen look | Ask separately |

Only words may change around a number, never the number. Is a number wrong? Stop and tell the user.

## 1. The analyst

**Cold reader test.** Look only at the picture. Forget the plan and the menu. Can you answer these?

| Question | If not |
| --- | --- |
| What is this page about? | Add a [page title](#the-three-lines-every-page-needs) |
| Which period and which filters? | Add them to the subtitle, from a measure |
| What's the main message? | Add a finding, or make it stand out more |
| What does each number mean, in which unit? | Better label, or a unit |
| Is it good or bad? | Something to compare with: last year, target, average |
| What should the reader do or look at next? | Order, a verdict, or a link to the page with the detail |

**Then check each part:**

- **Same period everywhere?** "R$1.25M, up 211% on Jan–Aug 2017" looks fine, but the amount was for 20 months and the growth for 8. Compare the measure behind each number with its label, and the totals on different pages with each other. If they differ for a good reason, the label must say so.
- **Is the latest part another story?** Compare the last months with the total. "Up 138%" isn't the message when the last month was up 49% and sales are falling. Then say both ([measure](../data-and-model/common-measures.md#words-for-titles-and-notes)). The same for a warning: is it still true, or only about two months long ago?
- **A warning or "biggest" looks at everyone.** "Watch the Leeds shop" is wrong if a shop outside the top 5 is worse. Or say it: "Of the five biggest".
- **The user's own rules:** go through `my-rules.md` and **Rules from the user** in the plan, one by one. Is their formula still exactly theirs? Does the known number match? Are the years and weeks theirs? [Search](../project-files/checking-and-tools.md#search-for-words) for words they don't want, also in the report's name.
- **Who is left out of a comparison?** "No other clinic got worse than last year" is wrong if one wasn't open last year. Name it: "No earlier figures: North Gate" ([measure](../data-and-model/common-measures.md#words-for-titles-and-notes)).
- **Who "needs help" after one week?** A week or a small group changes mostly by chance. Judge over at least four weeks, or say "this week". A known cause that is still there, such as reminders that stopped, stays on the page even if last week looked fine.
- **What is counted?** If a rate leaves some rows out, the count next to it isn't "visits" but "visits counted". Say it once on the page.
- **The word "all"** on a line or note means all, also when the reader chose one item.
- **A fair comparison?** The first year of returning customers always looks low, because nobody could return yet.
- **Titles of charts** say the finding and stay true when a filter changes. The line below says what is drawn, in which unit.
- **Nothing said twice.** A KPI and a chart title with the same numbers: one of them can say something new.
- **Words** a new colleague wouldn't know, such as a status or a group, are explained where they're used.
- **Limits of the data** that change the reading are on the page: an unfinished month, missing shops.
- **What can go?** Every chart answers part of the page's question. Name at least the weakest one.

**Only what the data shows.** "Sales fell in June" is fine. "Sales fell because of the holidays" isn't, unless the data has holidays. Each sentence that depends on a filter is a measure.

### Tooltips, and when not

Suggest a tooltip page only where a reader would ask "why?" or "since when?" about one bar or point, for example the trend behind a product. Not on every chart. It must not hide something everyone needs: paper, PDF and phones have no pointing. How: [tooltip page](../report/page-features.md#tooltip-page).

### The three lines every page needs

| Line | Answers | Example |
| --- | --- | --- |
| **Title** | Where am I? | Delivery performance |
| **Subtitle** | Which question, which period, which filters? | Do orders arrive on time? Jan 2017 to Aug 2018, all states |
| **Main finding** | What should I remember? | 1 in 12 orders came late |

That's for **every** page, also the second and third. A page of nine charts with names such as "Growth by state" and no finding leaves the work to the reader.

- The same place, size and style on every page. The name on the menu button isn't a title.
- The title says a bit more than the button: button "Growth", title "Sales growth".
- The finding can be the biggest text on the page, or the title of the main chart. The page title stays, small if needed.
- Title and subtitle fit on one line if there's little room: about 28 px, with the subtitle smaller behind the title.
- Period and filters come from a measure, see [words for titles](../data-and-model/common-measures.md#words-for-titles-and-notes). Try it with a filter chosen.

## 2. The designer

**Space is what shows the groups.** On a page of 1280 x 720 (x 1.5 for 1920 x 1080):

| Between | Space |
| --- | --- |
| Edge of the page and the parts | 24 or more, the same left and right |
| Title and the KPIs | 12 to 16 |
| **KPIs and the charts, or any two groups** | **24 or more** |
| Charts in one group, across and down | 16, everywhere the same |

The space between groups is always **bigger** than inside a group. With the same space everywhere, the page looks like one block. Look at the picture too: the empty space inside a visual counts for the eye.

**Is there no room?** In this order: use empty space inside charts, make the biggest chart a little lower, make all charts in a row lower, remove the weakest chart (ask). Never make text smaller than 9 pt or squeeze the space.

**Then check:**

- **Edges:** text of the title, KPIs and charts starts on one line at the left. The same `x` isn't enough: look at the inner space (`padding`) too.
- **Sizes:** charts in one row have the same top and height. The most important part is the biggest.
- **Text:** nothing cut off, no label on a line or on another label (a dashed average line often runs through the numbers: [fix](../visuals/deneb-examples.md#bars-against-the-average)), no scroll bar where nothing needs scrolling. At most 4 sizes.
- **Contrast:** small grey text can be read. Colours mean one thing on the page, and red is only for bad.
- **Numbers:** right-aligned in tables, the same rounding for the same kind.
- **Filters and buttons:** big enough, names complete, and the chosen page can be seen in the menu.

## 3. Between the pages

Put the pictures next to each other:

- Title, menu, filters and logo don't move when you change page.
- The same thing has the same name, colour, format and number on every page.
- Edges, spaces, text sizes and chart styles are the same.
- Each page answers its own question, and the order tells a story: how are we doing, why, what to do.

## 4. The stress test

Pages are made while looking at all the data, and break when somebody filters. Try these on every page:

| Try | Look for |
| --- | --- |
| One item in each filter, the smallest one too | Sentences that are no longer true, "1 orders", a chart with one lonely, huge bar, a top 5 with one row |
| Two items at once | "No. 2" of the two chosen, an "all" line for only those two, a subtitle that says nothing about the choice |
| A choice without any data | A clear "No sales for this choice", not empty boxes, `NaN` or half a sentence |
| The first period, and the first year | "Up 0%" or a huge growth where there's nothing to compare with. Leave it blank |
| The last, unfinished period | It must not look like a fall. Compare the same days |
| The longest name | Cut off, or over the next label |
| A very big and a negative number | Too wide for its card, a bar that goes the wrong way |
| **The shortest and the longest period** | Text that grows ("1,320 in this period") and loses its last line. Marks that stay on the last 4 weeks, whatever is chosen. Empty cells where 0% belongs |
| Something that improved | Red text or arrows for good news, because the colour was fixed |
| **Next month's data, and a new shop or product** | It's missing, or lies on the axis. [How to try it](../project-files/checking-and-tools.md#try-it-with-new-data). Only at the end, and only if new data will come |
| One bar clicked | Headings that change when they shouldn't |

- **Texts and numbers:** [try every choice](../project-files/checking-and-tools.md#try-every-choice) with one query, not two or three by hand. Do this after each page too: it takes a minute.
- **The longest text needs a picture,** not only reading. Find the choice with the longest text in that list, and [make a picture of it](../project-files/checking-and-tools.md#a-picture-of-another-choice).
- **The look** after a click needs Desktop. Can't click? Ask the user to try three of these and send a screenshot. Don't say it's tested when only the measures were.
- After each page, only the first three, and the longest text. All of them at the end.

## After moving or resizing: what breaks

| What breaks | Do this |
| --- | --- |
| Deneb and SVG charts with fixed sizes: the last line disappears, labels are clipped at the bottom, tiles touch | Change the sizes in the spec by the same share |
| HTML Content gets a scroll bar | Lower the line height or the number of rows, or make it some px higher |
| A background picture with boxes or lines no longer fits | Change `backdrop-template.svg` too, and run `make-theme.ps1` |
| A title now overlaps a filter by 2 px | Run `check-layout.ps1` again. You don't see this in a picture |

`page-pictures.ps1 -Reload` shows changed report files without closing Desktop. After a change to a measure, close the project and open it again.

## What was tested

Tried on 2026-12-14 on a copy of a finished report with three pages, Deneb and HTML Content, viewed in Desktop after each change.

| Found | Fixed by |
| --- | --- |
| No page had a title, only the menu said where you were | A title row on all pages, with the period and the chosen filters from a measure. Tried with one state chosen |
| 12 px between the KPIs and the charts, the same as between the charts | 24, and 16 between charts. Charts got lower |
| One KPI mixed a 20-month amount with an 8-month growth | Both periods in the label |
| Titles and KPIs started at different lines | The inner space of the charts set to 0 |
| **Caused by the fixes:** amounts under circles cut off, the last line of a legend gone, month names clipped at the bottom, a scroll bar, a 2 px overlap | Sizes in the specs changed too. Found only because all pages were looked at again |

The stress test was added later. On 2026-12-14 it was tried on a real report of two pages made with this kit: every choice as text, and five filter choices as pictures. All totals were right and the look was good, but a tie filled a sentence with eight months, "all" meant the chosen states, number 7 was called "No. 2", and a line ran through labels. The lines about these were added after it. Clicking on a bar and the longest name weren't tried.

On the same day the kit was tested with the user on made-up clinic data: three pages, all 900 numbers compared were right. With other filters than the default, eight mistakes were left, such as a cut-off text, a short bar for a huge value, and red for good news. The lines about those were added after it.

Not tried: with a real user choosing from the improvement list, on phone layout, and on a report made by someone else.
