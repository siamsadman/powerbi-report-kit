# Asks a project that is open in Power BI Desktop a question in DAX. Read only, unless you add -Refresh.
# Use: & "kit/tools/ask-model.ps1" -Name Sales -Query 'EVALUATE ROW("Revenue", [Revenue])'
#      & "kit/tools/ask-model.ps1" -Name Sales -File "checks.dax"
param([string]$Name, [string]$Query, [string]$File, [int]$Rows = 50, [switch]$Refresh)
try { [Console]::OutputEncoding = [Text.Encoding]::UTF8 } catch { }
. "$PSScriptRoot/find-desktop.ps1"
$bin = Find-DesktopBin
if (-not $bin) { "Power BI Desktop wasn't found."; exit 1 }
[void][Reflection.Assembly]::LoadFrom((Join-Path $bin "Microsoft.PowerBI.AdomdClient.dll"))
$open = @(Get-Process PBIDesktop -ErrorAction SilentlyContinue | Where-Object { $_.MainWindowTitle -and (-not $Name -or $_.MainWindowTitle -like "$Name*") })
if ($open.Count -ne 1) { "Found $($open.Count) open projects that match: $($open.MainWindowTitle -join ', '). Open one, or use -Name."; exit 1 }
# Desktop's own engine, and the port it listens on. The first way fails in some shells, so there's a second way for each
$id = $null; $port = $null
try { $id = (Get-CimInstance Win32_Process -Filter "Name='msmdsrv.exe' AND ParentProcessId=$($open[0].Id)" -ErrorAction Stop).ProcessId } catch {
    $all = @(Get-Process msmdsrv -ErrorAction SilentlyContinue)
    $id = ($all | Where-Object { $_.Parent.Id -eq $open[0].Id } | Select-Object -First 1).Id
    if (-not $id -and $all.Count -eq 1) { $id = $all[0].Id }
    if (-not $id -and $all.Count -gt 1) { "Can't tell which engine belongs to this project. Close the other projects, or use PowerShell 7 (pwsh)."; exit 1 }
}
if (-not $id) { "The project is still opening. Try again in a moment."; exit 1 }
try { $port = (Get-NetTCPConnection -OwningProcess $id -State Listen -ErrorAction Stop | Select-Object -First 1).LocalPort } catch {
    $port = netstat -ano -p TCP | Where-Object { $_ -match "127\.0\.0\.1:(\d+)\s+0\.0\.0\.0:0\s+\S+\s+$id\s*$" } | ForEach-Object { $Matches[1] } | Select-Object -First 1
}
if (-not $port) { "The project is still opening. Try again in a moment."; exit 1 }
$c = New-Object Microsoft.AnalysisServices.AdomdClient.AdomdConnection "Data Source=localhost:$port"
$c.Open()
try {
    if ($Refresh) {
        $db = $c.GetSchemaDataSet("DBSCHEMA_CATALOGS", $null).Tables[0].Rows[0].CATALOG_NAME
        $k = $c.CreateCommand(); $k.CommandText = '{"refresh":{"type":"full","objects":[{"database":"' + $db + '"}]}}'
        [void]$k.ExecuteNonQuery(); "Refreshed."
    }
    if ($File) { $Query = [IO.File]::ReadAllText((Resolve-Path $File).Path) }
    if ($Query) {
        $k = $c.CreateCommand(); $k.CommandText = $Query; $r = $k.ExecuteReader(); $n = 0
        do {
            (0..($r.FieldCount - 1) | ForEach-Object { $r.GetName($_) }) -join " | "
            $n = 0
            while ($r.Read()) { $n++; if ($n -le $Rows) { (0..($r.FieldCount - 1) | ForEach-Object { if ($r.IsDBNull($_)) { "(blank)" } else { "$($r.GetValue($_))" } }) -join " | " } }
            if ($n -gt $Rows) { "... $n rows in all" }
            ""
        } while ($r.NextResult())
        $r.Close()
    }
} catch { $e = $_.Exception; while ($e.InnerException) { $e = $e.InnerException }; "ERROR: $($e.Message)"; exit 1 } finally { $c.Close() }
