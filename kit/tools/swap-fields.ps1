# Replaces fields on report pages, in every place a field's name is kept. All swaps happen at once.
# Use: & "kit/tools/swap-fields.ps1" "Outputs/Sales/Sales.Report" "Sales.Profit=Sales.Orders", "Product.Product=Store.Store"
# Give one page's folder instead of the report to change only that page. Doesn't change titles, alt text or measures' DAX.
param([Parameter(Mandatory)][string]$Path, [Parameter(Mandatory)][string[]]$Swap)
$map = @{}
foreach ($s in ($Swap -split ',(?=[^,=]+=)')) {
    $a, $b = $s.Trim() -split '=', 2
    if ("$a" -notmatch '\.' -or "$b" -notmatch '\.') { "Write each swap as Table.Field=Table.Field. Not understood: $s"; exit 1 }
    $map[$a.Trim()] = $b.Trim()
}
$script:map = $map; $utf8 = New-Object Text.UTF8Encoding $false; $total = 0; $seen = @{}
$parts = { param($full) $i = $full.IndexOf('.'); , @($full.Substring(0, $i), $full.Substring($i + 1)) }
foreach ($f in Get-ChildItem $Path -Recurse -File -Include visual.json, page.json, report.json, *.bookmark.json) {
    $t = [IO.File]::ReadAllText($f.FullName); $script:n = 0
    # Filters name a table once, under a short name
    $alias = @{}
    foreach ($m in [regex]::Matches($t, '"Name":\s*"([^"]+)",\s*"Entity":\s*"([^"]+)"')) { $alias[$m.Groups[1].Value] = $m.Groups[2].Value }
    $script:newAlias = @{}
    $new = [regex]::Replace($t, '("Source":\s*")([^"]+)("\s*\}\s*\},\s*"Property":\s*")([^"]+)(")', {
        param($m) $g = $m.Groups; $k = "$($alias[$g[2].Value]).$($g[4].Value)"
        if ($map.ContainsKey($k)) { $p = & $parts $map[$k]; $script:n++; $seen[$k] = 1; $script:newAlias[$g[2].Value] = $p[0]; $g[1].Value + $g[2].Value + $g[3].Value + $p[1] + $g[5].Value } else { $m.Value }
    })
    foreach ($k in $script:newAlias.Keys) { $new = [regex]::Replace($new, '("Name":\s*"' + [regex]::Escape($k) + '",\s*"Entity":\s*")[^"]+(")', ('${1}' + $script:newAlias[$k] + '${2}')) }
    # Fields in queries, colours, titles and so on
    $new = [regex]::Replace($new, '("Entity":\s*")([^"]+)("\s*\}\s*\},\s*"Property":\s*")([^"]+)(")', {
        param($m) $g = $m.Groups; $k = "$($g[2].Value).$($g[4].Value)"
        if ($map.ContainsKey($k)) { $p = & $parts $map[$k]; $script:n++; $seen[$k] = 1; $g[1].Value + $p[0] + $g[3].Value + $p[1] + $g[5].Value } else { $m.Value }
    })
    # queryRef with the name after it, then any other place that repeats the queryRef, such as a selector
    $new = [regex]::Replace($new, '("queryRef":\s*")([^"]+)(",\s*"nativeQueryRef":\s*")([^"]+)(")', {
        param($m) $g = $m.Groups
        if ($map.ContainsKey($g[2].Value)) { $p = & $parts $map[$g[2].Value]; $g[1].Value + $map[$g[2].Value] + $g[3].Value + $p[1] + $g[5].Value } else { $m.Value }
    })
    $new = [regex]::Replace($new, '("metadata":\s*")([^"]+)(")', { param($m) $g = $m.Groups; if ($map.ContainsKey($g[2].Value)) { $g[1].Value + $map[$g[2].Value] + $g[3].Value } else { $m.Value } })
    if ($new -ne $t) { [IO.File]::WriteAllText($f.FullName, $new, $utf8); $total += $script:n; "$($script:n) in $($f.FullName.Substring((Resolve-Path $Path).Path.Length + 1))" }
}
"$total swapped."
foreach ($k in $map.Keys) { if (-not $seen[$k]) { "LOOK: $k wasn't found" } }
"Still to do by hand: titles, alt text, displayName, fields inside a hierarchy, and a column that becomes a measure (or the other way round). Then run check-model.ps1 with -Report."
