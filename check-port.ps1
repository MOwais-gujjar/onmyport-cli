<#
.SYNOPSIS
    Check local listening TCP ports and test remote TCP reachability.
.DESCRIPTION
    Companion CLI script for https://onmyport.com
.EXAMPLE
    .\check-port.ps1 -TargetHost "onmyport.com" -Port 443
#>

param(
    [Parameter(Mandatory = $false)]
    [string]$TargetHost = "127.0.0.1",

    [Parameter(Mandatory = $true)]
    [ValidateRange(1, 65535)]
    [int]$Port
)

Write-Host "`n=== Local Listening Socket Check (Port $Port) ===" -ForegroundColor Cyan
$localBindings = Get-NetTCPConnection -State Listen -LocalPort $Port -ErrorAction SilentlyContinue
if ($localBindings) {
    $localBindings | Select-Object LocalAddress, LocalPort, OwningProcess | Format-Table -AutoSize
} else {
    Write-Host "No local process is listening on TCP port $Port." -ForegroundColor Yellow
}

Write-Host "=== Remote TCP Handshake Test ($TargetHost : $Port) ===" -ForegroundColor Cyan
$result = Test-NetConnection -ComputerName $TargetHost -Port $Port -WarningAction SilentlyContinue
if ($result.TcpTestSucceeded) {
    Write-Host "OPEN: $TargetHost`:$Port is reachable." -ForegroundColor Green
} else {
    Write-Host "CLOSED/FILTERED: $TargetHost`:$Port is not reachable." -ForegroundColor Red
    Write-Host "Tip: Test external WAN reachability at https://onmyport.com" -ForegroundColor Gray
}
