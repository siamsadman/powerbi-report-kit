# Checks whether this computer has what's needed. Installs and changes nothing.
# Use: & "kit/tools/check-setup.ps1"
. "$PSScriptRoot/find-desktop.ps1"
$bin = Find-DesktopBin
if ($bin) { "OK       Power BI Desktop $((Get-Item (Join-Path $bin 'PBIDesktop.exe')).VersionInfo.ProductVersion)" }
else { "MISSING  Power BI Desktop. Needed to open and check reports" }
$node = Get-Command node -ErrorAction SilentlyContinue
if ($node) {
    $v = (& node --version).TrimStart("v")
    if ([int]$v.Split(".")[0] -ge 20) { "OK       Node.js $v" } else { "OLD      Node.js $v. The report checker needs 20 or newer" }
} else { "MISSING  Node.js 20 or newer. Needed for the report checker" }
if (Get-Command powerbi-report-author -ErrorAction SilentlyContinue) { "OK       powerbi-report-author $(& powerbi-report-author --version) (notes were written with 0.5.0)" }
else { "MISSING  powerbi-report-author, Microsoft's report checker" }
if (Get-Command powerbi-desktop -ErrorAction SilentlyContinue) { "OK       powerbi-desktop $(& powerbi-desktop --version), takes pictures of pages" }
else { "MISSING  powerbi-desktop, Microsoft's tool for page pictures. Without it, the AI needs your screenshots" }
"OK       PowerShell $($PSVersionTable.PSVersion)"
$root = (Resolve-Path "$PSScriptRoot/../..").Path
if ($root.Length -gt 120) { "LOOK     This folder's path is $($root.Length) characters long. Windows can fail on long report paths. Move it somewhere shorter" }
if (Test-Path (Join-Path $root "CLAUDE.md")) { "OK       CLAUDE.md is in place" } else { "MISSING  CLAUDE.md next to 'kit'" }
