# Building a report, from first idea to finished

Follow these steps in order. **Don't build anything before the user agrees the plan (step 4).**

Continuing an earlier report? Read `Outputs/_work/<report name>/plan.md` first (in an older project: `plan.md` in the report's own folder), then go to the step it says is next. Read the report's files again too: the user may have changed things in Desktop since.

## 1. Get ready

1. Read [findings.md](findings.md) and, if it's there, `Outputs/_work/findings.md`: problems met before, and their fixes.
2. Run the setup check once on a new computer: `& "kit/tools/check-setup.ps1"`. If something is missing, see [new-computer.md](project-files/new-computer.md). Ask before installing anything.

## 2. See what the user starts with

Ask if it isn't clear. Look at the data **before** suggesting ideas, so you don't suggest charts it can't support.

| They have | Do this first |
| --- | --- |
| **Only an idea** | Go to step 3. Then list the tables and columns the report would need. Offer to build on made-up data with those same columns, and say clearly in the report that it's made up. When the real data comes: connect it, then go through steps 2 and 4.1 again, because real data has other problems, and check every sentence on the pages |
| **Excel or CSV files** | Run the [data check](data-and-model/data-checks.md). Tell the user what's wrong in plain words, with numbers |
| **A Power BI file** | See below |

**A Power BI file**

- A `.pbix` can't be read as text. Ask the user to open it in Desktop and choose **File > Save as > Power BI project files (`.pbip`)**.
- Work on a copy in `Outputs/<report name>/`. Copy the whole folder, also `.pbi`, which holds the loaded data, so nothing has to be loaded again (Tested). Never change the original.
- Read the tables, relationships and measures in `<Name>.SemanticModel/definition/`. Run the [model check](project-files/checking-and-tools.md#check-the-semantic-model).
- Open the copy and look at the data itself with [ask-model.ps1](project-files/checking-and-tools.md#ask-an-open-project).
- **No relationships?** Suggest them, after checking that the keys match. **Relationships already there?** Check them, and ask before changing any. Other reports may depend on this model.

## 3. Ideation

**Start the plan now.** Make `Outputs/_work/<report name>/plan.md` after the first answers, with the form below. Fill it in after **every** answer, choice and step, and keep **Next step** true. If the chat stops, the next one goes on from there and the user doesn't have to repeat anything.

```markdown
# <Report name>: plan

**Status:** talking it through
**Next step:** 3. Ideation, question 4

## Purpose
Who reads it, how often, and what they decide with it.

## Data
Where it comes from. What's wrong with it, and what we do about each problem.
Tables and how they connect.

How new data arrives: · Who may see what:

## Rules from the user
Their own formulas, calendar, words. Copied exactly. From `my-rules.md`, or only for this report. Known number to compare with, and the result:

## Numbers
| Name | What it means exactly | Compared with | Value in the design | Value in the report |

## Pages
| Page | Question it answers | Visuals |

## Choices
What the user likes (colours, logo, pictures): · Design chosen, and why: · Deneb: yes/no · HTML Content: yes/no · Seen on: · Page size:

## Wireframes and designs shown
| File | Name | Layout or look, main chart | Pool lines | What the user said |

## On the pages so far
| Page | Pool lines on it | Added, moved or left out while building |

## Left out
What we decided against, and why.

## Decisions
Date, what, why. Newest first.
```

Talk it through. Ask a few questions at a time, not all at once, and skip what you already know. Suggest an answer each time, so the user can just say yes.

**About the purpose**

1. Who reads it, and how often?
2. What do they decide or do after reading it?
3. Which 3 to 5 numbers matter most? What does each one mean exactly (with tax? without returns?)
4. What does good look like: a target, last year, the average?
5. **Their own rules.** Ask it like this, and give the examples, because people often don't know that theirs are special: "Do you have anything I must follow? For example your own DAX or Excel formulas, a year that doesn't start in January, weeks instead of months, other free days, or fixed words and colours. Paste it here, give me a file, or just say no." Then follow [the user's own rules](#the-users-own-rules).
6. How do they want to split it: time, place, product, person?
7. How will they see it: laptop, phone, wall screen, PDF? This sets the [page size](design-system/design-your-own.md#page-size).
8. **May everyone see everything?** If not, who sees what? It changes the model, so it can't wait until the end ([security](sharing/security.md)). Are there names or other private data that shouldn't be on the pages, or in the drawings you make?
9. **How does new data arrive?** The same file overwritten, a new file each month, or a database, and how often? It decides how to load it ([data and refresh](data-and-model/data-and-refresh.md)), and no heading may be true for today's data only. Just once? Then keep it simple.

**About the tools** (always ask these before the pool, because they decide what can be built)

Does `my-rules.md` already have a yes or no for these two? Then don't ask again. Say what you'll use.

10. **Use Deneb?** For charts with gradients, glow and exact labels, and for charts Power BI doesn't have. The designed look needs it. Say which charts would use it.
11. **Use HTML Content?** For designed cards, rings, ranked lists and findings in words. The designed look needs it. Say what it would add here.

Ask 10 and 11 separately. Explain that Desktop downloads both visuals and that some companies block them, and ask whether the readers may use them. If they say no to one or both, the report can still look rich: [what to build with what](design-system/orchard.md). Say honestly what's lost: less freedom in the charts, and numbers in the drawn cards can't be copied. **If they say yes, really use them**: don't fall back to default cards and bar charts because it's easier.

**Don't ask about looks here, and show no pictures.** What's on the page comes first. Looks come after the user picked a wireframe ([when](#4-agree-the-plan)). Does the user bring up colours, a logo or pictures now? Write it in `plan.md` and go on.

**One yes answers one question.** If you ask two different things at once, a "yes" or a clicked button may answer only one. Ask the other one again.

### The user's own rules

**Read `my-rules.md` first**, if it's in the main folder, next to `CLAUDE.md`. Then don't ask what it already says. Show in two or three lines what you took from it.

- **Where they go:** rules for every report in `my-rules.md`, rules for this report in `plan.md` under **Rules from the user**, in the user's words. Not sure? Ask: "Only this report, or all of them?" No file yet? Make it from [my-rules-template.md](my-rules-template.md) when there's a first rule for all reports. Never make the user fill in a form.
- **Their formula is used exactly as it is.** Change only the names of tables and columns, and say so. Does it look wrong or slow? Say why, show what it gives and what you'd do, and let them choose. Never change it quietly, and write down what they chose.
- **Not DAX but Excel, SQL or words?** Write it in DAX, then say in one plain sentence what it does, and ask if that's right.
- **Ask for one number they know:** "What was your revenue in March 2025?" Compare it as soon as the measure exists. Not the same? Stop and find out why, before making any page. They don't know one? Write in the plan that it wasn't compared.
- **Another calendar:** follow [calendars.md](data-and-model/calendars.md). The usual "last year" formulas give wrong numbers for a year in weeks.
- **Their rules win over this kit**, also for looks and words. Two exceptions: if a rule would mislead the reader, such as an axis that doesn't start at zero, say so first and let them decide. And what you must not do for safety stays: no passwords in files, no changes to their original files.
- **A new wish changes a formula or number they gave you?** Ask **before** changing anything: "This replaces your own formula, and the main number goes from 21% to about 17%. Only in this report, everywhere, or keep yours?" Others may already use that number. Then save a version, say exactly how it counts now, and check the target: 18% set for the old formula may be too easy for the new one.
- **Any other two rules that don't fit together?** What the user says in the chat now wins over the file. Do it, then ask if the file should change too.
- **Words they don't want:** search for them before showing a page, also in the report's name ([how](project-files/checking-and-tools.md#search-for-words)). If the name of the report uses such a word, ask for another name before building.
- **Add-on visuals:** after a yes or no to Deneb and HTML Content, ask if it counts for all reports. If so, write it in `my-rules.md`.

### A second report

Read the first one's plan. What's already decided stays, such as the cleaning, the readers and who may see what: say so in two or three lines and ask only what's new.

- **The look:** after the wireframe is picked, ask: "Shall it look like your first report?" Suggest yes if the same people read both. Then the 3 or 4 designs are variations on that look.
- **Colours mean the same in both.** If red is "over the target" in the first one, it can't be "worse than average" in the second, because then something is always red. No target for the new number? Ask for one. They don't have one? Use red only for the worst, and say on the page what it means.

### Then bring ideas of your own

- Suggest 3 to 5 questions the data can answer that the user didn't ask for. Choose ones that could change a decision.
- Say what the data **can't** answer, and what would be needed.
- Say what you'd leave out. Most first ideas have too many charts.

## 4. Agree the plan

**Show wireframes, then designs**, if you can write files. Follow [design-your-own.md](design-system/design-your-own.md):

1. **Settle the numbers first:** every data problem that changes a number, and what each number means.
2. **Make a pool:** 20 to 40 charts and KPIs that this data can show and Power BI can build, with real numbers ([how](design-system/design-your-own.md#1-make-a-pool-from-the-data), [what can be built](design-system/parts-list.md)). Agree the pages.
3. Show **3 or 4 wireframes** of the first page: outlines only, boxes with names, to show what's on it and where. Nothing about looks ([how](design-system/design-your-own.md#2-show-wireframes)). **Nothing outside the pool is ever shown.**
4. **Now ask about looks, in one short question:** "Do you have company colours, a logo, or pictures of dashboards or websites you like? If not, I'll start from the subject." It's fine if they have none. Offer a plain [style](design-system/design-system.md#pick-a-style) only if they want something simple.
5. Show **3 or 4 different designs** of the wireframe the user picked, made from their own data. **Never show the kit's sample pictures** (Midnight, Aurora, Harbour, Paper, Rooms, the range): they're for you, to see how good it should be.
6. **Show the plan and ask for one clear yes.** See below.

At 3 and 5 the user picks one, mixes parts, or says **regenerate**. Then make 3 or 4 new ones, as often as they like. Wireframes for the other pages come later, [one page at a time](design-system/design-your-own.md#8-make-the-next-pages-one-at-a-time).

Can't write files? Draw the wireframes in text, and describe the designs in words.

**The yes to build.** Choosing a design isn't yet a yes to everything. Show a short version of the plan in the chat:

- the chosen design
- the numbers: what each one means, and its value
- their own rules, and how you understood them
- what's done about each data problem
- the pages and their questions
- who may see what, and how new data arrives

Then ask: **"Shall I build this?"** This is the only yes needed for the first page. Later pages need only their wireframe chosen.

- One question for each page. Two to four pages is enough for most reports. Build each page from its wireframe and the chosen design, with [working parts](design-system/design-your-own.md#9-how-to-build-it), or start from the [plain pages](design-system/layouts.md) if the user chose those.
- Check that targets and real numbers are on the same scale. If one is three times the other, ask.
- Every data problem needs a decision from the user when it changes a number: leave out the returns, or count them? Don't decide quietly, and ask before making the pool.

**Wait for a clear yes.** Then change the status and the next step.

## 5. Build

Work in `Outputs/<report name>/`, with every file in [its own place](#where-files-go), and in this order. Check each part before the next one, because a wrong number is harder to find later.

| | Part | How | Done when |
| --- | --- | --- | --- |
| 1 | Data | [Loading](data-and-model/data-and-refresh.md), [cleaning](data-and-model/data-checks.md#fix-it-in-power-query), [star schema](data-and-model/star-schema.md) | Row counts and totals match the source |
| 2 | Relationships and date table, and roles if not everyone may see everything | [Star schema](data-and-model/star-schema.md), [roles](sharing/security.md) | The model check says OK, and each role shows only its own rows |
| 3 | Measures | [Common measures](data-and-model/common-measures.md), [writing DAX](data-and-model/modeling-and-dax.md) | Each was run and compared with the source, **and with the value in the design**. [Not the same?](#when-a-number-differs-from-the-design) |
| 4 | An [empty report](project-files/checking-and-tools.md#start-a-new-project), then the look: page size, theme, colours, background | [`look.json` and `make-theme.ps1`](design-system/design-your-own.md#9-how-to-build-it), or a [ready style](design-system/design-system.md#put-it-on-a-report) | The script prints no `CHECK:`. Run it again after adding Deneb charts, so they get the colours too |
| 5 | First page only. Look at it in Desktop, do the [short review](design-system/review.md), show it, and change it until the user is happy | [Build the design](design-system/design-your-own.md#9-how-to-build-it), [parts to copy](design-system/signature.md), or plain [ready-made pages](design-system/layouts.md), [swapping fields](design-system/layouts.md#swap-the-fields), [writing visuals](report/writing-visuals.md) | `validate` gives no errors, and the model check with `-Report` finds every field. No fixed colours without a reason |
| 6 | Each next page: look at what the finished pages have, show 3 or 4 wireframes, build the chosen one | [One page at a time](design-system/design-your-own.md#8-make-the-next-pages-one-at-a-time) | The [short review](design-system/review.md) is done, and the user saw it in Desktop |

**Save a version** before parts 5 and 6, before each review, and before any big change. It takes a few seconds, and a page that worked can always come back ([how](project-files/checking-and-tools.md#save-a-version-and-go-back)):

```powershell
& "kit/tools/save-version.ps1" "Outputs/Sales" -Note "before page 2"
```

**Before you edit while the report is open in Desktop,** ask: "Did you change anything in Desktop that isn't saved?" If so, let the user save, then read the files again. Otherwise their work is lost, or overwrites yours.

### Where files go

```
Outputs/
  Sales/                   only the report. Copy this folder to share it
    Sales.pbip             the file the user opens
    Sales.Report/
    Sales.SemanticModel/
  _work/
    findings.md            problems met, for all reports
    Sales/                 the same name as the report's folder
      plan.md
      planning/            pool.md, wireframes-1.html, designs-1.html
      look/                look.json, background templates, the theme files the script makes
      review/              pictures, in a folder for each page: page 1/before, page 1/after
      versions/            zips made by save-version.ps1
```

- A `.gitignore` made by Desktop stays next to the `.pbip`.
- Rename or move the report's folder? Do the same with its folder in `_work`, or the scripts won't find the look and the versions.
- Scripts and try-outs you make yourself go in a temporary folder, not here.
- An older report can have `plan.md` and the other files in its own folder. That still works. Move them only if the user wants that, and all at once.

### When a number differs from the design

The numbers in the design were worked out from the source files, and the measures work them out again in the model. If both agree, that's a good check. If not, **stop before making the page**: find out which one is wrong, such as returns counted twice, a missing link or another period. Was the design wrong? Tell the user, because they chose it with that number, and check every sentence that used it.

Don't guess a name or JSON. Look it up in [index.md](index.md).

## 6. Check

In this order. Numbers come last too, because a fix can change them.

1. **Files:** `powerbi-report-author validate "<Name>.pbip"` gives no errors, and the [model check](project-files/checking-and-tools.md#check-the-semantic-model) says OK.
2. **The [full review](design-system/review.md):** as an analyst, then as a designer, on pictures of every page with data. It includes:
   - the [page checklist](report/page-design.md#check-before-finishing) and the [design checklist](design-system/design-system.md#check-before-finishing)
   - each page next to its wireframe and the design the user agreed. It should look as good, not like a simpler copy
   - the 5-second test: can a reader answer the page's question?
3. **The [stress test](design-system/review.md#4-the-stress-test):** [every choice](project-files/checking-and-tools.md#try-every-choice) as text with one query, then pictures of a few: the smallest item, two at once, no data, the first period, long names, the longest text, the shortest and the longest period. Will new data come? Then also [try it with new data](project-files/checking-and-tools.md#try-it-with-new-data).
4. **Try it:** slicers, drill-through, the Back button, and roles if there are any.
5. **The numbers, after the last fix.** Work out the main totals from the source files, without Power BI, and compare them with the measures. Write both in `plan.md`.

Something failed? Fix it, then do step 1 again, and what the fix touched. Changed a measure, a table or a filter? Then step 5 too. Say what you didn't check.

**Tried on 2026-12-13** in an empty folder, by the AI that wrote these steps, which also played the user. From messy files: three pages, with every total equal to the source. From a project without relationships: the data came along, and adding the links fixed the numbers. Starting from only an idea wasn't tried. Steps 3 to 6 were improved on 2026-12-14, and haven't been tried from start to end since.

## 7. Show it and improve it

- Show the pages, say what they tell, and name the weakest part yourself.
- Ask what to change. Update `plan.md` when a decision changes.

## 8. Finish

- Add each new problem, with its cause and fix, to `Outputs/_work/findings.md`. Not to the one in `kit/`: a newer kit replaces that. Copy the headings of [findings.md](findings.md). Tell the user which ones would help other projects, so they can go into the master copy of the kit.
- Look at the [folders](#where-files-go): is everything in its place? Move what isn't. Ask before deleting anything.
- Save a last version: `save-version.ps1 ... -Note "finished"`.
- Add a line to the log in `CLAUDE.md`.
- Set the status in `plan.md` to what's true: finished, or what's left.
- Tell the user what only they can do: publish it, set up refresh and choose who sees it ([publishing](sharing/publishing.md)).
