$hNetShare = New-Object -ComObject HNetCfg.HNetShare
$allConn = $hNetShare.EnumEveryConnection
$connProp = $hNetShare.NetConnectionProps

foreach ($conn in $allConn) {
    $cfg = $hNetShare.INetSharingConfigurationForINetConnection.Invoke($conn)
    try {
        $cfg.DisableSharing()
        Write-Host "$($connProp.Invoke($conn).Name)"
    }
    catch {}
}