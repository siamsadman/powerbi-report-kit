# Saves a picture of every page of the report that's open in Power BI Desktop.
# Use: & "kit/tools/page-pictures.ps1" -Name Sales -Out "Outputs/_work/Sales/review/page 1/before"
# Name the folder after the page and the state, and use the same folder when you take pictures again: they replace the old ones.
# -Reload first loads changed report files into Desktop. It stops if the user has unsaved changes there, because they'd be lost.
# Model changes (measures, tables) aren't reloaded: close the project and open it again.
# Needs Microsoft's free command-line tool, not an MCP server: npm install -g @microsoft/powerbi-desktop-bridge-cli
param([string]$Name = "", [Parameter(Mandatory)][string]$Out, [switch]$Reload, [switch]$Force, [ValidateRange(1, 3)][int]$Scale = 1)
try { [Console]::OutputEncoding = [Text.Encoding]::UTF8 } catch { }
if (-not (Get-Command powerbi-desktop -ErrorAction SilentlyContinue)) { "The tool powerbi-desktop isn't installed. Ask the user, or ask them for a screenshot of every page."; exit 1 }
function Get-Open { $j = (powerbi-desktop status 2>$null | Out-String); if ($j) { @(($j | ConvertFrom-Json).instances | Where-Object { $_.currentFilePath -and [IO.Path]::GetFileName($_.currentFilePath) -like "$Name*" }) } }
$open = @(Get-Open)
if ($open.Count -ne 1) { "Found $($open.Count) open reports whose name starts with '$Name'. Open the .pbip in Desktop, or use -Name."; $open | ForEach-Object { "  $($_.currentFilePath)" }; exit 1 }
$id = $open[0].pid
if ($Reload) {
    # Right after a reload Desktop always says there are unsaved changes, so remember which reloads were ours
    $mark = Join-Path ([IO.Path]::GetTempPath()) "page-pictures-$id-$((Get-Process -Id $id).StartTime.Ticks).txt"
    if ($open[0].hasUnsavedChanges -and -not (Test-Path $mark) -and -not $Force) { "STOP: this report has changes in Desktop that aren't saved, maybe made by the user. Ask them to save or drop them. Then run it again, with -Force if they said they can go."; exit 1 }
    if ($open[0].hasUnsavedChanges) { "LOOK: changes made in Desktop since the last reload, and not saved, are gone now." }
    powerbi-desktop reload --pid $id 2>$null | Out-Null
    if ($LASTEXITCODE) { "Desktop couldn't reload the report. Close it and open it again."; exit 1 }
    [IO.File]::WriteAllText($mark, ""); Start-Sleep -Seconds 5; $open = @(Get-Open)
}
if (-not @($open[0].pages | Where-Object { $_ }).Count) { "No pages found, so no pictures were taken. Is Desktop still loading? Then try again in a minute. Otherwise: the .pbip and its .Report folder must have the same name."; exit 1 }
# The first visit only wakes up the charts
foreach ($p in $open[0].pages) { $wake = Join-Path ([IO.Path]::GetTempPath()) 'page-wake.png'; powerbi-desktop screenshot $p.id --pid $id --scale 1 --output $wake 2>$null | Out-Null; Start-Sleep -Seconds 8; Remove-Item $wake -ErrorAction SilentlyContinue }
[void](New-Item -ItemType Directory -Force $Out); $n = 0; $bad = 0
foreach ($p in $open[0].pages) {
    $n++; $file = Join-Path (Resolve-Path $Out).Path ("{0}-{1}.png" -f $n, ($p.displayName -replace '[\\/:*?"<>|]', '-')); $last = ""; $same = 0; $ok = $false
    # A picture taken too early shows empty charts, so it's taken again until three in a row are the same
    foreach ($try in 1..12) {
        powerbi-desktop screenshot $p.id --pid $id --scale $Scale --output $file 2>$null | Out-Null
        $now = if (Test-Path $file) { (Get-FileHash $file).Hash } else { "" }
        $same = if ($now -and $now -eq $last) { $same + 1 } else { 0 }; if ($same -ge 2) { $ok = $true; break }
        $last = $now; Start-Sleep -Seconds 5
    }
    if ($ok) { "$file" } else { $bad++; "LOOK: $file was still changing, or couldn't be taken" }
}
"Look at each picture. An empty chart means: take them again."
if ($bad) { exit 1 }
