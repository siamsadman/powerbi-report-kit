# Measures every page of a report from its files: titles, overlaps, edges, gaps, sizes, and differences between pages.
# Changes nothing. Use: & "kit/tools/check-layout.ps1" "Outputs/Sales/Sales.Report"
# PROBLEM: fix it. LOOK: check it in the picture of the page, because a design can do it on purpose.
param([Parameter(Mandatory)][string]$Report)
$ErrorActionPreference = "Stop"
try { [Console]::OutputEncoding = [Text.Encoding]::UTF8 } catch { }
$def = Join-Path (Resolve-Path $Report).Path "definition"
$num = [Globalization.CultureInfo]::InvariantCulture
function Read-Json($f) { [IO.File]::ReadAllText($f) | ConvertFrom-Json }
# The value of a setting: text or number from a Literal, "[Name]" for a measure, or $null when it isn't set
function Get-Setting($objects, $group, $name) {
    foreach ($o in @($objects.$group)) {
        if ($o.selector) { continue }
        $e = $o.properties.$name.expr
        if ($e.Literal) { return ([string]$e.Literal.Value) -replace "^'|'$", '' -replace "''", "'" -replace '(?<=^-?[\d.]+)[DLM]$', '' }
        if ($e.Measure) { return "[$($e.Measure.Property)]" }
        if ($e) { return "[formula]" }
    }
}
function Show-Number($n) { [Math]::Round([double]$n, 1).ToString($num) }
$decor = 'shape', 'basicShape', 'image'; $menuTypes = 'pageNavigator', 'bookmarkNavigator', 'actionButton'
$slicers = 'slicer', 'advancedSlicerVisual', 'listSlicer', 'textSlicer', 'filterSlicer'

$order = @((Read-Json (Join-Path $def "pages/pages.json")).pageOrder); $pages = @()
foreach ($id in $order) {
    $dir = Join-Path $def "pages/$id"; $p = Read-Json (Join-Path $dir "page.json"); $all = @{}; $list = @()
    foreach ($f in Get-ChildItem (Join-Path $dir "visuals") -Directory -ErrorAction SilentlyContinue) {
        $file = Join-Path $f.FullName "visual.json"; if (-not (Test-Path $file)) { continue }
        $text = [IO.File]::ReadAllText($file); $v = $text | ConvertFrom-Json; $c = $v.visual.visualContainerObjects
        $fields = @([regex]::Matches($text, '"queryRef":\s*"([^"]+)"') | ForEach-Object { $_.Groups[1].Value } | Select-Object -Unique)
        $words = ''
        if ($v.visual.visualType -eq 'textbox') { $words = (@([regex]::Matches($text, '"textRuns":\s*\[[\s\S]*?\]') | ForEach-Object { [regex]::Matches($_.Value, '"value":\s*"((?:[^"\\]|\\.)*)"') | ForEach-Object { $_.Groups[1].Value } }) -join ' ').Trim() }
        $o = [pscustomobject]@{ Name = [string]$v.name; Folder = $f.Name; Type = [string]$v.visual.visualType; Group = [string]$v.parentGroupName; Hidden = [bool]$v.isHidden; IsGroup = [bool]$v.visualGroup
            X = [double]$v.position.x; Y = [double]$v.position.y; W = [double]$v.position.width; H = [double]$v.position.height; Fields = $fields; Words = $words
            TitleOn = Get-Setting $c 'title' 'show'; Title = Get-Setting $c 'title' 'text'; Alt = Get-Setting $c 'general' 'altText'
            PadLeft = Get-Setting $c 'padding' 'left'; TitleSize = Get-Setting $c 'title' 'fontSize'; TitleFont = Get-Setting $c 'title' 'fontFamily' }
        $all[$o.Name] = $o; $list += $o
    }
    # Parts of a group count from the corner of the group
    foreach ($o in $list) { $g = $o.Group; $n = 0; while ($g -and $all[$g] -and $n++ -lt 10) { $o.X += $all[$g].X; $o.Y += $all[$g].Y; if ($all[$g].Hidden) { $o.Hidden = $true }; $g = $all[$g].Group } }
    $back = ''
    $m = [regex]::Match([IO.File]::ReadAllText((Join-Path $dir "page.json")), '"ItemName":\s*"([^"]+\.svg)"')
    if ($m.Success) {
        $svg = Join-Path (Split-Path $def) "StaticResources/RegisteredResources/$($m.Groups[1].Value)"
        if (Test-Path $svg) { $back = @([regex]::Matches([IO.File]::ReadAllText($svg), '(?s)<text[^>]*>(.*?)</text>') | ForEach-Object { ($_.Groups[1].Value -replace '<[^>]+>', ' ').Trim() }) -join ' | ' }
    }
    $pages += [pscustomobject]@{ Id = $id; Name = [string]$p.displayName; W = [double]$p.width; H = [double]$p.height; Tip = ($p.type -eq 'Tooltip' -or $p.pageBinding.type -eq 'Tooltip'); HiddenPage = ($p.visibility -eq 'HiddenInViewMode'); Back = $back; Parts = @($list | Where-Object { -not $_.Hidden -and -not $_.IsGroup }) }
}
$normal = @($pages | Where-Object { -not $_.Tip }); $backs = @($normal | ForEach-Object { $_.Back })

foreach ($p in $pages) {
    "", "## $($p.Name) ($($p.W) x $($p.H), $($p.Parts.Count) visuals)$(if ($p.Tip) { ', tooltip page' })"; $say = @()
    $data = @($p.Parts | Where-Object { $_.Type -notin $decor -and $_.Type -notin $menuTypes -and $_.Type -ne 'textbox' })
    if ($p.Name -match '^(Page|Pagina|Seite) \d+$') { $say += "PROBLEM: the page is called '$($p.Name)'. Readers see this name in the menu" }

    # A title: text or a title measure in the top quarter that isn't the same on every page
    if (-not $p.Tip) {
        $top = @()
        foreach ($v in $p.Parts) {
            if ($v.Y -gt $p.H / 4) { continue }
            if ($v.Words) { $same = @($normal | Where-Object { @($_.Parts | Where-Object { $_.Words -eq $v.Words }).Count }).Count; if ($normal.Count -eq 1 -or $same -lt $normal.Count) { $top += "'$($v.Words)'" } }
            elseif ($v.Type -notin $menuTypes -and $v.Type -notin $slicers -and "$($v.Folder) $($v.Name) $($v.Fields -join ' ')" -match 'title|headline|heading|header') { $top += "$($v.Folder) ($($v.Fields -join ', '))" }
        }
        if ($p.Back -and ($normal.Count -eq 1 -or @($backs | Where-Object { $_ -eq $p.Back }).Count -lt $normal.Count)) { $top += "in the background picture: '$($p.Back)'" }
        if ($top) { "Page title: $($top -join '; ')" } else { $say += "PROBLEM: no page title found. Only the menu says which page this is$(if ($p.Back) { ". The background picture says '$($p.Back)', the same on every page" })" }
    }

    foreach ($v in $p.Parts) {
        if ($v.X -lt -0.5 -or $v.Y -lt -0.5 -or $v.X + $v.W -gt $p.W + 0.5 -or $v.Y + $v.H -gt $p.H + 0.5) { $say += "PROBLEM: $($v.Folder) sticks out of the page" }
        if ($v.Type -in $slicers -and $v.H -lt 48) { $say += "LOOK: slicer $($v.Folder) is $(Show-Number $v.H) high. Under 48, part of it can be cut off" }
    }
    $noAlt = @($data | Where-Object { $_.Type -notin $slicers -and -not $_.Alt }); if ($noAlt) { $say += "LOOK: no alt text on $(($noAlt | ForEach-Object Folder) -join ', ')" }
    $noTitle = @($data | Where-Object { $_.Type -notin $slicers -and $_.Type -notmatch '^(card|cardVisual|kpi|multiRowCard|gauge)$' -and $_.Type -notmatch '^htmlContent' -and ($_.TitleOn -eq 'false' -or -not $_.Title) }); if ($noTitle -and -not $p.Tip) { $say += "LOOK: no title of its own on $(($noTitle | ForEach-Object Folder) -join ', ')" }

    # Overlaps. Shapes, pictures and parts inside a bigger one are normal
    $solid = @($p.Parts | Where-Object { $_.Type -notin $decor })
    for ($i = 0; $i -lt $solid.Count; $i++) { for ($j = $i + 1; $j -lt $solid.Count; $j++) {
            $a = $solid[$i]; $b = $solid[$j]
            $ox = [Math]::Min($a.X + $a.W, $b.X + $b.W) - [Math]::Max($a.X, $b.X); $oy = [Math]::Min($a.Y + $a.H, $b.Y + $b.H) - [Math]::Max($a.Y, $b.Y)
            if ($ox -le 1 -or $oy -le 1) { continue }
            $inside = ($ox -ge [Math]::Min($a.W, $b.W) - 1) -and ($oy -ge [Math]::Min($a.H, $b.H) - 1)
            $say += "$(if ($inside) { 'LOOK' } else { 'PROBLEM' }): $($a.Folder) and $($b.Folder) overlap by $(Show-Number $ox) x $(Show-Number $oy)$(if ($inside) { ' (one lies inside the other)' })"
        } }

    # Edges that are almost, but not quite, in line
    foreach ($e in @(@('left', { $args[0].X }), @('right', { $args[0].X + $args[0].W }), @('top', { $args[0].Y }), @('bottom', { $args[0].Y + $args[0].H }))) {
        $vals = @($data | ForEach-Object { [pscustomobject]@{ N = $_.Folder; V = [Math]::Round((& $e[1] $_), 1) } } | Group-Object V | ForEach-Object { [pscustomobject]@{ V = [double]$_.Group[0].V; N = @($_.Group | ForEach-Object N) } } | Sort-Object V)
        for ($i = 1; $i -lt $vals.Count; $i++) { $d = $vals[$i].V - $vals[$i - 1].V; if ($d -gt 0 -and $d -lt 8) { $say += "LOOK: $($e[0]) edges are $(Show-Number $d) apart: $($vals[$i-1].N -join ', ') at $(Show-Number $vals[$i-1].V), $($vals[$i].N -join ', ') at $(Show-Number $vals[$i].V)" } }
    }
    # The same edge, but the words inside start at different places
    foreach ($g in $data | Where-Object { $_.Type -notin $slicers } | Group-Object { [Math]::Round($_.X) }) {
        $pads = @($g.Group | Group-Object { "$($_.PadLeft)" }); if ($pads.Count -gt 1) { $say += "LOOK: same left edge ($($g.Name)), different inner space, so the text doesn't line up: " + (($pads | ForEach-Object { "$(($_.Group | ForEach-Object Folder) -join ', ') $(if ($_.Name) { $_.Name } else { 'as in the theme' })" }) -join '; ') }
    }
    # The space between groups must be bigger than inside a group, or everything looks like one block
    $f = [Math]::Max(1, $p.H / 720); $isKpi = { $args[0].Type -match '^(card|cardVisual|kpi|multiRowCard)$' -or "$($args[0].Folder) $($args[0].Fields -join ' ')" -match 'kpi' }
    $kpis = @($data | Where-Object { & $isKpi $_ })
    if ($kpis -and -not $p.Tip) {
        $end = ($kpis | ForEach-Object { $_.Y + $_.H } | Measure-Object -Maximum).Maximum
        $next = @($data | Where-Object { $_.Type -notin $slicers -and $_.Y -ge $end - 0.5 } | Sort-Object Y)[0]
        if ($next) { $d = $next.Y - $end; if ($d -lt 24 * $f - 0.5) { $say += "LOOK: only $(Show-Number $d) between the KPIs and $($next.Folder). Groups need about $(Show-Number (24 * $f)), more than the gaps inside a group ($(Show-Number (16 * $f)))" } }
    }
    # Gaps between neighbours in one row or column
    foreach ($way in 'row', 'column') {
        $rows = if ($way -eq 'row') { $data | Where-Object { $_.Type -notin $slicers } | Group-Object { "$([Math]::Round($_.Y))" } } else { $data | Group-Object { "$([Math]::Round($_.X))" } }
        $gaps = foreach ($r in $rows) {
            $s = @(if ($way -eq 'row') { $r.Group | Sort-Object X } else { $r.Group | Sort-Object Y })
            for ($i = 1; $i -lt $s.Count; $i++) { if ($way -eq 'column' -and ((& $isKpi $s[$i]) -ne (& $isKpi $s[$i - 1]) -or "$($s[$i - 1].Folder) $($s[$i - 1].Name)" -match 'title|head')) { continue }; $d = if ($way -eq 'row') { $s[$i].X - $s[$i - 1].X - $s[$i - 1].W } else { $s[$i].Y - $s[$i - 1].Y - $s[$i - 1].H }; if ($d -gt 0 -and $d -le 48) { [pscustomobject]@{ D = [Math]::Round($d, 1); T = "$($s[$i-1].Folder) - $($s[$i].Folder)" } } }
        }
        $kinds = @($gaps | Group-Object D | Sort-Object { [double]$_.Name })
        if ($kinds.Count -gt 1) { $say += "LOOK: different gaps in $($way)s: " + (($kinds | ForEach-Object { "$(Show-Number $_.Group[0].D) ($(($_.Group | ForEach-Object T) -join ', '))" }) -join '; ') }
    }
    if ($data.Count -gt 12) { $say += "LOOK: $($data.Count) visuals with data. Over 12 is slow and hard to read" }
    if ($say) { $say } else { "OK" }
}

# The same part on several pages
"", "## Between pages"; $say = @()
$main = @($normal | Where-Object { -not $_.HiddenPage })
$sizes = @($main | Group-Object { "$($_.W) x $($_.H)" }); if ($sizes.Count -gt 1) { $say += "LOOK: pages have different sizes: " + (($sizes | ForEach-Object { "$($_.Name) ($(($_.Group | ForEach-Object Name) -join ', '))" }) -join '; ') }
$same = foreach ($p in $main) { foreach ($v in $p.Parts) {
        $key = if ($v.Type -in $slicers) { "slicer $($v.Fields -join ', ')" } elseif ($v.Type -eq 'pageNavigator') { 'page menu' } elseif ($v.Words) { "text '$($v.Words)'" } elseif ($v.Y -lt $p.H / 4 -and $v.Type -notin $decor) { "part '$($v.Folder)'" } else { continue }
        [pscustomobject]@{ K = $key; P = $p.Name; B = "$(Show-Number $v.X), $(Show-Number $v.Y), $(Show-Number $v.W) x $(Show-Number $v.H)" } } }
foreach ($g in $same | Group-Object K) {
    $b = @($g.Group | Group-Object B); if ($b.Count -gt 1) { $say += "LOOK: $($g.Name) isn't in the same place everywhere: " + (($b | ForEach-Object { "$($_.Name) on $(($_.Group | ForEach-Object P) -join ', ')" }) -join '; ') }
}
foreach ($x in @(@('TitleFont', 'title fonts'), @('TitleSize', 'title sizes'))) {
    $n = @($main | ForEach-Object { $_.Parts } | Where-Object { $_.($x[0]) } | Group-Object $x[0]); if ($n.Count -gt 2) { $say += "LOOK: $($n.Count) different $($x[1]) on visuals: " + (($n | ForEach-Object { "$($_.Name) ($($_.Count)x)" }) -join ', ') }
}
if ($main.Count -gt 1) { foreach ($p in $main) { if (-not @($p.Parts | Where-Object { $_.Type -in $menuTypes }).Count) { $say += "LOOK: $($p.Name) has no menu or button to another page" } } }
if ($say) { $say } else { "OK" }
"", "This doesn't see text, colours or charts. Look at a picture of every page too."
