# Arranca el laboratorio Docker EL BUEN SABER (compatible con Docker Desktop en Windows y Docker en WSL2)
param(
    [switch]$NoKeepAlive
)
$ErrorActionPreference = "Stop"
$labWin = (Resolve-Path "$PSScriptRoot\..").Path
$useNativeDocker = [bool](Get-Command docker -ErrorAction SilentlyContinue)

function Invoke-DockerCompose([string]$argsStr) {
    if ($useNativeDocker) {
        Push-Location $labWin
        try {
            $env:COMPOSE_BAKE = "false"
            Invoke-Expression "docker compose $argsStr"
        } finally { Pop-Location }
    } else {
        $drive = $labWin.Substring(0, 1).ToLower()
        $wslPath = "/mnt/$drive" + ($labWin.Substring(2) -replace '\\', '/')
        wsl -e bash -c "cd '$wslPath' && docker compose $argsStr"
    }
}

Write-Host "=== Levantando entorno simulado EL BUEN SABER (PostgreSQL 16 + API Flask + Auditor) ===" -ForegroundColor Cyan
if (-not $useNativeDocker -and -not $NoKeepAlive) {
    Write-Host "[WSL2] Activando proceso keep-alive en segundo plano (4 horas) para evitar suspension por inactividad..." -ForegroundColor DarkCyan
    Start-Process -FilePath "wsl.exe" -ArgumentList "-e","bash","-c","sleep 14400" -WindowStyle Minimized | Out-Null
}

Invoke-DockerCompose "up -d --build"

Write-Host ""
Write-Host "=== Estado de contenedores ===" -ForegroundColor Green
Invoke-DockerCompose "ps"

Write-Host ""
Write-Host "Conexion PostgreSQL (DBeaver/psql): localhost:5433 | BD: elbuensaber_prod | Usuario: postgres | Clave: lab_postgres_weak123" -ForegroundColor Yellow
Write-Host "API HTTP (sin TLS): http://localhost:8085/api/universidades  |  http://localhost:8085/api/notas?estudiante_id=1" -ForegroundColor Yellow
Write-Host "Para iniciar la demo en vivo (1 tecla por prueba):  .\scripts_windows\demo_en_vivo.ps1" -ForegroundColor Green
