# Starting on a new computer or in a new project

## Copy these

| Copy | Needed? |
| --- | --- |
| `CLAUDE.md` | **Yes** |
| `kit/` | **Yes** |
| `.claude/` | Only for the `/power-bi-report` shortcut in Claude Code. It may be hidden, because its name starts with a dot |
| `AGENTS.md`, `GEMINI.md` | Only for other AI tools. They send the tool to `CLAUDE.md` |
| `.gitignore`, `.ignore` | If you use Git. Copy both: `.gitignore` keeps `Data/`, `Outputs/` and `my-rules.md` out of Git, so private data isn't published by accident. Without `.ignore`, the AI's search then skips those folders too (Tested in Claude Code). Want your own reports in a **private** repository? Delete the line `/Outputs/` |

Put them in an empty folder with a short path, such as `C:\Reports\Sales`. Reports go in `Outputs/`, and plans, designs and older versions in `Outputs/_work/`. Both are made when needed.

## Update the kit in a project that has an older one

**Don't copy over it.** That would wipe the project's log and what it learned. Run this from the **newer** kit:

```powershell
& "C:\PowerBI-Kit\kit\tools\update-kit.ps1" "C:\Reports\Sales"
```

It saves the old kit as a zip, keeps the log in `CLAUDE.md`, moves the project's own problems from `findings.md` to `Outputs/_work/findings.md`, and doesn't touch the reports. Until 2026-12-14 the `kit` folder was called `knowledge base`: the script renames it in the project, and lists files that still use the old name. Rules you added to `CLAUDE.md` yourself must be put back by hand. (Tested in PowerShell 7 and 5.1.)

**The other way:** does `Outputs/_work/findings.md` hold problems that other projects can meet too? Add them to `kit/findings.md` in the master copy.

## Check the computer

```powershell
& "kit/tools/check-setup.ps1"
```

If Windows blocks scripts:

```powershell
powershell -ExecutionPolicy Bypass -File "kit/tools/check-setup.ps1"
```

| Missing | Get it | Without it |
| --- | --- | --- |
| Power BI Desktop | Microsoft Store, or [Microsoft's download page](https://www.microsoft.com/en-us/power-platform/products/power-bi/desktop) | Reports can be written but not opened or checked. Windows only |
| Node.js 20 or newer | [nodejs.org](https://nodejs.org) | No report checker |
| Report checker | `npm install -g @microsoft/powerbi-report-authoring-cli` | Mistakes only show up in Desktop |
| Page pictures | `npm install -g @microsoft/powerbi-desktop-bridge-cli` | The AI must use your screenshots for the review |

An AI should ask before installing any of these. At work, the IT department may have to do it.

## Start

**Claude Code:** type `/power-bi-report`, or just ask for a report.

**Any other AI that can read and edit this folder:**

```text
Read CLAUDE.md in this folder and follow it. I want to start a new Power BI report.
Begin with ideation: ask me your questions first, and don't build anything until I agree the plan.

I'm starting with: [an idea / a Power BI project / Excel or CSV files in <folder>]
```

**To go on with a report later:**

```text
Read CLAUDE.md in this folder, then Outputs/_work/<report name>/plan.md. Continue from there.
```

**In a chat without folder access** (Claude chat, a Claude Project): upload `CLAUDE.md`, `start-here.md`, `design-your-own.md`, `review.md`, `data-checks.md`, `wireframes.html`, `parts-list.md`, `signature.md`, `design-system.md`, `range.html` and the pictures in `design-system/previews/`. Do the ideation and the plan there. Save the plan as `Outputs/_work/<report name>/plan.md`, then build with an AI that can use the folder.

If an AI starts building without asking anything, say: "Stop. Go back to the ideation step in `start-here.md`."

## Not tested

Everything was made and tested on one computer, with Desktop from the Microsoft Store. The scripts also look for the normal installer's folder, but that wasn't tested. Other AI tools weren't tested either.

Which file each tool reads was checked on 2026-12-13: Claude Code reads `CLAUDE.md` and [skills in `.claude/skills/`](https://code.claude.com/docs/en/skills). For the others it comes from web articles, not from the makers: Codex, Cursor and GitHub Copilot read `AGENTS.md`, and Gemini CLI reads `GEMINI.md`.
