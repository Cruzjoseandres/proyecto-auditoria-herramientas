# Reinicia completamente el entorno Docker desde cero (volúmenes limpios) en ~10 segundos
$ErrorActionPreference = "Stop"
$labWin = (Resolve-Path "$PSScriptRoot\..").Path

if (Get-Command docker -ErrorAction SilentlyContinue) {
    Push-Location $labWin
    try {
        $env:COMPOSE_BAKE = "false"
        docker compose down -v
        docker compose up -d --build
    } finally { Pop-Location }
} else {
    $drive = $labWin.Substring(0, 1).ToLower()
    $wslPath = "/mnt/$drive" + ($labWin.Substring(2) -replace '\\', '/')
    wsl -e bash -c "cd '$wslPath' && docker compose down -v && docker compose up -d --build"
}
Write-Host "=== Entorno EL BUEN SABER reiniciado limpio y listo para demo ===" -ForegroundColor Green
