# Brings a newer kit into a project that has an older one. Run it from the NEWER kit:
#   & "C:\PowerBI-Kit\kit\tools\update-kit.ps1" "C:\Reports\Sales"
# Keeps: the log in CLAUDE.md, the user's my-rules.md, the reports in Outputs, and problems the project wrote in kit/findings.md.
# The old kit is saved first, as kit-before-<date>.zip in the project.
param([Parameter(Mandatory)][string]$Project)
$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem
$kit = (Resolve-Path "$PSScriptRoot/../..").ProviderPath.TrimEnd('\'); $to = (Resolve-Path -LiteralPath $Project).ProviderPath.TrimEnd('\')
$utf8 = New-Object Text.UTF8Encoding $false
if ($kit -eq $to) { "That's this same kit. Give the folder of the project to update."; exit 1 }
# Until 2026-12-14 the folder was called "knowledge base"
$hasOld = Test-Path -LiteralPath "$to\knowledge base\start-here.md"; $hasNew = Test-Path -LiteralPath "$to\kit"
if ($hasOld -and $hasNew) { "Both 'kit' and 'knowledge base' exist in $to. Move or rename 'kit' first. Nothing was changed."; exit 1 }
if (-not ($hasOld -or (Test-Path -LiteralPath "$to\kit\start-here.md")) -or -not (Test-Path -LiteralPath "$to\CLAUDE.md")) { "There's no older kit in $to. For a new project, just copy the files: see new-computer.md."; exit 1 }
$parts = 'kit', 'knowledge base', '.claude\skills\power-bi-report', 'CLAUDE.md', 'AGENTS.md', 'GEMINI.md'
function Get-Files($base) { foreach ($p in $parts) { if (Test-Path -LiteralPath "$base\$p") { Get-ChildItem -LiteralPath "$base\$p" -Recurse -File -Force | Where-Object { $_.FullName -notmatch '\\\.pbi\\(cache\.abf|localSettings\.json)$' } | ForEach-Object { $_.FullName.Substring($base.Length + 1) } } } }
$new = @(Get-Files $kit); $old = @(Get-Files $to)
# 1. Save the old kit
$zipName = "kit-before-{0:yyyy-MM-dd-HHmmss}.zip" -f (Get-Date); $zip = [IO.Compression.ZipFile]::Open("$to\$zipName", 'Create')
try { foreach ($f in $old) { [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, "$to\$f", $f.Replace('\', '/')) } } finally { $zip.Dispose() }
"Saved the old kit: $zipName"
if ($hasOld) {
    try { [IO.Directory]::Move("$to\knowledge base", "$to\kit") } catch { "STOPPED: can't rename 'knowledge base'. Close programs that use files in it, then run this again."; exit 1 }
    $old = @($old | ForEach-Object { $_ -replace '^knowledge base\\', 'kit\' })
    "Renamed the folder 'knowledge base' to 'kit'"
    $says = @(Get-ChildItem -LiteralPath $to -Recurse -File -Include *.md, *.ps1 -ErrorAction SilentlyContinue | Where-Object { $_.FullName -notlike "$to\kit\*" -and $_.FullName -notlike "$to\.claude\*" -and $_.DirectoryName -ne $to } | Where-Object { [IO.File]::ReadAllText($_.FullName) -match 'knowledge base[/\\]' })
    if ($says) { "LOOK: these files still say 'knowledge base/'. It's 'kit/' now:"; $says | ForEach-Object { "  $($_.FullName.Substring($to.Length + 1))" } }
}
# 2. Problems this project found itself move to Outputs/_work/findings.md. Until 2026-12-14 that file was in Outputs itself
$f = "$to\Outputs\_work\findings.md"
if ((Test-Path -LiteralPath "$to\Outputs\findings.md") -and -not (Test-Path -LiteralPath $f)) {
    [void](New-Item -ItemType Directory -Force "$to\Outputs\_work"); Move-Item -LiteralPath "$to\Outputs\findings.md" $f
    "Moved Outputs/findings.md to Outputs/_work/findings.md"
}
$rows = { param($f) if (Test-Path -LiteralPath $f) { [IO.File]::ReadAllLines($f) | Where-Object { $_ -match '^\| \d{4}-\d\d-\d\d \|' } } }
$key = { param($r) ($r -split '(?<!\\)\|')[2].Trim() }
$known = @(& $rows "$kit\kit\findings.md" | ForEach-Object { & $key $_ })
$own = @(& $rows "$to\kit\findings.md" | Where-Object { $known -notcontains (& $key $_) })
if ($own) {
    [void](New-Item -ItemType Directory -Force "$to\Outputs\_work")
    $text = if (Test-Path -LiteralPath $f) { [IO.File]::ReadAllText($f).TrimEnd() } else { "# Findings in this project`n`n| Date | What you see | Cause | Fix |`n| --- | --- | --- | --- |" }
    $have = @(& $rows $f | ForEach-Object { & $key $_ }); $add = @($own | Where-Object { $have -notcontains (& $key $_) })
    if ($add) { [IO.File]::WriteAllText($f, $text + "`n" + ($add -join "`n") + "`n", $utf8) }
    "Moved to Outputs/_work/findings.md: $($add.Count) problems this project wrote down (or that newer kits left out)"
}
# 3. The new CLAUDE.md, with this project's log
$split = { param($t) $i = [regex]::Match($t, '(?m)^## Log\s*$'); if ($i.Success) { $t.Substring(0, $i.Index); $t.Substring($i.Index) } else { $t; "" } }
$n = @(& $split ([IO.File]::ReadAllText("$kit\CLAUDE.md"))); $o = @(& $split ([IO.File]::ReadAllText("$to\CLAUDE.md")))
$log = @($o[1] -split "\r?\n" | Select-Object -Skip 1 | Where-Object { $_.Trim() -and $_ -notmatch '^(After every decision or change|Decisions about a report go in)' })
# 4. Copy
foreach ($f in $new) { [void](New-Item -ItemType Directory -Force (Split-Path "$to\$f")); Copy-Item -LiteralPath "$kit\$f" "$to\$f" -Force }
[IO.File]::WriteAllText("$to\CLAUDE.md", ($n[0] + $n[1].TrimEnd() + "`n" + $(if ($log) { "`n" + ($log -join "`n") + "`n" })), $utf8)
"Updated: $($new.Count) files. Kept $($log.Count) lines of the log"
$extra = @($old | Where-Object { $new -notcontains $_ })
if ($extra) { "LOOK: these aren't in the new kit and were left alone. Delete them if you didn't make them:"; $extra | ForEach-Object { "  $_" } }
"LOOK: did you add your own rules to CLAUDE.md? They're in the zip. Put them in my-rules.md, which updates never touch."
