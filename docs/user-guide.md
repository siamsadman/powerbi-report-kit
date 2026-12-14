# User guide

How to make a report with the kit, from your side. You don't need to know Power BI's formulas or files: you talk with your AI assistant, and it does the work.

Not installed yet? See [What you need](../README.md#what-you-need) first.

- [Before you start](#before-you-start)
- [Your first report, step by step](#your-first-report-step-by-step)
- [After the report is finished](#after-the-report-is-finished)
- [Useful sentences](#useful-sentences)
- [Your own rules](#your-own-rules)
- [When something goes wrong](#when-something-goes-wrong)
- [Where your files are](#where-your-files-are)

## Before you start

It goes better if you know these four things. A rough answer is enough.

1. **Who reads the report,** and what do they decide with it?
2. **Which 3 to 5 numbers matter most?**
3. **What is good?** A target, last year, or the average?
4. **One number you already know is right,** such as last March's revenue. The AI uses it to check its formula.

Put your Excel or CSV files in a folder next to `CLAUDE.md`, such as `Data`. Do you have a Power BI file (`.pbix`)? Open it in Power BI Desktop and choose **File > Save as > Power BI project files (.pbip)**. The AI works on a copy, never on your original.

## Your first report, step by step

Open the folder in your AI assistant and write:

```text
Read CLAUDE.md in this folder and follow it. I want to start a new Power BI report.
Ask me your questions first, and don't build anything until I agree the plan.
```

| Step | What the AI does | What you do |
| --- | --- | --- |
| 1. Questions | Asks about your readers, your numbers and your own rules. It suggests an answer each time | Answer, or say "you decide" |
| 2. Data | Tells you what's wrong in your files, such as double rows | Decide what happens with each problem. It can change your totals |
| 3. Add-ons | Asks if it may use Deneb and HTML Content | Say yes for the richest designs. Does your company block add-ons? Then say no |
| 4. Layouts | Shows 3 or 4 outlines of the first page | Pick one, mix them ("A, but with the table from C"), or say "regenerate" |
| 5. Designs | Shows 3 or 4 looks with your own numbers | The same. Do you have company colours or a logo? Give them now |
| 6. Plan | Shows a short plan and asks if it should build | **Read what each number means.** Then say yes |
| 7. First page | Builds it, and opens or shows it | Look at it in Power BI Desktop, click the filters, and say what to change |
| 8. Other pages | Shows outlines for the next page, then builds it | Pick one each time |
| 9. Final check | Compares the totals with your files and looks at all pages | Check the most important numbers yourself |

If a window says the report has no data, click **Refresh**.

## After the report is finished

**Save it.** Press Ctrl+S in Power BI Desktop.

**New data.** Put the new files where the old ones were, then click **Refresh** in Power BI Desktop. Will new months, shops or products come? Ask once: "Did you try it with new data?"

**Share it.** Choose **Publish** in Power BI Desktop. Your readers usually need a Power BI licence too. The AI can explain this, also how to refresh by schedule, but you do the publishing yourself. ([More](../kit/sharing/publishing.md))

**Change it.** Ask the AI, or change it yourself in Power BI Desktop. If you did something yourself, save it and tell the AI, so it doesn't overwrite your work.

## Useful sentences

| You want | Write |
| --- | --- |
| Other suggestions | "Regenerate" |
| To go on another day | "Read CLAUDE.md, then the plan of the report Sales. Continue from there." |
| To go back | "Show me the saved versions. Go back to the one before page 2." |
| A better-looking report | "Review this report as a designer, and show me what you'd change." |
| To check a number | "How did you work out 21.2%? Compare it with the files." |
| To see other choices | "Show me pictures of the page for last week and for the whole year." |
| A second report | "Make a second report about waiting times. It should look like the first one." |
| Different people to see different data | "Each manager may only see their own shop." |
| Another language | "Make the report in German." |

## Your own rules

Does your year start in July? Do you count weeks? Do you have your own formula for margin, or words you never use? Tell the AI, and say it's for all reports. It saves this in `my-rules.md`, and reads that file before every report. You can also [write it yourself](../kit/my-rules-template.md), in your own words and in any language.

Your formula is used exactly as you gave it. If the AI thinks something is wrong with it, it has to tell you and let you choose.

## When something goes wrong

| Problem | What to do |
| --- | --- |
| The AI builds without asking anything | "Stop. Read kit/start-here.md and begin with step 3." |
| It forgets the steps after a long chat | Start a new chat and write the sentence for going on another day. Everything is in the plan |
| A number looks wrong | Don't go on. Say which number, and what you expected |
| A page looks broken or empty | Click **Refresh**. If that doesn't help, send the AI a picture |
| The report doesn't open | Send the AI the exact error text |
| You don't like a change | "Go back to the version before this change." |
| Windows blocks a script | The AI can run it another way ([how](../kit/project-files/new-computer.md#check-the-computer)) |
| Deneb or HTML Content stays empty | Your company may block add-on visuals. Ask IT, or say "use only built-in visuals" |

Still stuck? Open an issue on GitHub. Please leave out private data.

## Where your files are

```
Data/                      your files (you choose the name)
my-rules.md                your own rules, if you have any
Outputs/
  Sales/Sales.pbip         the report: open this one
  _work/Sales/             the plan, the drawings, pictures and older versions
kit/                       the knowledge base. Leave it as it is
```

To share the report as files, copy the whole folder `Outputs/Sales`. If you've refreshed and saved the report, it also holds your data, in a hidden folder called `.pbi`.

**A newer version of the kit:** don't copy it over the old one. [This script](../kit/project-files/new-computer.md#update-the-kit-in-a-project-that-has-an-older-one) updates it and keeps your reports and rules.
