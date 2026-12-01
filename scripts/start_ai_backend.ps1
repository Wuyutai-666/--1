$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$baseUrl = "https://api.siliconflow.cn/v1"
$model = "Qwen/Qwen3.6-35B-A3B"

function Import-DotEnv {
    param([string]$Path)
    if (-not (Test-Path -LiteralPath $Path)) { return }
    Get-Content -LiteralPath $Path | ForEach-Object {
        if ($_ -match '^\s*([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(.*?)\s*$') {
            $name = $matches[1]
            $value = $matches[2]
            if ($value.StartsWith('"') -and $value.EndsWith('"') -and $value.Length -ge 2) {
                $value = $value.Substring(1, $value.Length - 2)
            }
            Set-Item -Path "Env:$name" -Value $value
        }
    }
}

Import-DotEnv (Join-Path $root ".env")
if ($env:LLM_BASE_URL) {
    $baseUrl = $env:LLM_BASE_URL.Trim().TrimEnd("/")
}
if ($env:MODEL_NAME) {
    $model = $env:MODEL_NAME.Trim()
}
$apiKey = $env:LLM_API_KEY
if (-not $apiKey) { $apiKey = $env:SILICONFLOW_API_KEY }
if (-not $apiKey) { $apiKey = $env:LM_API_KEY }

if (-not $apiKey) {
    Write-Host "SiliconFlow API key is missing."
    Write-Host "Set LLM_API_KEY in .env and try again."
    exit 1
}

try {
    $headers = @{
        Authorization = "Bearer $apiKey"
        Accept = "application/json"
    }
    $response = Invoke-RestMethod `
        -Uri "$baseUrl/models" `
        -Headers $headers `
        -Method Get `
        -TimeoutSec 20
    $modelIds = @($response.data | ForEach-Object { $_.id })
} catch {
    Write-Host "Failed to connect to SiliconFlow."
    Write-Host "Check the network, LLM_BASE_URL and LLM_API_KEY."
    exit 1
}

Write-Host "Provider: SiliconFlow"
Write-Host "URL:      $baseUrl"
Write-Host "Model:    $model"

if ($modelIds -notcontains $model) {
    Write-Host "Model '$model' is not available for this account."
    exit 2
}

Write-Host "Status:   READY"
exit 0
