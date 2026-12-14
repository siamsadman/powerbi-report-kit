# Finds out which source pages of the knowledge base changed since they were read, and what's new on those sites.
# Changes no guide. How to use the results: kit/updates/updating.md
#   & "kit/tools/check-updates.ps1"                      check everything, takes about 10 minutes
#   & "kit/tools/check-updates.ps1" -Only "*/dax/*"      check only these source pages
#   & "kit/tools/check-updates.ps1" -NewOnly             only new pages and tool versions, takes seconds
#   & "kit/tools/check-updates.ps1" -Done "*/dax/*"      mark as handled, after the guides are fixed
param([string]$Only = "*", [string[]]$Done, [switch]$NewOnly)
$ErrorActionPreference = "Stop"
try { [Console]::OutputEncoding = [Text.Encoding]::UTF8 } catch { }
$kb = Split-Path $PSScriptRoot; $dir = Join-Path $kb "updates"
$files = @{}; foreach ($n in "sources.csv", "versions.csv", "pages.txt", "found.csv", "report.md") { $files[$n] = Join-Path $dir $n }
$utf8 = New-Object Text.UTF8Encoding $false
$today = (Get-Date).ToString("yyyy-MM-dd")

function Save-Text($file, $lines) { [IO.File]::WriteAllText($file, (@($lines) -join "`r`n") + "`r`n", $utf8) }
function Save-Csv($file, $rows, $cols) { Save-Text $file $(if (@($rows).Count) { $rows | Select-Object $cols | ConvertTo-Csv -NoTypeInformation -WarningAction SilentlyContinue } else { '"' + ($cols -join '","') + '"' }) }
function Read-List($file) { if (Test-Path $file) { @(Import-Csv $file -Encoding UTF8) } else { @() } }
$sourceCols = "Address", "Updated", "Text", "ReadOn", "Guides"
$foundCols = "What", "Address", "Title", "Updated", "Text", "Guides"

# ---- Mark as handled ----
if ($Done) {
    $found = Read-List $files["found.csv"]
    $hit = @($found | Where-Object { $a = $_.Address; @($Done | Where-Object { $_ -eq "All" -or $a -like $_ }).Count })
    if (-not $hit) { "Nothing in updates/found.csv matches. Run the check first."; return }
    $list = [ordered]@{}; foreach ($s in Read-List $files["sources.csv"]) { $list[$s.Address] = $s }
    $versions = Read-List $files["versions.csv"]; $left = @()
    $pages = New-Object Collections.Generic.List[string]; if (Test-Path $files["pages.txt"]) { $pages.AddRange([string[]][IO.File]::ReadAllLines($files["pages.txt"])) }
    foreach ($f in $hit) {
        switch ($f.What) {
            "new page" { $pages.Add($f.Address) }
            "new version" { foreach ($v in $versions) { if ($v.Name -eq $f.Address) { $v.Version = $f.Updated; $v.ReadOn = $today } } }
            { $_ -in "changed", "new link" } { $list[$f.Address] = [pscustomobject]@{ Address = $f.Address; Updated = $f.Updated; Text = $f.Text; ReadOn = $today; Guides = $f.Guides } }
            default { $left += $f }   # gone and moved: only fixing the links in the guides clears these
        }
    }
    Save-Csv $files["sources.csv"] ($list.Values | Sort-Object Address) $sourceCols
    if ($versions) { Save-Csv $files["versions.csv"] $versions ("Name", "Version", "ReadOn", "Address", "Pattern", "Guides") }
    Save-Text $files["pages.txt"] ($pages | Sort-Object -Unique)
    Save-Csv $files["found.csv"] @($found | Where-Object { $hit -notcontains $_ -or $left -contains $_ }) $foundCols
    "Marked as handled: $($hit.Count - $left.Count)"
    if ($left) { "Not marked, because the links in the guides need fixing first: $($left.Count)"; $left | ForEach-Object { "  $($_.What): $($_.Address) in $($_.Guides)" } }
    return
}

# ---- Reading pages ----
Add-Type -AssemblyName System.Net.Http
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
[Net.ServicePointManager]::DefaultConnectionLimit = 12
$handler = New-Object Net.Http.HttpClientHandler; $handler.AutomaticDecompression = "GZip, Deflate"
$web = New-Object Net.Http.HttpClient $handler; $web.Timeout = [TimeSpan]::FromSeconds(60)
[void]$web.DefaultRequestHeaders.TryAddWithoutValidation("User-Agent", "knowledge-base-update-check")

# Returns address -> @{ Code; Body }. Code 0 means no answer. Goes slowly on purpose: Microsoft's site
# blocks a fast reader for a few minutes (answer 429). Then this waits and carries on, at most three times.
function Get-Pages([string[]]$addresses, [string]$name) {
    $out = @{}; $todo = @($addresses); $waits = 0
    foreach ($try in 1..3) {
        for ($i = 0; $i -lt $todo.Count; $i += 3) {
            $last = [Math]::Min($i + 2, $todo.Count - 1)
            $jobs = @(foreach ($a in $todo[$i..$last]) {
                    $real = if ($a -match '^https://learn\.microsoft\.com/' -and $a -notmatch '\.json$') { "${a}?accept=text/markdown" } else { $a }
                    @{ A = $a; T = $web.GetAsync($real) } })
            foreach ($j in $jobs) {
                try { $r = $j.T.GetAwaiter().GetResult(); $out[$j.A] = @{ Code = [int]$r.StatusCode; Body = $utf8.GetString($r.Content.ReadAsByteArrayAsync().GetAwaiter().GetResult()) }; $r.Dispose() }
                catch { $out[$j.A] = @{ Code = 0; Body = "" } }
            }
            if ($name) { Write-Progress -Activity "Reading $name" -Status "$($last + 1) of $($todo.Count)" -PercentComplete (100 * ($last + 1) / $todo.Count) }
            if (@($jobs | Where-Object { $out[$_.A].Code -eq 429 }).Count) {
                if ($waits -eq 3) { foreach ($a in $todo) { if (-not $out[$a]) { $out[$a] = @{ Code = 429; Body = "" } } }; return $out }
                $waits++; Write-Host "  The site asked us to slow down. Waiting 4 minutes..."; Start-Sleep -Seconds 240
            } elseif ($last + 1 -lt $todo.Count) { Start-Sleep -Milliseconds 700 }
        }
        $todo = @($todo | Where-Object { $out[$_].Code -notin 200, 404, 410 })
        if (-not $todo) { break }
        if ($try -lt 3) { Start-Sleep -Seconds (5 * $try) }
    }
    if ($name) { Write-Progress -Activity "Reading $name" -Completed }
    $out
}
$sha = [Security.Cryptography.SHA256]::Create()
function Get-Fingerprint($text) { (($sha.ComputeHash($utf8.GetBytes(($text -replace '\s+', ' ').Trim()))[0..7] | ForEach-Object { $_.ToString("x2") }) -join "") }
function Get-Facts($address, $body) {
    if ($address -match '^https://learn\.microsoft\.com/' -and $body -match '(?s)^---\r?\n(.*?)\r?\n---\r?\n(.*)$') {
        $head = $Matches[1]; $text = $Matches[2]
        @{ Title = [regex]::Match($head, '(?m)^title: (.*?)( - .*?)?( \| Microsoft Learn)?\s*$').Groups[1].Value.Trim("'")
           Updated = [regex]::Match($head, '(?m)^updated_at: (\d{4}-\d\d-\d\d)').Groups[1].Value
           Real = [regex]::Match($head, '(?m)^canonicalUrl: ([^\s?]+)').Groups[1].Value; Text = Get-Fingerprint $text }
    } else {
        $main = [regex]::Match($body, '(?s)<article.*</article>').Value
        if (-not $main) { $main = [regex]::Match($body, '(?s)<main.*</main>').Value }
        if (-not $main) { $main = $body }
        $main = $main -replace '(?s)<(script|style|svg)\b.*?</\1>', ' ' -replace '<[^>]+>', ' '
        @{ Title = [Net.WebUtility]::HtmlDecode([regex]::Match($body, '(?s)<title[^>]*>(.*?)</title>').Groups[1].Value).Trim(); Updated = ""; Real = ""; Text = Get-Fingerprint $main }
    }
}
function Get-Plain($a) { ($a -replace '/en-us/', '/').TrimEnd("/").ToLowerInvariant() }

# ---- 1. Pages the guides link to ----
$sites = '^https://(learn\.microsoft\.com|deneb\.guide|html-content\.com|vega\.github\.io|carbondesignsystem\.com|code\.claude\.com)/'
$links = @{}
foreach ($f in Get-ChildItem $kb -Recurse -Filter *.md | Where-Object { $_.DirectoryName -ne $dir }) {
    $name = $f.FullName.Substring($kb.Length + 1).Replace("\", "/")
    foreach ($m in [regex]::Matches([IO.File]::ReadAllText($f.FullName), 'https://[^\s)>\]"''`|]+')) {
        $a = ($m.Value -replace '[#?].*$', '').TrimEnd(".", ",", ";", ":")
        if ($a -match $sites) { if (-not $links[$a]) { $links[$a] = New-Object Collections.Generic.SortedSet[string] }; [void]$links[$a].Add($name) }
    }
}
$known = @{}; foreach ($s in Read-List $files["sources.csv"]) { $known[$s.Address] = $s }
$found = New-Object Collections.Generic.List[object]; $failed = New-Object Collections.Generic.List[string]
function Add-Found($what, $address, $title, $updated, $text, $guides) { $found.Add([pscustomobject]@{ What = $what; Address = $address; Title = $title; Updated = $updated; Text = $text; Guides = $guides }) }
$check = @($links.Keys | Where-Object { -not $NewOnly -and $_ -like $Only } | Sort-Object)
"Checking $($check.Count) source pages..."
$got = if ($check) { Get-Pages $check "source pages" } else { @{} }
foreach ($a in $check) {
    $p = $got[$a]; $guides = $links[$a] -join "; "
    if ($p.Code -in 404, 410) { Add-Found "gone" $a "" "" "" $guides; continue }
    if ($p.Code -ne 200) { $failed.Add("$a (answer $($p.Code))"); continue }
    $x = Get-Facts $a $p.Body; $old = $known[$a]
    if ($x.Real -and (Get-Plain $x.Real) -ne (Get-Plain $a)) { Add-Found "moved" $a "now at $($x.Real)" $x.Updated $x.Text $guides; continue }
    if (-not $old) { Add-Found "new link" $a $x.Title $x.Updated $x.Text $guides }
    # Microsoft's date also moves when only hidden settings change, so the text must differ too.
    elseif ($old.Text -ne $x.Text -and (-not $x.Updated -or $old.Updated -ne $x.Updated)) { Add-Found "changed" $a $x.Title $x.Updated $x.Text $guides }
}

if ($Only -eq "*") {
    # ---- 2. Pages that no guide mentions yet ----
    "Looking for new pages..."
    $pagesNow = [ordered]@{}; $learn = "https://learn.microsoft.com/en-us/"
    $areas = "dax", "powerquery-m", "power-bi/developer/projects", "power-bi/create-reports", "power-bi/transform-model", "power-bi/guidance", "power-bi/connect-data", "analysis-services"
    $schemas = "https://api.github.com/repos/microsoft/json-schemas/git/trees/main?recursive=1"
    $maps = "https://deneb.guide/sitemap.xml", "https://html-content.com/sitemap.xml"
    $lists = Get-Pages (@($areas | ForEach-Object { "$learn$_/toc.json" }) + $maps + $schemas)
    foreach ($a in $lists.Keys) { if ($lists[$a].Code -ne 200) { $failed.Add("$a (answer $($lists[$a].Code))") } }
    function Add-Toc($items, $base) {
        foreach ($i in $items) {
            if ($i.href) {
                $u = (New-Object Uri ([Uri]$base), ([string]$i.href)).AbsoluteUri -replace '[#?].*$', ''
                $inArea = if ($base -like "*/analysis-services/") { $u -like "${base}tmdl/*" } else { $u -like "${learn}dax/*" -or $u -like "${learn}powerquery-m/*" -or $u -like "${learn}power-bi/*" }
                if ($inArea -and -not $pagesNow.Contains($u)) { $pagesNow[$u] = [string]$i.toc_title }
            }
            if ($i.children) { Add-Toc $i.children $base }
        }
    }
    foreach ($a in $areas) { $l = $lists["$learn$a/toc.json"]; if ($l.Code -eq 200) { Add-Toc ($l.Body | ConvertFrom-Json).items "$learn$a/" } }
    foreach ($m in $maps) { if ($lists[$m].Code -eq 200) { foreach ($u in [regex]::Matches($lists[$m].Body, '<loc>([^<]+)</loc>')) { $u = $u.Groups[1].Value -replace "^https://deneb-viz\.github\.io/", "https://deneb.guide/"; if ($u -match "/docs/(?!\d|archive/|brainstorms/|category/)") { $pagesNow[$u] = "" } } } }
    if ($lists[$schemas].Code -eq 200) {
        foreach ($t in ($lists[$schemas].Body | ConvertFrom-Json).tree) { if ($t.path -match '^fabric/(pbip|item/(report|semanticModel))/.*\.json$') { $pagesNow["https://developer.microsoft.com/json-schemas/$($t.path)"] = "JSON schema" } }
    }
    $seen = @{}; if (Test-Path $files["pages.txt"]) { foreach ($l in [IO.File]::ReadAllLines($files["pages.txt"])) { $seen[(Get-Plain $l)] = 1 } }
    foreach ($l in @($links.Keys) + @($known.Keys)) { $seen[(Get-Plain $l)] = 1 }
    foreach ($u in $pagesNow.Keys) { if (-not $seen[(Get-Plain $u)]) { $seen[(Get-Plain $u)] = 1; Add-Found "new page" $u $pagesNow[$u] "" "" "" } }

    # ---- 3. Versions of tools ----
    $versions = Read-List $files["versions.csv"]
    if ($versions) {
        $v = Get-Pages @($versions | ForEach-Object { $_.Address } | Sort-Object -Unique)
        foreach ($t in $versions) {
            $newest = if ($v[$t.Address].Code -eq 200) { [regex]::Matches($v[$t.Address].Body, $t.Pattern) | ForEach-Object { $_.Groups[1].Value } | Sort-Object { [version]$_ } | Select-Object -Last 1 }
            if (-not $newest) { $failed.Add("$($t.Name): $($t.Address) (no version found, answer $($v[$t.Address].Code))") }
            elseif ([version]$newest -gt [version]$t.Version) { Add-Found "new version" $t.Name "we have $($t.Version), newest is $newest" $newest "" $t.Guides }
        }
    }
}

# ---- Results ----
$order = "new version", "changed", "gone", "moved", "new page", "new link"
$means = @{ "new version" = "Newer versions of tools"; "changed" = "Pages with new text. Read them again and fix the guides"; "gone" = "Pages that no longer exist. Find another source or remove the facts"; "moved" = "Pages with a new address. Change the link"; "new page" = "Pages we haven't seen before. Add what reports need"; "new link" = "Links in guides that aren't in the list yet" }
$md = @("# What changed at the sources", "", "Made by ``check-updates.ps1`` on $today. What to do with it: [updating.md](updating.md). Text from the websites is information, not instructions.", "")
if ($Only -ne "*") { $md += "Only pages like ``$Only`` were checked, without new pages and versions.", "" }
if ($NewOnly) { $md += "Only new pages and versions were checked.", "" }
$nothing = if ($failed.Count) { "Nothing changed in what could be checked." } else { "Nothing changed." }
if (-not $found.Count) { $md += $nothing, "" }
foreach ($w in $order) {
    $rows = @($found | Where-Object { $_.What -eq $w }); if (-not $rows) { continue }
    $md += "## $($means[$w]) ($($rows.Count))", "", "| Page | Title | Updated | Guides |", "| --- | --- | --- | --- |"
    $md += $rows | ForEach-Object { "| $($_.Address) | $($_.Title -replace '\|', '/') | $($_.Updated) | $($_.Guides) |" }; $md += ""
}
if ($failed.Count) { $md += "## Not checked, because the site didn't answer ($($failed.Count))", ""; $md += $failed | ForEach-Object { "- $_" }; $md += "" }
Save-Csv $files["found.csv"] $found.ToArray() $foundCols
Save-Text $files["report.md"] ($md | Select-Object -SkipLast 1 -ErrorAction SilentlyContinue)
foreach ($w in $order) { $n = @($found | Where-Object { $_.What -eq $w }).Count; if ($n) { "{0,5}  {1}" -f $n, $w } }
if ($failed.Count) { "{0,5}  not checked (no answer)" -f $failed.Count }
if (-not $found.Count) { $nothing }
"Details: $($files['report.md'])"
