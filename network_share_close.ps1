
$hNetShare = New-Object -ComObject HNetCfg.HNetShare
$allConn = $hNetShare.EnumEveryConnection
$connProp = $hNetShare.NetConnectionProps

$wanAdapter = $null

foreach ($conn in $allConn) {
    $name = $connProp.Invoke($conn).Name
    if ($name -eq "WLAN") {
        $wanAdapter = $conn
        Write-Host "find WLAN"
    }
}

if (-not $wanAdapter) {
    Write-Error "not WLAN"
    pause
    exit 1
}

$shareCfg = $hNetShare.INetSharingConfigurationForINetConnection.Invoke($wanAdapter)
$shareCfg.DisableSharing()

Write-Host "`n=== close ==="
Write-Host "Work"
pause