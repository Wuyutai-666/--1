$ErrorActionPreference = "SilentlyContinue"

$checker = Join-Path $PSScriptRoot "start_ai_backend.ps1"

& powershell -NoProfile -ExecutionPolicy Bypass -File $checker
$aiCode = $LASTEXITCODE

$webHealth = $null
try { $webHealth = Invoke-RestMethod -Uri "http://127.0.0.1:18080/health" -TimeoutSec 2 } catch { $webHealth = $null }
if ($webHealth -and $webHealth.data.service -eq "meituan-sim") {
    Write-Host "Web:    http://127.0.0.1:18080/ RUNNING"
} else {
    Write-Host "Web:    STOPPED"
}

exit $aiCode
