# Finds words the user doesn't want in a report, such as "no-show" when their rule says "missed visits". Changes nothing.
# Use: & "kit/tools/find-words.ps1" "Outputs/Sales" "no-show", "client"
# "no-show" also finds "no show", "No Shows" and "noshows". Capitals don't matter.
# SEEN: readers see it. LOOK: a name or a comparison with the data. Readers may see it in a tooltip, a table heading or the field list.
param([Parameter(Mandatory)][string]$Folder, [Parameter(Mandatory)][string[]]$Words)
$ErrorActionPreference = "Stop"
try { [Console]::OutputEncoding = [Text.Encoding]::UTF8 } catch { }
$root = (Resolve-Path -LiteralPath $Folder).ProviderPath.TrimEnd('\'); $found = @{ SEEN = 0; LOOK = 0 }
if (-not (Get-ChildItem -LiteralPath $root -Filter *.pbip)) { "There's no .pbip in $root. Give the report's folder, such as Outputs/Sales."; exit 1 }
function Show($kind, $where, $text) { $script:found[$kind]++; "{0}  {1}: {2}" -f $kind, $where, $text.Trim() }
foreach ($w in $Words) {
    $rx = [regex]::new('(?<![\p{L}\p{N}])' + ((($w -split '[\s\-_]+' | Where-Object { $_ }) | ForEach-Object { [regex]::Escape($_) }) -join '(?:[\s\-_]|&nbsp;|&#160;)*'), 'IgnoreCase')
    "`n`"$w`""
    Get-ChildItem -LiteralPath $root -Filter *.pbip | Where-Object { $rx.IsMatch($_.BaseName) } | ForEach-Object { Show SEEN 'name of the report' $_.BaseName }
    foreach ($f in Get-ChildItem -LiteralPath $root -Recurse -File | Where-Object { $_.Extension -in '.tmdl', '.svg' -or $_.Name -in 'page.json', 'visual.json' }) {
        $at = $f.FullName.Substring($root.Length + 1) -replace '^.*?definition\\', ''; $owner = ''; $n = 0
        foreach ($line in [IO.File]::ReadAllLines($f.FullName)) {
            $n++
            if ($f.Extension -eq '.tmdl') {
                if ($line -match "^\s*(measure|column|table)\s+('(?:[^']|'')+'|\S+)") { $owner = $Matches[2].Trim("'"); if ($rx.IsMatch($owner)) { Show LOOK "${at}:$n" "name of a $($Matches[1]): $owner" } }
                if ($line -match '^\s*///' -and $rx.IsMatch($line)) { Show LOOK "${at}:$n" "description: $($line.Trim())" }
                elseif ($line -notmatch '^\s*(--|//)') {
                    foreach ($s in [regex]::Matches($line, '"(?:[^"]|"")*"')) {
                        if (-not $rx.IsMatch($s.Value)) { continue }
                        $before = $line.Substring(0, $s.Index).TrimEnd()
                        $kind = if ($before -match '(=|<>|\bIN\s*\{.*|\bthen|\belse|Text\.\w+\(.*)$' -and $s.Value -notmatch '[<>&]') { 'LOOK' } else { 'SEEN' }
                        $t = ($s.Value.Trim('"') -replace '<[^>]*>', ' ').Trim(); if ($rx.IsMatch($t) -and $t -notmatch '\{[\w-]+:') { Show $kind "${at}:$n in [$owner]" $t }
                    }
                }
            }
            elseif ($rx.IsMatch($line)) {
                foreach ($m in $rx.Matches($line)) {
                    $a = [Math]::Max(0, $m.Index - 30); $t = $line.Substring($a, [Math]::Min(90, $line.Length - $a))
                    Show $(if ($line -match '"(Property|queryRef|nativeQueryRef|metadata|Entity)"') { 'LOOK' } else { 'SEEN' }) "${at}:$n" $t
                }
            }
        }
    }
}
"`n$($found.SEEN) that readers see, $($found.LOOK) to look at. Words inside pictures and inside the data itself aren't searched."
