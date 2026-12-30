# Must be run as administrator
# Prerequisite: Manually turn off "Tamper Protection" in Windows Security

Write-Host "[*] Attempting to disable Windows Defender..." -ForegroundColor Yellow

# 1. Disable real-time monitoring
Set-MpPreference -DisableRealtimeMonitoring $true -Force -ErrorAction SilentlyContinue
Set-MpPreference -DisableBehaviorMonitoring $true -Force -ErrorAction SilentlyContinue
Set-MpPreference -DisableIOAVProtection $true -Force -ErrorAction SilentlyContinue

# 2. Set policy registry keys
$regPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows Defender"
if (-not (Test-Path $regPath)) { New-Item -Path $regPath -Force | Out-Null }
New-ItemProperty -Path $regPath -Name "DisableAntiSpyware" -Value 1 -PropertyType DWord -Force -ErrorAction SilentlyContinue
New-ItemProperty -Path $regPath -Name "DisableAntiVirus" -Value 1 -PropertyType DWord -Force -ErrorAction SilentlyContinue
New-ItemProperty -Path $regPath -Name "ServiceKeepAlive" -Value 0 -PropertyType DWord -Force -ErrorAction SilentlyContinue

# 3. Stop core services
$services = @("WinDefend", "WdNisSvc", "SecurityHealthService")
foreach ($svc in $services) {
    Stop-Service -Name $svc -Force -ErrorAction SilentlyContinue
    Set-Service -Name $svc -StartupType Disabled -ErrorAction SilentlyContinue
}

Write-Host "[*] Execution complete. Please reboot to take effect." -ForegroundColor Green
Write-Host "[!] If it fails, Tamper Protection is not turned off." -ForegroundColor Red