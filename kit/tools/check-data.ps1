# Looks through CSV and Excel files before a report is built: types, blanks, duplicates, odd dates and likely links.
# Changes nothing. Use: & "kit/tools/check-data.ps1" "C:\Data"   (a file or a folder)
# Reads the first -MaxRows rows of each table. -NoExamples leaves values out of the output.
param([Parameter(Mandatory)][string]$Path, [int]$MaxRows = 50000, [switch]$NoExamples)
try { [Console]::OutputEncoding = [Text.Encoding]::UTF8 } catch { }
$inv = [Globalization.CultureInfo]::InvariantCulture
Add-Type -AssemblyName Microsoft.VisualBasic, System.IO.Compression, System.IO.Compression.FileSystem

function Read-Csv($file) {
    $bytes = [IO.File]::ReadAllBytes($file); $note = @()
    try { $text = (New-Object Text.UTF8Encoding $false, $true).GetString($bytes); $enc = "65001 (UTF-8)" }
    catch {
        try { [Text.Encoding]::RegisterProvider([Text.CodePagesEncodingProvider]::Instance) } catch { }
        $text = [Text.Encoding]::GetEncoding(1252).GetString($bytes); $enc = "1252 (Windows), not UTF-8"
    }
    $text = $text.TrimStart([char]0xFEFF)
    $first = @($text -split "\r?\n", 6)[0..4] -join "`n"
    $delim = ",", ";", "`t", "|" | Sort-Object { -($first.Split([char]$_).Count) } | Select-Object -First 1
    $p = New-Object Microsoft.VisualBasic.FileIO.TextFieldParser (New-Object IO.StringReader $text)
    $p.SetDelimiters($delim); $p.HasFieldsEnclosedInQuotes = $true; $p.TrimWhiteSpace = $false
    $rows = New-Object Collections.Generic.List[object]; $bad = 0
    while (-not $p.EndOfData -and $rows.Count -le $MaxRows + 20) { try { $rows.Add($p.ReadFields()) } catch { $bad++ } }
    if ($bad) { $note += "$bad lines couldn't be read (broken quotes?)" }
    $name = switch ($delim) { "`t" { "tab" } default { $delim } }
    @{ Name = [IO.Path]::GetFileName($file); Rows = $rows; Info = "CSV, separator '$name', encoding $enc"; Notes = $note; More = -not $p.EndOfData }
}

function Read-Xlsx($file) {
    $fs = New-Object IO.FileStream $file, "Open", "Read", "ReadWrite"
    $zip = New-Object IO.Compression.ZipArchive $fs
    function Get-Part($n) { $e = $zip.GetEntry($n); if ($e) { $r = New-Object IO.StreamReader $e.Open(); $x = New-Object Xml.XmlDocument; $x.LoadXml($r.ReadToEnd()); $r.Close(); , $x } }
    $strings = New-Object Collections.Generic.List[string]
    $ss = Get-Part "xl/sharedStrings.xml"
    if ($ss) { foreach ($si in $ss.DocumentElement.ChildNodes) { $strings.Add((@($si.SelectNodes(".//*[local-name()='t' and not(ancestor::*[local-name()='rPh'])]") | ForEach-Object { $_.InnerText }) -join "")) } }
    $dateStyle = @{}; $st = Get-Part "xl/styles.xml"
    if ($st) {
        $custom = @{}; foreach ($f in $st.SelectNodes("//*[local-name()='numFmts']/*")) { $custom[$f.numFmtId] = $f.formatCode }
        $i = 0; foreach ($xf in $st.SelectNodes("//*[local-name()='cellXfs']/*")) {
            $id = [int]$xf.numFmtId; $code = ("$($custom["$id"])" -replace '"[^"]*"|\[[^\]]*\]|\\.', '')
            if (($id -ge 14 -and $id -le 17) -or $id -eq 22 -or $code -match '[dy]') { $dateStyle[$i] = 1 }; $i++
        }
    }
    $rels = @{}; foreach ($r in (Get-Part "xl/_rels/workbook.xml.rels").DocumentElement.ChildNodes) { $rels[$r.Id] = $r.Target }
    $wb = Get-Part "xl/workbook.xml"; $base = if ($wb.SelectSingleNode("//*[local-name()='workbookPr']").date1904 -in "1", "true") { 1462 } else { 0 }
    foreach ($sh in $wb.SelectNodes("//*[local-name()='sheet']")) {
        $rid = $sh.GetAttribute("id", "http://schemas.openxmlformats.org/officeDocument/2006/relationships")
        $t = $rels[$rid]; $sx = Get-Part $(if ($t.StartsWith("/")) { $t.TrimStart("/") } else { "xl/$t" })
        if (-not $sx) { continue }
        $rows = New-Object Collections.Generic.List[object]; $err = 0; $more = $false; $notes = @()
        foreach ($row in $sx.SelectNodes("//*[local-name()='sheetData']/*")) {
            if ($rows.Count -gt $MaxRows + 20) { $more = $true; break }
            $v = New-Object Collections.Generic.List[string]
            foreach ($c in $row.ChildNodes) {
                $col = 0; foreach ($ch in ($c.r -replace '\d').ToCharArray()) { $col = $col * 26 + [int]$ch - 64 }
                while ($v.Count -lt $col - 1) { $v.Add("") }
                $raw = $c.SelectSingleNode("*[local-name()='v']"); $x = if ($raw) { $raw.InnerText } else { "" }
                if ($c.t -eq "s" -and $raw) { $x = $strings[[int]$x] } elseif ($c.t -eq "inlineStr") { $x = $c.InnerText } elseif ($c.t -eq "e") { $err++ }
                elseif ($c.t -eq "b") { $x = if ($x -eq "1") { "TRUE" } else { "FALSE" } }
                elseif ($raw -and $c.s -and $dateStyle[[int]$c.s] -and -not $c.t) { $x = [DateTime]::FromOADate([double]::Parse($x, $inv) + $base).ToString("yyyy-MM-dd HH:mm:ss", $inv) -replace ' 00:00:00$' }
                $v.Add($x)
            }
            $rows.Add($v.ToArray())
        }
        if ($err) { $notes += "$err cells hold an Excel error such as #N/A" }
        if ($sx.SelectSingleNode("//*[local-name()='mergeCell']")) { $notes += "has merged cells" }
        if ($sh.state) { $notes += "the sheet is hidden" }
        $tables = @($sx.SelectNodes("//*[local-name()='tablePart']")).Count
        if ($tables) { $notes += "holds $tables Excel table(s): load the table, not the sheet" }
        @{ Name = "$([IO.Path]::GetFileName($file)) > $($sh.name)"; Rows = $rows; Info = "Excel sheet"; Notes = $notes; More = $more }
    }
    $zip.Dispose(); $fs.Dispose()
}

$item = Get-Item $Path
$files = if ($item.PSIsContainer) { Get-ChildItem $item -Recurse -File | Where-Object { $_.Extension -in ".csv", ".txt", ".tsv", ".xlsx", ".xlsm" -and $_.Name -notlike "~*" } } else { $item }
if (-not $files) { "No CSV or Excel files found. Save .xls and .xlsb files as .xlsx first."; exit 1 }
$all = @()
foreach ($f in $files) {
    try { $tables = @(if ($f.Extension -in ".xlsx", ".xlsm") { Read-Xlsx $f.FullName } else { Read-Csv $f.FullName }) }
    catch { "## $($f.Name)`nPROBLEM: couldn't read it ($($_.Exception.Message)). Protected with a password?`n"; continue }
    foreach ($t in $tables) {
        "## $($t.Name)"; $rows = $t.Rows
        $width = ($rows | ForEach-Object { $_.Count } | Measure-Object -Maximum).Maximum
        if (-not $width) { "Empty.`n"; continue }
        # The header is the first row that is nearly as full as the fullest row nearby
        $fill = @(for ($i = 0; $i -lt [Math]::Min(20, $rows.Count); $i++) { @($rows[$i] | Where-Object { "$_".Trim() }).Count })
        $max = ($fill | Measure-Object -Maximum).Maximum; $h = 0; while ($fill[$h] -lt $max * 0.7) { $h++ }
        $head = @($rows[$h]); $body = @(); if ($rows.Count -gt $h + 1) { $body = $rows.GetRange($h + 1, $rows.Count - $h - 1) }
        $empty = @($body | Where-Object { -not ("$($_ -join '')".Trim()) }).Count
        $body = @($body | Where-Object { "$($_ -join '')".Trim() })
        "$($t.Info). $($body.Count)$(if ($t.More) { '+' }) rows, $width columns."
        foreach ($n in $t.Notes) { "- $n" }
        if ($h) { "- $h row(s) above the header, to skip" }
        if ($empty) { "- $empty empty rows" }
        $dup = $body.Count - (New-Object Collections.Generic.HashSet[string] (, [string[]]@($body | ForEach-Object { $_ -join [string][char]1 }))).Count
        if ($dup) { "- $dup rows are exact copies of another row" }
        $tot = @($body | Where-Object { "$(@($_ | Where-Object { "$_".Trim() })[0])" -match '^\s*(grand |sub)?total\b' }).Count
        if ($tot) { "- $tot total row(s) mixed in with the data" }
        $wide = @($head | Where-Object { "$_" -match '^\s*((jan|feb|mar|apr|may|jun|jul|aug|sep|oct|nov|dec)[a-z]*\W*(\d{2,4})?|(19|20)\d\d(\W\d{1,2}(\W\d{1,2}.*)?)?|(q[1-4]|w(eek)? ?\d+)\W*(\d{2,4})?)\s*$' }).Count
        if ($wide -ge 3) { "- $wide columns are named after a period. Turn them into rows with Table.UnpivotOtherColumns" }
        ""; "| Column | Type | Blank | Different | Range or examples | Look at |"; "| --- | --- | --- | --- | --- | --- |"
        $names = @{}; $dateCols = @()
        for ($i = 0; $i -lt $width; $i++) {
            $n = if ($i -lt $head.Count) { "$($head[$i])" } else { "" }; $look = @()
            if (-not $n.Trim()) { $n = "(no name, column $($i + 1))"; $look += "no header" } elseif ($n -ne $n.Trim()) { $look += "spaces around the header" }
            $n = $n.Trim(); if ($names[$n]) { $look += "header used twice" }; $names[$n] = 1
            $vals = New-Object Collections.Generic.List[string]; $space = 0
            foreach ($r in $body) { $x = if ($i -lt $r.Count) { "$($r[$i])" } else { "" }; if ($x.Trim()) { if ($x -ne $x.Trim()) { $space++ }; $vals.Add($x.Trim()) } }
            $blank = $body.Count - $vals.Count
            $num = 0; $money = 0; $iso = 0; $dmy = 0; $mdy = 0; $either = 0; $named = 0; $zero = 0; $fut = 0; $neg = 0; $other = New-Object Collections.Generic.List[string]; $nums = New-Object Collections.Generic.List[double]; $dates = New-Object Collections.Generic.List[datetime]
            foreach ($x in $vals) {
                $d = 0.0; $dt = [datetime]::MinValue
                if ($x -match '^[-+]?\d+(\.\d+)?([eE][-+]?\d+)?$') { $num++; $d = [double]::Parse($x, $inv); $nums.Add($d); if ($x -match '^0\d') { $zero++ } }
                elseif ($x -match '^\(?[-+]?[\$\u20AC\u00A3\u09F3]?\s?[-+]?\d{1,3}([, ]\d{2,3})*(\.\d+)?\s?[%\$\u20AC\u00A3]?\)?$') { $money++; if ([double]::TryParse(($x -replace '[^\d.]'), "Any", $inv, [ref]$d)) { $nums.Add($(if ($x -match '^\(|-') { - $d } else { $d })) } }
                elseif ($x -match '^\d{4}-\d{1,2}-\d{1,2}' -and [datetime]::TryParse($x, $inv, "None", [ref]$dt)) { $iso++; $dates.Add($dt) }
                elseif ($x -match '^(\d{1,2})[/.\-](\d{1,2})[/.\-](\d{2,4})') { $a = [int]$Matches[1]; $b = [int]$Matches[2]; if ($a -gt 12 -and $b -le 12) { $dmy++ } elseif ($b -gt 12 -and $a -le 12) { $mdy++ } elseif ($a -le 12) { $either++ } else { $other.Add($x) } }
                elseif ($x -match '[A-Za-z]{3}' -and $x -match '\d{4}|\d{1,2}[- ][A-Za-z]{3}' -and $x -match '^[\dA-Za-z ,\-]+$' -and [datetime]::TryParse($x, $inv, "None", [ref]$dt)) { $named++; $dates.Add($dt) }
                else { $other.Add($x) }
            }
            $dateN = $iso + $dmy + $mdy + $either + $named; $c = [Math]::Max(1, $vals.Count)
            $set = New-Object Collections.Generic.HashSet[string] (, [string[]]$vals.ToArray()); $range = ""
            if (-not $vals.Count) { $type = "empty"; $look += "nothing in it, leave it out" }
            elseif ($dateN / $c -ge 0.8) {
                $type = "date"; $fmt = $null
                $how = @(); if ($iso) { $how += "$iso as 2025-12-31 or a real Excel date" }; if ($dmy) { $how += "$dmy day first" }; if ($mdy) { $how += "$mdy month first" }; if ($either) { $how += "$either could be either" }; if ($named) { $how += "$named with a month name" }
                if ($how.Count -gt 1 -or $either) { $look += "date styles: " + ($how -join ", ") }
                if ($dmy -and $mdy) { $look += "**day first and month first are mixed**" }
                if ($dmy + $mdy + $either -and -not ($dmy -and $mdy)) {
                    $fmt = if ($mdy) { "M/d/yyyy", "M/d/yy" } else { "d/M/yyyy", "d/M/yy" }
                    foreach ($x in $vals) { $q = (($x -split ' ')[0] -replace '[.\-]', '/'); if ($q -match '^\d{1,2}/' -and [datetime]::TryParseExact($q, [string[]]$fmt, $inv, "None", [ref]$dt)) { $dates.Add($dt) } }
                }
                # Keep each row's date, to compare date columns with each other below
                $byRow = New-Object 'object[]' $body.Count
                for ($k = 0; $k -lt $body.Count; $k++) {
                    $q = if ($i -lt $body[$k].Count) { "$($body[$k][$i])".Trim() } else { "" }
                    if ($q -match '^\d{1,2}[/.\-]\d') { if ($fmt -and [datetime]::TryParseExact((($q -split ' ')[0] -replace '[.\-]', '/'), [string[]]$fmt, $inv, "None", [ref]$dt)) { $byRow[$k] = $dt } }
                    elseif ($q -and [datetime]::TryParse($q, $inv, "None", [ref]$dt)) { $byRow[$k] = $dt }
                }
                $dateCols += @{ Name = $n; Rows = $byRow }
                if ($dates.Count) { $s = $dates | Sort-Object; $range = "$($s[0].ToString('yyyy-MM-dd')) to $($s[$s.Count-1].ToString('yyyy-MM-dd'))"; $fut = @($dates | Where-Object { $_ -gt (Get-Date) }).Count; if ($fut) { $look += "$fut in the future" }; $old = @($dates | Where-Object { $_.Year -lt 1950 }).Count; if ($old) { $look += "$old before 1950" } }
                if ($other.Count + $num + $money) { $look += "$($other.Count + $num + $money) aren't dates" }
            }
            elseif (($num + $money) / $c -ge 0.8) {
                $type = if ($zero) { "code (text)" } elseif (@($nums | Where-Object { $_ -ne [Math]::Floor($_) }).Count) { "decimal number" } else { "whole number" }
                $s = $nums | Measure-Object -Minimum -Maximum; $range = "$($s.Minimum) to $($s.Maximum)"
                if ($zero) { $look += "starts with 0: keep as text" }
                if ($money) { $look += "$money with a currency sign, comma or % in the text" }
                $neg = @($nums | Where-Object { $_ -lt 0 }).Count; if ($neg) { $look += "$neg below zero" }
                if ($other.Count + $dateN) { $look += "$($other.Count + $dateN) aren't numbers$(if (-not $NoExamples -and $other.Count) { ': ' + (@($other | Select-Object -Unique -First 3) -join ', ') })" }
            }
            else {
                $type = "text"; if (($num + $money + $dateN) / $c -ge 0.3) { $look += "mix of text and numbers or dates" }
                $low = @{}; foreach ($x in $set) { $k = ($x.ToLowerInvariant() -replace '[\s._\-]+', ' ').Trim(); if ($low[$k]) { $low[$k] += $x } else { $low[$k] = @($x) } }
                $same = @($low.Values | Where-Object { $_.Count -gt 1 }); if ($same.Count) { $look += "$($same.Count) name(s) written in more than one way$(if (-not $NoExamples) { ': ' + (@($same | Select-Object -First 2 | ForEach-Object { $_ -join ' = ' }) -join '; ') })" }
                $fake = @($vals | Where-Object { $_ -match '^(n/?a|null|none|unknown|tbd|-+|\?+|#n/a)$' }).Count; if ($fake) { $look += "$fake say N/A, unknown or similar" }
                if (@($vals | Select-Object -First 200 | Where-Object { $_ -match '^\S+@\S+\.\S+$' }).Count -gt 5) { $look += "e-mail addresses: is this needed?" }
                if (-not $NoExamples) { $range = @($set | Select-Object -First 3 | ForEach-Object { if ($_.Length -gt 25) { $_.Substring(0, 25) + "..." } else { $_ } }) -join ", " }
            }
            if ($space) { $look += "$space with spaces around them" }
            $unique = $vals.Count -gt 1 -and $set.Count -eq $vals.Count -and -not $blank
            if ($unique -and ($type -in "text", "code (text)" -or ($type -eq "whole number" -and $n -match '(id|key|code|no|number|nr)\.?$'))) { $look += "unique: could be the key" } elseif ($vals.Count -gt 1 -and $set.Count -eq 1) { $look += "always the same" }
            elseif ($n -match '(^|[ _])(id|key|code|no|number)$|[a-z]I[dD]$' -and $vals.Count -gt 20 -and $set.Count / $vals.Count -gt 0.9) { $look += "$($vals.Count - $set.Count) repeats: is it meant to be a key?" }
            "| $($n -replace '\|', '/') | $type | $(if ($blank) { "$blank ($([Math]::Round(100 * $blank / [Math]::Max(1, $body.Count)))%)" } else { '0' }) | $($set.Count) | $($range -replace '\|', '/') | $(($look -join '; ') -replace '\|', '/') |"
            $all += [pscustomobject]@{ Table = $t.Name; Column = $n; Type = $type; Set = $set; Unique = ($set.Count -ge 0.85 * $vals.Count -and $vals.Count -gt 1); Clean = $unique }
        }
        # Two dates that nearly always come in one order, such as arrived and left: name the rows where they don't
        for ($a = 0; $a -lt $dateCols.Count; $a++) { for ($b = $a + 1; $b -lt $dateCols.Count; $b++) {
            $less = 0; $more = 0
            for ($k = 0; $k -lt $body.Count; $k++) { $x = $dateCols[$a].Rows[$k]; $y = $dateCols[$b].Rows[$k]; if ($x -and $y) { if ($x -lt $y) { $less++ } elseif ($x -gt $y) { $more++ } } }
            $few = [Math]::Min($less, $more)
            if ($few -and $few -le 0.1 * ($less + $more)) {
                $early, $late = if ($less -gt $more) { $dateCols[$a].Name, $dateCols[$b].Name } else { $dateCols[$b].Name, $dateCols[$a].Name }
                ""; "- **$few row(s) have [$late] before [$early]**, against $([Math]::Max($less, $more)) the other way round. Ask which is right"
            }
        } }
        ""
    }
}
# A link: nearly every value on the many side is also in a column with (almost) no repeats in another table
"## Likely links between tables"; ""; $found = $false
function Get-Plain($set) { $o = New-Object Collections.Generic.HashSet[string]; foreach ($x in $set) { [void]$o.Add(($x.ToLowerInvariant() -replace '[\s._\-]+', ' ').Trim()) }; , $o }
foreach ($c in $all) { $c | Add-Member Plain $(if ($c.Type -eq "text") { Get-Plain $c.Set } else { $c.Set }) }
foreach ($one in $all | Where-Object { $_.Unique -and $_.Type -notin "date", "decimal number", "empty" }) {
    foreach ($many in $all | Where-Object { $_.Table -ne $one.Table -and $_.Set.Count -ge 2 -and $_.Type -notin "date", "decimal number", "empty" }) {
        if ($many.Unique -and "$($many.Table)$($many.Column)" -lt "$($one.Table)$($one.Column)" -and $many.Set.Count -eq $one.Set.Count) { continue }
        $nameMatch = ($many.Column -replace '[\s_]').ToLower() -eq ($one.Column -replace '[\s_]').ToLower()
        $miss = @($many.Set | Where-Object { -not $one.Set.Contains($_) }); $hit = 1 - $miss.Count / $many.Set.Count
        # The same names written in other ways (CAT, cat) still show that the tables belong together
        $fix = ""
        if ($miss.Count -and $many.Type -eq "text" -and $one.Type -eq "text") {
            $left = @($many.Plain | Where-Object { -not $one.Plain.Contains($_) }); $loose = 1 - $left.Count / $many.Plain.Count
            if ($loose -gt $hit) { $hit = $loose; $miss = $left; $fix = ". **Only after names are written in one way: trim them and fix the capitals first**" }
        }
        if (($nameMatch -and $hit -ge 0.5) -or ($hit -ge 0.9 -and $many.Type -notin "whole number")) {
            $found = $true
            "- **$($many.Table)** [$($many.Column)] to **$($one.Table)** [$($one.Column)]: $([Math]::Round(100 * $hit))% of the values match$(if ($miss.Count) { ", $($miss.Count) don't" + $(if (-not $NoExamples) { ': ' + (@($miss | Select-Object -First 5) -join ', ') }) })$(if (-not $one.Clean) { '. **The one side has repeats or blanks: fix that first**' })$fix"
        }
    }
}
if (-not $found) { "None found by matching values." }
