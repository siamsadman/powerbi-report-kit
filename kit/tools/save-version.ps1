# Saves a report as it is now, so a bad change can be undone. Takes a few seconds.
# Save:    & "kit/tools/save-version.ps1" "Outputs/Sales" -Note "before page 2"
# List:    & "kit/tools/save-version.ps1" "Outputs/Sales" -List
# Go back: & "kit/tools/save-version.ps1" "Outputs/Sales" -Restore "2026-12-14 1530"
# Versions are zip files in Outputs/_work/<report name>/versions. The loaded data isn't in them.
# Going back first saves how it is now, so that can be undone too. plan.md, the pool and the drawings stay as they are.
param([Parameter(Mandatory)][string]$Folder, [string]$Note = "", [switch]$List, [string]$Restore)
$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem
$root = (Resolve-Path -LiteralPath $Folder).ProviderPath.TrimEnd('\'); $side = Join-Path (Split-Path $root) "_work\$(Split-Path $root -Leaf)"
# The plan, look and versions are in Outputs/_work/<report name>. Older reports have them in their own folder
$apart = (Test-Path -LiteralPath $side) -or -not ('plan.md', 'versions', 'look', 'look.json' | Where-Object { Test-Path -LiteralPath (Join-Path $root $_) })
$work = if ($apart) { $side } else { $root }; $dir = Join-Path $work "versions"
$hasLook = $apart -or (Test-Path -LiteralPath (Join-Path $root "look"))
$projects = @(Get-ChildItem -LiteralPath $root -Filter *.pbip -File)
if (-not $projects) { "No .pbip file in $root. Give the report's own folder, such as Outputs/Sales."; exit 1 }
# Every file of the report: where it is, and its name in the zip. Working files get _work/ in front when they're in their own folder
function Get-Mine {
    foreach ($b in @(@{ at = $root; as = "" }) + $(if ($apart -and (Test-Path -LiteralPath $work)) { @{ at = (Resolve-Path -LiteralPath $work).ProviderPath; as = "_work/" } })) {
        foreach ($f in Get-ChildItem -LiteralPath $b.at -Recurse -File -Force) {
            $rel = $f.FullName.Substring($b.at.Length + 1).Replace('\', '/')
            if ($rel -notmatch '^(versions|review)/' -and $rel -notmatch '/\.pbi/(cache\.abf|localSettings\.json)$') { [pscustomobject]@{ path = $f.FullName; name = $b.as + $rel } }
        }
    }
}
# Where a file from a zip belongs. Nothing for files that don't go back: the plan, the pool and the drawings
function Get-Place([string]$name) {
    if ($name -match '(^|/)\.\.(/|$)') { return }
    if ($name -match '^([^/]+\.pbip|[^/]+\.(Report|SemanticModel)/.+)$') { return Join-Path $root $name.Replace('/', '\') }
    $rel = $name -replace '^_work/', ''
    if ($rel -match '^(look\.json|backdrop[^/]*\.svg)$' -and $hasLook) { $rel = "look/$rel" }
    if ($rel -match '^(look/.+|look\.json|backdrop[^/]*\.svg)$') { Join-Path $work $rel.Replace('/', '\') }
}
function Get-Versions { if (Test-Path -LiteralPath $dir) { Get-ChildItem -LiteralPath $dir -Filter *.zip -File | Sort-Object Name -Descending } }
function Save-Now([string]$why) {
    [void](New-Item -ItemType Directory -Force $dir)
    $name = ("{0:yyyy-MM-dd HHmmss} {1}" -f (Get-Date), ($why -replace '[\\/:*?"<>|\[\]]', '-')).Trim(); $file = Join-Path $dir "$name.zip"
    $zip = [IO.Compression.ZipFile]::Open($file, 'Create'); $n = 0
    try {
        foreach ($f in Get-Mine) { [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $f.path, $f.name); $n++ }
    } finally { $zip.Dispose() }
    "Saved: $name ($n files)"
}
if ($List) { $v = @(Get-Versions); if ($v) { $v | ForEach-Object { $_.BaseName } } else { "No versions yet in $dir. Was the report's folder renamed or moved? Then do the same with its folder in _work." }; exit 0 }
if (-not $Restore) { Save-Now $Note; exit 0 }

$pick = @(Get-Versions | Where-Object { $_.BaseName.StartsWith($Restore) })
if ($pick.Count -ne 1) { "Found $($pick.Count) versions that start with '$Restore'. Write more of the name. All versions:"; Get-Versions | ForEach-Object { "  $($_.BaseName)" }; exit 1 }
foreach ($p in $projects) {
    if (Get-Process PBIDesktop -ErrorAction SilentlyContinue | Where-Object { $_.MainWindowTitle -like "$([WildcardPattern]::Escape($p.BaseName))*" }) { "$($p.BaseName) is open in Power BI Desktop. Ask the user to save or close it first, then run this again."; exit 1 }
}
# Only the report itself goes back: project, pages, model, look and background
$zip = [IO.Compression.ZipFile]::OpenRead($pick[0].FullName)
try {
    $old = @($zip.Entries | Where-Object { Get-Place $_.FullName })
    if (-not ($old | Where-Object { $_.FullName -match '\.Report/' })) { "That version has no report in it. Nothing was changed."; exit 1 }
    Save-Now "before going back"
    foreach ($f in @(Get-Mine)) { if (Get-Place $f.name) { Remove-Item -LiteralPath $f.path -Force } }
    foreach ($e in $old) {
        $to = Get-Place $e.FullName; [void](New-Item -ItemType Directory -Force (Split-Path $to))
        [IO.Compression.ZipFileExtensions]::ExtractToFile($e, $to, $true)
    }
} finally { $zip.Dispose() }
# Page folders that are empty now would show up as broken pages
Get-ChildItem -LiteralPath $root -Recurse -Directory -Force | Where-Object { $_.FullName -match '\.(Report|SemanticModel)\\' } | Sort-Object { $_.FullName.Length } -Descending | Where-Object { -not (Get-ChildItem -LiteralPath $_.FullName -Force) } | ForEach-Object { Remove-Item -LiteralPath $_.FullName }
"Went back to: $($pick[0].BaseName). Open it in Desktop, select Refresh now if data is missing, and write in plan.md that you went back."
