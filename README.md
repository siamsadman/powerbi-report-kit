<p align="center">
  <img src="docs/pictures/banner.png" alt="Report Kit for Power BI. Start with an idea, end with a report you'd be proud to show. One page that changes from an outline into a finished dashboard" width="100%">
</p>

<h1 align="center">Report Kit for Power BI</h1>

<p align="center">
  <b>Tell your AI assistant what you want to know. Get a finished Power BI report.</b><br>
  It asks the right questions, shows you layouts and designs to choose from, builds the report, and checks the numbers.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/version-0.9-blue" alt="Version 0.9">
  <img src="https://img.shields.io/badge/licence-MIT-green" alt="Licence: MIT">
  <img src="https://img.shields.io/badge/Windows-Power%20BI%20Desktop-F2C811" alt="Needs Windows and Power BI Desktop">
  <img src="https://img.shields.io/badge/tested%20with-Claude%20Code-D97757" alt="Tested with Claude Code">
</p>

<p align="center">
  <a href="#see-a-sample-in-one-minute">See a sample</a> &bull;
  <a href="#the-knowledge-is-built-in">What it knows</a> &bull;
  <a href="#how-it-works">How it works</a> &bull;
  <a href="#start">Start</a> &bull;
  <a href="docs/user-guide.md">User guide</a> &bull;
  <a href="#questions">Questions</a>
</p>

**Who is it for?** People who know their business but aren't Power BI experts. Analysts can use it too, with their own formulas and rules.

**What is it?** A folder with a large Power BI knowledge base, examples and small scripts that your AI assistant reads. You talk with the AI, and it does the work.

## Every report gets its own look

It doesn't fill in a template. It designs each report for its subject.

<table>
  <tr>
    <td colspan="2"><img src="kit/design-system/previews/Midnight.jpg" alt="A dark sales dashboard with cards, a line chart, a ring and a ranked list" width="100%"><br><b>A shop:</b> are we doing well?</td>
  </tr>
  <tr>
    <td width="50%" valign="top"><img src="docs/pictures/shelter.jpg" alt="Coloured bands that show when an animal shelter had no room" width="100%"><br><b>An animal shelter:</b> when was it full?</td>
    <td width="50%" valign="top"><img src="docs/pictures/clinic.jpg" alt="Late visits by clinic, hour and specialty" width="100%"><br><b>Clinics:</b> where do patients wait too long?</td>
  </tr>
  <tr>
    <td width="50%" valign="top"><img src="kit/design-system/previews/Paper.jpg" alt="A year in sales, like a printed report" width="100%"><br><b>The same shop:</b> the year, like a printed report</td>
    <td width="50%" valign="top"><img src="kit/design-system/previews/Orchard.jpg" alt="A full sales dashboard with a green header" width="100%"><br><b>The same shop again:</b> only with what's built into Power BI</td>
  </tr>
</table>

All built in Power BI Desktop. The data is made up.

## The knowledge is built in

An AI that works from memory or a quick web search often guesses. In Power BI, one wrong name is enough to break a report. So this kit brings its own **knowledge base**: 160 guides in plain text, right in the folder.

| What's in it | |
| --- | --- |
| **Formulas** | All 480 DAX and 710 Power Query functions on Microsoft's website. Most have an example that was run in Power BI Desktop, with its result |
| **Visuals** | The exact field and setting names of 58 visual types |
| **Charts and pages** | Ready charts, layouts and complete sample pages to learn from |
| **Design** | How to choose a layout, colours and charts for a subject |
| **Problems met before** | 45 mistakes and how to avoid them |

Why not just let the AI search the web?

- **Less guessing.** It looks up the exact name instead of inventing one.
- **Tested.** What we tried in Power BI Desktop is marked "Tested". Web pages are often old, or disagree with each other.
- **Always at hand.** The AI rarely has to search the web, and everyone gets the same guidance.
- **Open.** You can read every guide, correct it, and add your own rules.

The web still helps with very new features. This version was written for Power BI Desktop 2.160 (November 2026), and a [script](kit/updates/updating.md) shows what has changed at the sources since.

## What it can do

| | |
| --- | --- |
| **Start from what you have** | Excel or CSV files, an existing Power BI report, or only an idea |
| **Clean and connect data** | Finds double rows, odd dates and missing links, and asks before it changes your totals |
| **Follow your rules** | Your own formulas, words, colours and calendar, also a year that starts in July or runs in weeks. Saved once, used in every report |
| **Design** | Layouts and looks to choose from. Say "regenerate" for new ones |
| **Build** | Data model, formulas, pages, filters, drill-through and buttons |
| **Improve a report** | Reviews one you already have, and makes it clearer and better-looking |
| **Limit who sees what** | For example, each manager sees only their own shop |
| **Check** | Main totals against your files, every page as a picture, and texts for every filter choice |
| **Go back** | Saves versions along the way, so a bad change can be undone |
| **Go on later** | Keeps a plan with every decision, so a new chat knows where you stopped |
| **Make the next report** | A second report can take over the look and rules of the first |

The **[user guide](docs/user-guide.md)** shows how to use all this, with sentences you can copy.

## See a sample in one minute

You don't need an AI for this, only Power BI Desktop.

1. Choose **Code > Download ZIP** on this page, and unzip it to a short path, such as `C:\ReportKit`.
2. Open `kit/design-system/orchard/Orchard.pbip`.
3. Click **Refresh**. The data is inside, so there's nothing to connect.

## How it works

1. **It asks.** What do you want to know? Who reads it? What do you decide with it?
2. **It looks at your data** and tells you in plain words what's wrong with it.
3. **You pick a layout** from 3 or 4 outlines.
4. **You pick a design** from 3 or 4 looks, made for your subject.
5. **It builds the report** page by page, and shows you each one.
6. **It checks itself.** It compares the main totals with your files and looks at every page.

Nothing is built before you agree to the plan.

![Four outlines of the same page: menu on top, menu at the side, story first, one big picture](kit/design-system/previews/wireframes.png)

*Step 3: the same page in four layouts.*

![Three designs for an animal shelter: colourful name tags, a chalk board, and a paper register](docs/pictures/three-designs.png)

*Step 4: one layout in three looks, for an animal shelter.*

## What it does with your data

From a real test: 54,882 appointments of five clinics, made up, with mistakes put in on purpose. Before it drew anything, the AI:

- **found the mistakes:** 1,031 rows that were in there twice, 14 test entries, 40 visits at a clinic that isn't on the list, and one status written in many ways. It suggested what to do, and asked.
- **kept the owner's formula** for missed visits exactly as it was given, and compared it with a number the owner knew: 19.6%. It matched.
- **warned** that bars starting at 15% make differences look bigger than they are, and suggested dots instead.
- **never loaded the patient numbers,** because the owner said they're private.

We then worked out 900 numbers of that report separately, straight from the files. All were the same. But the AI also made mistakes: a text that was cut off, and a word the owner didn't want. That's why the kit has a [review step](kit/design-system/review.md), and why you should look too.

## What you need

| | Needed? | What it's for |
| --- | --- | --- |
| Windows and [Power BI Desktop](https://www.microsoft.com/en-us/power-platform/products/power-bi/desktop) (free) | **Yes** | Opens and shows the report |
| An AI assistant that can work with files on your computer, such as Claude Code | **Yes** | Does the work |
| [Node.js](https://nodejs.org) 20 or newer, and two small Microsoft tools (all free) | Recommended | The AI can check the report and look at its pages. Without them, you send it screenshots |
| Deneb and HTML Content, two free add-on visuals | Your choice | Some richer designs. The AI asks you first. If you say no, it uses only what's built into Power BI |

The kit itself needs no installation.

<details>
<summary><b>How to install Power BI Desktop and Node.js</b></summary>

You can also skip this: the AI checks what's missing, and asks before it installs anything.

Open **Command Prompt** from the Start menu and run these one by one. On a work computer, your IT department may have to do it.

1. Power BI Desktop, from the Microsoft Store:

   ```bat
   winget install --id 9NTXR16HNW1T -s msstore
   ```

2. Node.js:

   ```bat
   winget install --id OpenJS.NodeJS.LTS -s winget
   ```

3. Close Command Prompt and open it again. Then the two Microsoft tools:

   ```bat
   npm install -g @microsoft/powerbi-report-authoring-cli
   npm install -g @microsoft/powerbi-desktop-bridge-cli
   ```

Would you rather click? Get Power BI Desktop from the Microsoft Store, and Node.js from [nodejs.org](https://nodejs.org). You still need step 3.

</details>

## Start

1. On this page, choose **Code > Download ZIP**. Unzip it to a short path, such as `C:\Reports\Sales`.
2. Open the folder that has `CLAUDE.md` in it. Put your Excel or CSV files there, in a new folder such as `Data`. No data yet? An idea is enough.
3. Open that same folder in your AI assistant and write:

```text
Read CLAUDE.md in this folder and follow it. I want to start a new Power BI report.
Ask me your questions first, and don't build anything until I agree the plan.
```

Some ways to begin:

- "Here are my sales files. I want to see every Monday which shops need help."
- "I only have an idea: a report about our energy use. Show me with made-up data."
- "This report works, but it looks boring. Make it better."

The AI then checks if something is missing on your computer, and asks before it installs anything. What happens next, step by step: the [user guide](docs/user-guide.md).

Your reports go in the folder `Outputs`. They're normal Power BI projects, so you can open and change them yourself at any time.

## Your data

**The kit runs on your own computer.** It's only a folder: no server, no account and no tracking. Your reports are saved there too, and stay yours if you stop using the kit.

**Your AI assistant is a different matter.** It reads your files to build the report, and most assistants send what they read to their own servers. Check its privacy rules before you use personal or secret data, and ask your company if it's work data.

**Using Git?** Your `Data` and `Outputs` folders and `my-rules.md` are left out, so you don't publish them by accident. Does your data folder have another name? Add it to `.gitignore`.

**Does it work without internet?** The knowledge base does: it's all in the folder. But most AI assistants need a connection themselves.

## Good to know

This is version **0.9**. It works, but it's young.

| Tested | Not tested yet |
| --- | --- |
| Complete reports from shop data and from clinic data, both with typical mistakes in them | Other AI assistants, such as Codex, Gemini or Copilot. The kit has files for them, but nobody has tried |
| Claude Code on Windows 11, with Power BI Desktop 2.160 | Other computers, and Power BI Desktop from the normal installer instead of the Microsoft Store |
| Roles that limit who sees what, in Power BI Desktop | Publishing to the Power BI service |
| Improving a report made with this kit | Improving a report made by someone else, and starting from only an idea |

AI makes mistakes. **Check the important numbers yourself before you share a report.**

## What's inside

| | |
| --- | --- |
| [The steps](kit/start-here.md) | From the first idea to the finished report |
| [Design](kit/design-system/design-your-own.md) | How it makes a new look for each subject |
| [Review](kit/design-system/review.md) | How it checks and improves pages |
| [Problems met before](kit/findings.md) | So your AI doesn't repeat them |
| [Everything else](kit/index.md) | Formulas, data cleaning, charts and project files |

## Questions

**Does it cost anything?** The kit is free, and so is Power BI Desktop. Your AI assistant may need a paid plan. Sharing a report online with others usually needs a Power BI licence.

**Can it improve a report I already have?** Yes. In Power BI Desktop, save it as a Power BI project (`.pbip`) first. The AI works on a copy, so your original stays as it is.

**Will the report still work next month?** Put in the new data and refresh. The AI is told to check that new months and new items, such as another shop, show up by themselves. Ask it: "Did you try it with new data?"

**Can I change the report myself?** Yes, in Power BI Desktop, like any other report. Some charts are made with Deneb. You change those in Deneb's own editor, or you ask the AI.

**Is there something for experts?** If you build models and reports every day, also look at [power-bi-agentic-development](https://github.com/data-goblin/power-bi-agentic-development) and [Microsoft's skills for Fabric](https://github.com/microsoft/skills-for-fabric). They have many more tools for professionals. This kit is about getting from an idea to a good-looking report.

## Something wrong?

Open an issue. Say what you asked, what you got, and which AI you used. A picture helps a lot. **Please don't share private data.**

## How it was made

I (Siam Sadman) led the project: the goal, the process, the design rules, and the tests, where I played the user. Claude, Anthropic's AI assistant, wrote most of the files, guides and scripts in Claude Code, and ran the technical checks. I decided what went in. Commits made with Claude name it as co-author.

## Licence

MIT, see [LICENSE](LICENSE). Parts made by others are listed in [CREDITS.md](CREDITS.md).

This is an independent project. It isn't made, checked or supported by Microsoft. Microsoft and Power BI are trademarks of the Microsoft group of companies.
