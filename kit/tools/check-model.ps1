# Reads a semantic model's files with Power BI Desktop's own library, without opening Desktop.
# Use: & "kit/tools/check-model.ps1" "Outputs/Sales/Sales.SemanticModel" -Report "Outputs/Sales/Sales.Report"
# With -Report it also checks that every field on the pages exists in the model.
param([Parameter(Mandatory)][string]$Model, [string]$Report)
try { [Console]::OutputEncoding = [Text.Encoding]::UTF8 } catch { }
. "$PSScriptRoot/find-desktop.ps1"
$bin = Find-DesktopBin
if (-not $bin) { "Power BI Desktop wasn't found, so the model can't be checked."; exit 1 }
Add-Type -Path (Join-Path $bin "Microsoft.PowerBI.Tabular.dll")
try {
    $db = [Microsoft.AnalysisServices.Tabular.TmdlSerializer]::DeserializeDatabaseFromFolder((Resolve-Path (Join-Path $Model "definition")).Path)
} catch {
    $e = $_.Exception; while ($e.InnerException) { $e = $e.InnerException }
    "PROBLEM: $($e.Message)"; exit 1
}
$m = $db.Model
"OK: $($m.Tables.Count) tables, $($m.Relationships.Count) relationships, $(($m.Tables | ForEach-Object { $_.Measures.Count } | Measure-Object -Sum).Sum) measures"
# Things that load without an error but often give wrong numbers
$linked = @{}
foreach ($r in $m.Relationships) {
    $linked[$r.FromTable.Name] = 1; $linked[$r.ToTable.Name] = 1
    if ($r.FromColumn.DataType -ne $r.ToColumn.DataType) { "LOOK: $($r.FromTable.Name)[$($r.FromColumn.Name)] is $($r.FromColumn.DataType), but $($r.ToTable.Name)[$($r.ToColumn.Name)] is $($r.ToColumn.DataType)" }
    if ("$($r.CrossFilteringBehavior)" -eq "BothDirections") { "LOOK: $($r.FromTable.Name) and $($r.ToTable.Name) filter each other both ways" }
}
foreach ($t in $m.Tables) {
    if (-not $linked[$t.Name] -and $t.Columns.Count -and -not $t.CalculationGroup -and $m.Tables.Count -gt 1) { "LOOK: table $($t.Name) has no relationship" }
    if ($t.Name -match '^(LocalDateTable|DateTableTemplate)') { "LOOK: automatic date table $($t.Name). Use one date table instead" }
}
$plain = foreach ($t in $m.Tables) { foreach ($x in $t.Measures) { if (-not $x.FormatString -and -not $x.FormatStringDefinition) { $x.Name } } }
if ($plain) { "LOOK: no number format on: $($plain -join ', ') (fine if they return text)" }
if (-not ($m.Tables | Where-Object { $_.DataCategory -eq "Time" })) { "LOOK: no table is marked as a date table" }
if ($Report) {
    $have = @{}
    foreach ($t in $m.Tables) { foreach ($x in $t.Columns) { $have["Column|$($t.Name)|$($x.Name)"] = 1 }; foreach ($x in $t.Measures) { $have["Measure|$($t.Name)|$($x.Name)"] = 1 } }
    $count = 0; $wrong = 0
    foreach ($f in Get-ChildItem (Join-Path $Report "definition") -Recurse -File -Filter *.json) {
        $text = [IO.File]::ReadAllText($f.FullName); $where = $f.FullName.Substring((Resolve-Path $Report).Path.Length + 1)
        $used = @{}
        foreach ($x in [regex]::Matches($text, '"(Column|Measure)":\s*\{\s*"Expression":\s*\{\s*"SourceRef":\s*\{\s*"Entity":\s*"([^"]+)"\s*\}\s*\},\s*"Property":\s*"([^"]+)"')) { $used["$($x.Groups[1].Value)|$($x.Groups[2].Value)|$($x.Groups[3].Value)"] = 1 }
        foreach ($k in $used.Keys) { $count++; if (-not $have[$k]) { $wrong++; $q = $k.Split("|"); "PROBLEM: $where uses the $($q[0].ToLower()) $($q[1])[$($q[2])], which isn't in the model" } }
        $refs = @([regex]::Matches($text, '"queryRef":\s*"([^"]+)"') | ForEach-Object { $_.Groups[1].Value })
        foreach ($x in [regex]::Matches($text, '"metadata":\s*"([^"]+)"')) { if ($refs -notcontains $x.Groups[1].Value) { "LOOK: $where formats '$($x.Groups[1].Value)', which isn't a queryRef in that visual, so the setting does nothing" } }
    }
    if (-not $wrong) { "OK: all $count field uses on the pages exist in the model" } else { exit 1 }
}
