# Used by the other scripts: finds the folder with Power BI Desktop's program files.
function Find-DesktopBin {
    $store = $null
    try { $store = (Get-AppxPackage Microsoft.MicrosoftPowerBIDesktop -ErrorAction Stop | Select-Object -First 1).InstallLocation } catch { }
    foreach ($p in @($(if ($store) { Join-Path $store "bin" }), "$env:ProgramFiles\Microsoft Power BI Desktop\bin")) {
        if ($p -and (Test-Path (Join-Path $p "Microsoft.PowerBI.Tabular.dll"))) { return $p }
    }
}
