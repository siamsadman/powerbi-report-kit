---
name: power-bi-report
description: Plan, build, review, fix or improve a Power BI report or dashboard saved as a PBIP folder, starting from an idea, Excel or CSV files, or an existing Power BI file. Designs each dashboard for its own subject and shows wireframes first, then different designs to choose from. Use when asked for a Power BI report, dashboard, page, visual, measure, data model, theme, wireframe, mock-up, or to make a report look better.
---

# Power BI report

1. Read `CLAUDE.md` if it isn't loaded yet, and `my-rules.md` next to it, if it exists: the user's own formulas, calendar and rules.
2. **New report:** follow `kit/start-here.md` from step 1, in order. Don't build before the user agrees the plan.
   - **Design is part of the job.** Read `kit/design-system/design-your-own.md` in full and look at its pictures before you design anything. The pictures are for you: never show them to the user to choose from. There is no house style and no forbidden one: one of the first wireframes is a full dashboard (menu on top or at the side), and one of the first designs is rich like Midnight, Aurora or Harbour. The others are really different.
   - **Make the pool first:** 20 to 40 charts and KPIs that this data can show and that built-in visuals, HTML Content or Deneb can build, with real numbers. Never show the user anything outside it.
   - **Then 3 or 4 wireframes** of the first page: outlines only, boxes with names for what's on it and where, nothing about looks, made with `kit/design-system/wireframes.html`.
   - **Only then ask about looks** (colours, logo, pictures they like), not before the wireframe is picked.
   - **Then 3 or 4 designs** of the wireframe the user picked. Same places, really different looks, not one design in several colours. Take the look from the subject, the reader and the pictures the user likes.
   - If the user says "regenerate", make 3 or 4 new ones of the same step that weren't shown before. Repeat as often as they ask.
   - **One yes for everything:** show the chosen design with the short plan (numbers, data decisions, pages), then ask "Shall I build this?"
   - After a yes, build the first page and show it. **Make the wireframes for each next page just before building it**, from what's really on the finished pages. Build it in the same design.
   - **Review every page** after building it, and all pages at the end: follow `kit/design-system/review.md`. Every page has a title and a subtitle.
   - **Keep `plan.md` up to date** from the first answer, and **save a version** before each page and review.
3. **Existing report in `Outputs/`:** read its plan, `Outputs/_work/<report name>/plan.md`, then go on from the step it names. If the user says "regenerate" or picks a wireframe or design, follow "When the user answers" in `design-your-own.md`.
4. **"Review my report", or something small looks off:** work on a copy if it isn't in `Outputs/`, and follow `kit/design-system/review.md`. The look and layout stay.
5. **Give an existing report a new look:** work on a copy (or save a version first), follow `design-your-own.md`, and show wireframes and designs first. If the user likes the layout, skip the wireframes. Keep its numbers and measures the same.
6. **A small fix or question:** find it in `kit/index.md`, open only that file, make the change, then do step 6 of `start-here.md` for what you changed.

All the steps and rules are in those files. Don't repeat or change them here.
