$ErrorActionPreference = "Stop"

$checker = Join-Path $PSScriptRoot "start_ai_backend.ps1"

Write-Host "The AI model runs on SiliconFlow; no local model download is required."
Write-Host ""
& powershell -NoProfile -ExecutionPolicy Bypass -File $checker
exit $LASTEXITCODE
