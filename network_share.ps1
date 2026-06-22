# ICS共享COM对象
$hNetShare = New-Object -ComObject HNetCfg.HNetShare
$allConn = $hNetShare.EnumEveryConnection
$connProp = $hNetShare.NetConnectionProps

$wanAdapter = $null    # 外网 WLAN
$vmAdapter = $null     # Hyper-V vEthernet虚拟网卡

# 遍历匹配网卡
foreach ($conn in $allConn) {
    $name = $connProp.Invoke($conn).Name
    Write-Host "detect：$name"

    if ($name -eq "WLAN") {
        $wanAdapter = $conn
        Write-Host "find WLAN"
    }
    if ($name -match "^vEthernet \(") {
        $vmAdapter = $conn
        Write-Host "find v ethernet $name"
    }
}

# 校验网卡
if (-not $wanAdapter -or -not $vmAdapter) {
    Write-Error "not find WLAN or vEthernet adapter"
    pause
    exit 1
}

# 1. 将WLAN设为共享外网（Public=0）
$wanCfg = $hNetShare.INetSharingConfigurationForINetConnection.Invoke($wanAdapter)
$wanCfg.EnableSharing(0)

# 2. 将Hyper-V虚拟网卡设为共享内网（Private=1）
$vmCfg = $hNetShare.INetSharingConfigurationForINetConnection.Invoke($vmAdapter)
$vmCfg.EnableSharing(1)

Write-Host "`n=== OK
==="
pause