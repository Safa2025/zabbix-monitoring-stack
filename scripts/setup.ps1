# Starts the monitoring stack on Windows (PowerShell)
$ErrorActionPreference = 'Stop'
Set-Location (Join-Path $PSScriptRoot '..')

if (-not (Test-Path .env)) {
    Copy-Item .env.example .env
    Write-Host 'Created .env from .env.example - change the passwords before production use.'
}

docker compose up -d
docker compose ps

Write-Host ''
Write-Host 'Zabbix web : http://localhost:8081  (Admin / zabbix)'
Write-Host 'Grafana    : http://localhost:3000'
