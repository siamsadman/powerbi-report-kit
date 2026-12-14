<#
Builds a Power BI theme, and a matching Deneb config, from palettes.json and theme-template.json.

  ./make-theme.ps1 -Style Carbon-Light                                  a ready-made style
  ./make-theme.ps1 -Style Carbon-Light -Brand "#7A1FA2" -Name Acme      with a brand colour (or several)
  ./make-theme.ps1 -Style Carbon-Light -Report "My.Report"              also add it to a report
  ./make-theme.ps1 -Look "Outputs/_work/Sales/look/look.json" -Report "My.Report"  a look designed for one report

A look file holds only what differs from a ready-made style: colours, fonts, corners. See design-your-own.md.

The file name ends in a code made from the contents, so a changed theme always gets a new name.
#>
param(
    [string]$Style,
    [string]$Look,
    [string[]]$Brand,
    [string]$Name,
    [string]$Report,
    [string]$Out
)
$ErrorActionPreference = "Stop"

function Get-Rgb($hex) { 0, 2, 4 | ForEach-Object { [Convert]::ToInt32($hex.TrimStart("#").Substring($_, 2), 16) } }
function Get-Hex($rgb) { "#" + (($rgb | ForEach-Object { "{0:x2}" -f [int][Math]::Max(0, [Math]::Min(255, [Math]::Round($_))) }) -join "") }
function Get-Mix($a, $b, $share) { $x = Get-Rgb $a; $y = Get-Rgb $b; Get-Hex (0..2 | ForEach-Object { $x[$_] + ($y[$_] - $x[$_]) * $share }) }
function Get-Linear($hex) { Get-Rgb $hex | ForEach-Object { $v = $_ / 255; if ($v -le 0.04045) { $v / 12.92 } else { [Math]::Pow(($v + 0.055) / 1.055, 2.4) } } }
function Get-Light($hex) { $c = Get-Linear $hex; 0.2126 * $c[0] + 0.7152 * $c[1] + 0.0722 * $c[2] }
function Get-Contrast($a, $b) { $x = Get-Light $a; $y = Get-Light $b; ([Math]::Max($x, $y) + 0.05) / ([Math]::Min($x, $y) + 0.05) }
# Distance between two colours as people see them (OKLab, times 100). Under 15 is hard to tell apart.
function Get-Oklab($hex) {
    $c = Get-Linear $hex
    $l = [Math]::Pow(0.4122214708 * $c[0] + 0.5363325363 * $c[1] + 0.0514459929 * $c[2], 1 / 3)
    $m = [Math]::Pow(0.2119034982 * $c[0] + 0.6806995451 * $c[1] + 0.1073969566 * $c[2], 1 / 3)
    $s = [Math]::Pow(0.0883024619 * $c[0] + 0.2817188376 * $c[1] + 0.6299787005 * $c[2], 1 / 3)
    (0.2104542553 * $l + 0.7936177850 * $m - 0.0040720468 * $s), (1.9779984951 * $l - 2.4285922050 * $m + 0.4505937099 * $s), (0.0259040371 * $l + 0.7827717662 * $m - 0.8086757660 * $s)
}
function Get-Distance($a, $b) { $x = Get-Oklab $a; $y = Get-Oklab $b; 100 * [Math]::Sqrt([Math]::Pow($x[0] - $y[0], 2) + [Math]::Pow($x[1] - $y[1], 2) + [Math]::Pow($x[2] - $y[2], 2)) }
# Moves a colour towards black or white until it stands out enough.
function Get-Readable($hex, $against, $need, $towards) {
    $share = 0.0; $now = $hex
    while ((Get-Contrast $now $against) -lt $need -and $share -lt 1) { $share += 0.02; $now = Get-Mix $hex $towards $share }
    $now
}

$all = Get-Content (Join-Path $PSScriptRoot "palettes.json") -Raw | ConvertFrom-Json
$mine = $null
if ($Look) {
    $mine = Get-Content $Look -Raw -Encoding UTF8 | ConvertFrom-Json
    if (-not $Style) { $Style = $mine.base }
    if (-not $Name) { $Name = $mine.name }
    if (-not $Name) { throw "Give the look a name, in the look file or with -Name." }
    if ($all.$Name) { throw "'$Name' is the name of a ready-made style. Choose another name." }
    if (-not $Out) { $Out = Split-Path (Resolve-Path $Look).Path }
}
if (-not $Out) { $Out = Join-Path $PSScriptRoot "themes" }
if (-not $all.$Style) { throw "Unknown style '$Style'. Choose from: $($all.PSObject.Properties.Name -join ', ')" }
$p = $all.$Style
if (-not $Name) { $Name = $Style }
$notes = @()
if ($mine) {
    $known = @($p.PSObject.Properties.Name) + "base", "name", "font", "headingFont", "sidebar", "glowA", "glowB"
    foreach ($m in $mine.PSObject.Properties) {
        if ($m.Name -in "base", "name") { continue }
        if ($known -notcontains $m.Name) { $notes += "'$($m.Name)' isn't a theme setting. It can only be used in the background picture." }
        foreach ($v in @($m.Value)) { if ($v -is [string] -and $v.StartsWith("#") -and $v -notmatch "^#[0-9a-fA-F]{6}$") { throw "'$v' ($($m.Name)) isn't a colour like #7a1fa2" } }
        $p | Add-Member -NotePropertyName $m.Name -NotePropertyValue $m.Value -Force
    }
}

if ($Brand) {
    $Brand = @($Brand | ForEach-Object { $_ -split "," } | ForEach-Object { $_.Trim().ToLower() })
    foreach ($b in $Brand) { if ($b -notmatch "^#[0-9a-f]{6}$") { throw "'$b' isn't a colour like #7a1fa2" } }
    $towards = if ($p.dark) { "#ffffff" } else { "#000000" }
    $first = @()
    foreach ($b in $Brand) {
        $c = Get-Readable $b $p.surface 3 $towards
        if ($c -ne $b) { $notes += "Chart colour $b was changed to $c, so it stands out from the background." }
        $first += $c
    }
    # Buttons have white text, so they need a colour dark enough for it.
    $p.accent = Get-Readable $Brand[0] $p.onAccent 4.5 "#000000"
    if ($p.accent -ne $Brand[0]) { $notes += "Button colour $($Brand[0]) was changed to $($p.accent), so white text can be read on it." }
    $p.accentStrong = Get-Mix $p.accent "#000000" 0.3
    $p.link = Get-Readable $Brand[0] $p.surface 4.5 $towards
    $keep = @($first)
    foreach ($c in $p.dataColors) {
        if (@($keep | Where-Object { (Get-Distance $_ $c) -lt 15 }).Count -eq 0) { $keep += $c }
    }
    $p.dataColors = $keep
    if ($p.sidebar) {
        $p.sidebar = Get-Mix $p.accent "#000000" 0.72
        $p.glowA = $first[0]
        if ($first.Count -gt 1) { $p.glowB = $first[1] }
    }
    $near = Get-Mix $first[0] $p.surface 0.8
    $far = Get-Mix $first[0] $towards 0.45
    $p.low = $near; $p.middle = $first[0]; $p.high = $far
    foreach ($s in "good", "bad") {
        if ((Get-Distance $first[0] $p.$s) -lt 15) { $notes += "The brand colour looks like the '$s' colour. Use icons or words as well when you show good and bad." }
    }
}

if ($mine) {
    foreach ($t in @(@("text", "surface", 4.5), @("textSecondary", "surface", 4.5), @("text", "canvas", 4.5), @("textSecondary", "canvas", 4.5), @("onAccent", "accent", 4.5), @("good", "surface", 4.5), @("bad", "surface", 4.5))) {
        $c = Get-Contrast $p.($t[0]) $p.($t[1])
        if ($c -lt $t[2]) { $notes += "CHECK: $($t[0]) on $($t[1]) has a contrast of $([Math]::Round($c, 1)). It needs $($t[2]) to be easy to read." }
    }
    foreach ($d in $p.dataColors) {
        $c = Get-Contrast $d $p.surface
        if ($c -lt 3) { $notes += "CHECK: chart colour $d is faint on the cards ($([Math]::Round($c, 1)), needs 3)." }
    }
    for ($i = 0; $i -lt $p.dataColors.Count; $i++) { for ($j = $i + 1; $j -lt $p.dataColors.Count; $j++) {
        if ((Get-Distance $p.dataColors[$i] $p.dataColors[$j]) -lt 12) { $notes += "CHECK: chart colours $($p.dataColors[$i]) and $($p.dataColors[$j]) are close. Change one, or always write names next to them." }
    } }
}

$theme = Get-Content (Join-Path $PSScriptRoot "theme-template.json") -Raw
if ($p.headingFont) { $theme = $theme.Replace("Segoe UI Semibold", $p.headingFont) }
if ($p.font) { $theme = $theme.Replace('"Segoe UI"', "`"$($p.font)`"") }
foreach ($r in $p.PSObject.Properties) {
    if ($r.Name -eq "name") { continue }
    if ($r.Name -eq "dataColors") { $theme = $theme.Replace('"{{dataColors}}"', "[" + ((@($r.Value) + $p.other | ForEach-Object { "`"$_`"" }) -join ", ") + "]") }
    elseif ($r.Value -is [string]) { $theme = $theme.Replace("{{$($r.Name)}}", $r.Value) }
    else { $theme = $theme.Replace("`"{{$($r.Name)}}`"", "$($r.Value)".ToLower()) }
}
$hash = [BitConverter]::ToString([Security.Cryptography.SHA256]::Create().ComputeHash([Text.Encoding]::UTF8.GetBytes($theme.Replace("`r", "")))).Replace("-", "").Substring(0, 8).ToLower()
$file = "$Name-$hash.json"
$theme = $theme.Replace("{{name}}", $file)
if ($theme -match "\{\{(\w+)\}\}") { throw "palettes.json has no value for '$($Matches[1])' in '$Style'" }
$null = $theme | ConvertFrom-Json

$deneb = [ordered]@{
    view = [ordered]@{ stroke = "transparent" }; font = $(if ($p.font) { $p.font } else { "Segoe UI" }); background = "transparent"
    axis = [ordered]@{ domain = $false; ticks = $false; labelFontSize = 12; labelPadding = 6; title = $null; labelColor = $p.textSecondary; titleColor = $p.textSecondary; titleFontWeight = "normal"; gridColor = $p.grid }
    legend = [ordered]@{ labelColor = $p.textSecondary; labelFontSize = 12; title = $null }
    header = [ordered]@{ labelColor = $p.text; labelFontSize = 12; title = $null }
    text = [ordered]@{ color = $p.text; fontSize = 12 }
    rule = [ordered]@{ color = $p.borderStrong }
    tick = [ordered]@{ color = $p.text }
} | ConvertTo-Json -Depth 5

$utf8 = New-Object Text.UTF8Encoding $false
$null = New-Item -ItemType Directory -Force $Out
$Out = (Resolve-Path $Out).Path
Get-ChildItem $Out -File | Where-Object { $_.Name -match "^$([regex]::Escape($Name))-[0-9a-f]{8}\.json$" } | Remove-Item
[IO.File]::WriteAllText((Join-Path $Out $file), $theme, $utf8)
[IO.File]::WriteAllText((Join-Path $Out "$Name.deneb.json"), $deneb.Replace("`r", "") + "`n", $utf8)

if ($Report) {
    $rj = (Resolve-Path (Join-Path $Report "definition/report.json")).Path
    $r = Get-Content $rj -Raw | ConvertFrom-Json
    $folder = Join-Path (Split-Path (Split-Path $rj)) "StaticResources/RegisteredResources"
    $null = New-Item -ItemType Directory -Force $folder
    $old = $r.themeCollection.customTheme.name
    [IO.File]::WriteAllText((Join-Path (Resolve-Path $folder).Path $file), $theme, $utf8)
    $entry = [pscustomobject]@{ name = $file; reportVersionAtImport = $r.themeCollection.baseTheme.reportVersionAtImport; type = "RegisteredResources" }
    $r.themeCollection | Add-Member customTheme $entry -Force
    $item = [pscustomobject]@{ name = $file; path = $file; type = "CustomTheme" }
    $pack = $r.resourcePackages | Where-Object { $_.name -eq "RegisteredResources" }
    if ($pack) { $pack.items = @(@($pack.items) | Where-Object { $_.type -ne "CustomTheme" }) + $item }
    else { $r.resourcePackages = @($r.resourcePackages) + [pscustomobject]@{ name = "RegisteredResources"; type = "RegisteredResources"; items = @($item) } }
    [IO.File]::WriteAllText($rj, ($r | ConvertTo-Json -Depth 50).Replace("`r", "") + "`n", $utf8)
    # Deneb charts that still use one of our configs get this style's config.
    # The order of the settings, the colours and the font don't matter when comparing.
    function Get-Shape($o) { (((($o | ConvertTo-Json -Depth 9 -Compress) -replace "#[0-9a-fA-F]{6}", "#" -replace '"font":"[^"]*"', '"font":""') -split "[{},]") | Sort-Object) -join "," }
    $ours = @(Get-Shape ($deneb | ConvertFrom-Json)) + @(Get-ChildItem (Join-Path $PSScriptRoot "themes") -Filter "*.deneb.json" | ForEach-Object { Get-Shape (Get-Content $_.FullName -Raw | ConvertFrom-Json) })
    $new = "'" + ($deneb | ConvertFrom-Json | ConvertTo-Json -Depth 9 -Compress).Replace("'", "''") + "'"
    foreach ($v in Get-ChildItem (Join-Path (Split-Path $rj) "pages") -Recurse -Filter visual.json) {
        $raw = Get-Content $v.FullName -Raw -Encoding UTF8
        if ($raw -notmatch '"deneb7E15AEF80B9E4D4F8E12924291ECE89A"') { continue }
        $o = $raw | ConvertFrom-Json
        $c = $o.visual.objects.vega[0].properties.jsonConfig.expr.Literal
        if (-not $c) { continue }
        try { $now = $c.Value.Substring(1, $c.Value.Length - 2).Replace("''", "'") | ConvertFrom-Json; $now = Get-Shape $now } catch { continue }
        if ($ours -notcontains $now) { $notes += "Left the chart config of '$($v.Directory.Name)' alone, because it was changed by hand."; continue }
        $c.Value = $new
        [IO.File]::WriteAllText($v.FullName, ($o | ConvertTo-Json -Depth 60).Replace("`r", "") + "`n", $utf8)
    }
    # Pages that use backdrop.svg get a background picture in this style's colours.
    $pages = Join-Path (Split-Path $rj) "pages"
    $users = @(Get-ChildItem $pages -Recurse -Filter page.json | Where-Object { (Get-Content $_.FullName -Raw) -match "backdrop[\w-]*\.svg" })
    if ($users.Count) {
        $beside = Split-Path (Resolve-Path $Report).Path
        $made = @{}
        foreach ($u in $users) {
            # A page's own template wins, then the report's, then the kit's. They are next to look.json, in Outputs/_work/<report name>/look, or (older reports) with the report itself.
            $places = @($(if ($Look) { Split-Path (Resolve-Path $Look).Path }), (Join-Path (Split-Path $beside) "_work/$(Split-Path $beside -Leaf)/look"), (Join-Path $beside "look"), $beside) | Where-Object { $_ }
            $try = @("backdrop-template-$($u.Directory.Name).svg", "backdrop-template.svg" | ForEach-Object { $t = $_; $places | ForEach-Object { Join-Path $_ $t } }) + (Join-Path $PSScriptRoot "backdrop-template.svg")
            $from = $try | Where-Object { Test-Path $_ } | Select-Object -First 1
            $svg = Get-Content $from -Raw -Encoding UTF8
            foreach ($n in $p.PSObject.Properties) { if ($n.Value -is [string]) { $svg = $svg.Replace("{{$($n.Name)}}", $n.Value) } }
            for ($i = 0; $i -lt $p.dataColors.Count; $i++) { $svg = $svg.Replace("{{data$($i + 1)}}", $p.dataColors[$i]) }
            if ($svg -match "\{\{(\w+)\}\}") { $notes += "The background picture of page '$($u.Directory.Name)' wasn't changed: this look has no '$($Matches[1])'. Add it to the look, or remove the picture from the page."; continue }
            $code = [BitConverter]::ToString([Security.Cryptography.SHA256]::Create().ComputeHash([Text.Encoding]::UTF8.GetBytes($svg.Replace("`r", "")))).Replace("-", "").Substring(0, 8).ToLower()
            $pic = "backdrop-$Name-$code.svg"
            $made[$pic] = $svg
            [IO.File]::WriteAllText($u.FullName, ((Get-Content $u.FullName -Raw -Encoding UTF8) -replace "backdrop[\w-]*\.svg", $pic), $utf8)
        }
        if ($made.Count) {
            $all = ($users | ForEach-Object { Get-Content $_.FullName -Raw }) -join ""
            Get-ChildItem (Resolve-Path $folder).Path -Filter "backdrop*.svg" | Where-Object { -not $all.Contains($_.Name) } | Remove-Item
            foreach ($pic in $made.Keys) { [IO.File]::WriteAllText((Join-Path (Resolve-Path $folder).Path $pic), $made[$pic], $utf8) }
            $pack = $r.resourcePackages | Where-Object { $_.name -eq "RegisteredResources" }
            $pack.items = @(@($pack.items) | Where-Object { $_.name -notlike "backdrop*" -or ($all.Contains($_.name) -and -not $made.ContainsKey($_.name)) }) + @($made.Keys | Sort-Object | ForEach-Object { [pscustomobject]@{ name = $_; path = $_; type = "Image" } })
            [IO.File]::WriteAllText($rj, ($r | ConvertTo-Json -Depth 50).Replace("`r", "") + "`n", $utf8)
        }
    }
    if ($old -and $old -ne $file) { $notes += "The report's old theme file '$old' is no longer used. You can delete it." }
}

"Theme:        $(Join-Path $Out $file)"
"Deneb config: $(Join-Path $Out "$Name.deneb.json")"
$notes
