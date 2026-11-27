# ==============================================================================
# LANZADOR INTERACTIVO DE DEMOSTRACION EN TIEMPO REAL — EL BUEN SABER
# Compatible con Docker Desktop (Windows) y Docker en WSL2 sin errores de comillas.
# Uso interactivo:  .\scripts_windows\demo_en_vivo.ps1
# Uso directo:      .\scripts_windows\demo_en_vivo.ps1 6 7 8
# ==============================================================================
$ErrorActionPreference = "Continue"
$labWin = (Resolve-Path "$PSScriptRoot\..").Path
$useNativeDocker = [bool](Get-Command docker -ErrorAction SilentlyContinue)

function Invoke-Docker([string[]]$DockerArgs) {
    if ($useNativeDocker) {
        & docker @DockerArgs
    } else {
        & wsl.exe -e docker @DockerArgs
    }
}

function Ensure-AuditorRunning {
    $status = (Invoke-Docker @("inspect", "-f", "{{.State.Running}}", "elbuensaber-auditor") 2>$null)
    if ($status -ne "true") {
        Write-Host "[INFO] Contenedor elbuensaber-auditor detenido; iniciando automaticamente..." -ForegroundColor Yellow
        Invoke-Docker @("start", "elbuensaber-db", "elbuensaber-api", "elbuensaber-auditor") | Out-Null
        Start-Sleep -Seconds 2
    }
}

function Launch-GuiTool([string]$ToolName, [string[]]$Candidates) {
    foreach ($p in $Candidates) {
        if (Test-Path $p) {
            Write-Host "[GUI] Abriendo $ToolName desde: $p" -ForegroundColor Green
            Start-Process -FilePath $p
            return
        }
    }
    Write-Host "[AVISO] No se encontro $ToolName en Descargas. Rutas buscadas:" -ForegroundColor DarkYellow
    $Candidates | ForEach-Object { Write-Host "  - $_" -ForegroundColor DarkGray }
}

function Run-Option([string]$rawOpt) {
    $opt = ([string]$rawOpt).Trim().ToUpper()
    switch ($opt) {
        { $_ -in @("1","2","3","4","5","6","7","8","9") } {
            Ensure-AuditorRunning
            Invoke-Docker @("exec", "elbuensaber-auditor", "demo", $opt)
        }
        "T" {
            Ensure-AuditorRunning
            Invoke-Docker @("exec", "elbuensaber-auditor", "demo", "all")
        }
        "10" {
            Write-Host ""
            Write-Host "=== [E-10] HAL-07 — Auditoria del Host Windows (WinAudit + Resumen SO) ===" -ForegroundColor Cyan
            Get-CimInstance Win32_OperatingSystem | Select-Object Caption, Version, BuildNumber, OSArchitecture | Format-Table -AutoSize
            Launch-GuiTool "WinAudit" @(
                "$env:USERPROFILE\Downloads\WinAudit\WinAudit_3_4_6.exe",
                "$env:USERPROFILE\Downloads\WinAudit.exe"
            )
        }
        "11" {
            Write-Host ""
            Write-Host "=== [E-11] HAL-07 — Puertos y Conexiones Activas (TCPView + Firewall) ===" -ForegroundColor Cyan
            Get-NetFirewallProfile | Select-Object Name, Enabled, DefaultInboundAction, DefaultOutboundAction | Format-Table -AutoSize
            Launch-GuiTool "TCPView" @(
                "$env:USERPROFILE\Downloads\TCPView\tcpview64.exe",
                "$env:USERPROFILE\Downloads\TCPView\tcpview.exe"
            )
        }
        "12" {
            Write-Host ""
            Write-Host "=== [E-12] HAL-07 — Programas al Arranque y Firmas (Autoruns) ===" -ForegroundColor Cyan
            Launch-GuiTool "Autoruns" @(
                "$env:USERPROFILE\Downloads\Autoruns\Autoruns64.exe",
                "$env:USERPROFILE\Downloads\Autoruns\Autoruns.exe"
            )
        }
        "A" {
            Write-Host "Abriendo WinAudit, TCPView, Autoruns y endpoints HTTP de la API..." -ForegroundColor Green
            Run-Option "10"
            Run-Option "11"
            Run-Option "12"
            Start-Process "http://localhost:8085/api/universidades"
            Start-Process "http://localhost:8085/api/notas?estudiante_id=1"
        }
        "S" {
            Write-Host "=== Estado de los contenedores del laboratorio ===" -ForegroundColor Cyan
            Ensure-AuditorRunning
            Invoke-Docker @("ps", "--filter", "name=elbuensaber", "--format", "table {{.Names}}`t{{.Status}}`t{{.Ports}}")
        }
        "C" {
            Clear-Host
        }
        default {
            Write-Host "Opcion no reconocida: '$opt'. Usa 1-12, A, T, S, C o Q." -ForegroundColor Red
        }
    }
}

# Modo no interactivo por argumentos: .\demo_en_vivo.ps1 6 7 8
if ($args.Count -gt 0) {
    foreach ($a in $args) { Run-Option ([string]$a) }
    exit 0
}

while ($true) {
    Write-Host ""
    Write-Host "========================================================================" -ForegroundColor Cyan
    Write-Host "    DEMOSTRACION EN VIVO — AUDITORIA DE BASES DE DATOS (EL BUEN SABER)  " -ForegroundColor White
    Write-Host "========================================================================" -ForegroundColor Cyan
    Write-Host "  [1]  E-01 : psql — Roles RBAC, 4/5 SUPERUSER y excolaborador activo   " -ForegroundColor White
    Write-Host "  [2]  E-02 : psql — Prod/QA/Dev juntos, 6 universidades y RLS=false    " -ForegroundColor White
    Write-Host "  [3]  E-03 : psql — ssl=off, logs apagados y PII/claves en texto plano " -ForegroundColor White
    Write-Host "  [4]  E-04 : psql — Integridad (0 FK), 4 registros anomalos e indices  " -ForegroundColor White
    Write-Host "  [5]  E-05 : pg_restore fallido (95.67), permisos 777 y dump en claro  " -ForegroundColor White
    Write-Host "  [6]  E-06 : Nmap — Escaneo de puertos 5432 (PG) y 8080 (API HTTP)     " -ForegroundColor White
    Write-Host "  [7]  E-07 : tcpdump + tshark — Login HTTP capturado en texto plano    " -ForegroundColor White
    Write-Host "  [8]  E-08 : SQLmap — Inyeccion SQL en vivo (~25-30 s, sin cache)      " -ForegroundColor White
    Write-Host "  [9]  E-09 : Secretos en texto plano (api/.env: DB_PASS + JWT_SECRET)  " -ForegroundColor White
    Write-Host "------------------------------------------------------------------------" -ForegroundColor DarkGray
    Write-Host "  [10] E-10 : WinAudit  (SO, parches y configuracion del host Windows)  " -ForegroundColor Yellow
    Write-Host "  [11] E-11 : TCPView   (Puertos activos 135/139/445 y Firewall)        " -ForegroundColor Yellow
    Write-Host "  [12] E-12 : Autoruns  (Entradas al arranque Logon y firmas)           " -ForegroundColor Yellow
    Write-Host "  [A]  Abrir las 3 herramientas Windows + API en el navegador           " -ForegroundColor Green
    Write-Host "  [T]  Ejecutar 1 a 9 seguidas  |  [S] Estado Docker  |  [C] Limpiar    " -ForegroundColor DarkCyan
    Write-Host "  [Q]  Salir                                                            " -ForegroundColor DarkGray
    Write-Host "========================================================================" -ForegroundColor Cyan
    $choice = Read-Host "Elige prueba (1-12, A, T, S, C, Q)"
    if ($choice -match "^[qQ]$") { break }
    Run-Option $choice
}
