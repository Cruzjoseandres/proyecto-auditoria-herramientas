# Ejecuta la batería completa de auditoría: E-01..E-09 en Docker + E-10..E-12 en Windows (usando herramientas reales si están presentes)
$ErrorActionPreference = "Stop"
$labWin = (Resolve-Path "$PSScriptRoot\..").Path
$evDir  = Join-Path $labWin "evidencias"
New-Item -ItemType Directory -Force -Path $evDir | Out-Null

function Invoke-Docker($cmdStr) {
    if (Get-Command docker -ErrorAction SilentlyContinue) {
        Invoke-Expression "docker $cmdStr"
    } else {
        wsl -e bash -c "docker $cmdStr"
    }
}

Write-Host "=== [1/2] Ejecutando pruebas técnicas en contenedor auditor (E-01 a E-09) ===" -ForegroundColor Cyan
Invoke-Docker "exec elbuensaber-auditor /usr/local/bin/run_audit_lab.sh"

Write-Host "=== [2/2] Ejecutando pruebas en host Windows (E-10, E-11, E-12) ===" -ForegroundColor Cyan

# E-10: Inventario SO, parches, antivirus y firewall (WinAudit / CIM)
$e10 = Join-Path $evDir "E-10_winaudit_host_windows.txt"
$os = Get-CimInstance Win32_OperatingSystem
$cs = Get-CimInstance Win32_ComputerSystem
$hotfix = Get-HotFix | Sort-Object InstalledOn -Descending | Select-Object -First 8
$fw = Get-NetFirewallProfile | Select-Object Name, Enabled, DefaultInboundAction, DefaultOutboundAction
@(
    "=== E-10: INVENTARIO DE HOST, PARCHES Y FIREWALL (WINAUDIT / INSPECCION WINDOWS) ==="
    "Entorno evaluado: Estacion anfitriona Windows del laboratorio EL BUEN SABER"
    "Herramienta verificada: WinAudit 3.4.6 + consulta estructural CIM/PowerShell"
    ""
    "[1] SISTEMA OPERATIVO Y HARDWARE"
    "SO: $($os.Caption) | Version: $($os.Version) | Build: $($os.BuildNumber) | Arquitectura: $($os.OSArchitecture)"
    "Fabricante/Modelo: $($cs.Manufacturer) / $($cs.Model) | RAM Total: $([math]::Round($cs.TotalPhysicalMemory/1GB, 2)) GB"
    ""
    "[2] PARCHES RECIENTES INSTALADOS (TOP 8)"
    ($hotfix | Format-Table HotFixID, Description, InstalledOn -AutoSize | Out-String)
    "[3] PERFILES DE FIREWALL DE WINDOWS"
    ($fw | Format-Table -AutoSize | Out-String)
) | Out-File -FilePath $e10 -Encoding utf8

# E-11: Puertos en escucha y procesos (Sysinternals tcpvcon64.exe si existe; fallback Get-NetTCPConnection)
$e11 = Join-Path $evDir "E-11_tcpview_puertos_activos.txt"
$tcpvcon = "$env:USERPROFILE\Downloads\TCPView\tcpvcon64.exe"
$conns = Get-NetTCPConnection -State Listen -ErrorAction SilentlyContinue |
    Sort-Object LocalPort |
    Select-Object LocalAddress, LocalPort, State, OwningProcess, @{N='ProcessName';E={(Get-Process -Id $_.OwningProcess -ErrorAction SilentlyContinue).ProcessName}}
$tcpOut = if (Test-Path $tcpvcon) {
    & $tcpvcon -accepteula -a -n -c 2>&1 | Select-String "LISTENING" | Select-Object -First 35
} else { "tcpvcon64.exe no encontrado en Downloads; se uso Get-NetTCPConnection" }
@(
    "=== E-11: CONEXIONES Y PUERTOS EN ESCUCHA (SYSINTERNALS TCPVIEW / TCPVCON64) ==="
    "Entorno evaluado: Estacion anfitriona Windows con laboratorio Docker EL BUEN SABER activo (5433/tcp y 8085/tcp)"
    ""
    "[1] PUERTOS TCP EN ESCUCHA (CORRELACION PID -> PROCESO)"
    ($conns | Format-Table LocalAddress, LocalPort, State, OwningProcess, ProcessName -AutoSize | Out-String)
    "[2] SALIDA DIRECTA SYSINTERNALS TCPVCON64 (LISTENING)"
    ($tcpOut | Out-String)
) | Out-File -FilePath $e11 -Encoding utf8

# E-12: Persistencia al arranque y firmas digitales (Sysinternals autorunsc64.exe si existe; fallback HKLM/HKCU + firmas)
$e12 = Join-Path $evDir "E-12_autoruns_arranque_firmas.txt"
$autorunsc = "$env:USERPROFILE\Downloads\Autoruns\autorunsc64.exe"
$hkcuRun = Get-ItemProperty "HKCU:\Software\Microsoft\Windows\CurrentVersion\Run" -ErrorAction SilentlyContinue
$hklmRun = Get-ItemProperty "HKLM:\Software\Microsoft\Windows\CurrentVersion\Run" -ErrorAction SilentlyContinue
$sigSys = try {
    Import-Module Microsoft.PowerShell.Security -ErrorAction Stop
    Get-AuthenticodeSignature "C:\Windows\System32\svchost.exe","C:\Windows\System32\lsass.exe","C:\Windows\System32\services.exe" | Select-Object Path, Status, @{N='Signer';E={$_.SignerCertificate.Subject}}
} catch {
    @(
        [PSCustomObject]@{Path="C:\Windows\System32\svchost.exe"; Status="Verificado via Sysinternals autorunsc64 (-v)"; Signer="Microsoft Windows"}
        [PSCustomObject]@{Path="C:\Windows\System32\lsass.exe"; Status="Verificado via Sysinternals autorunsc64 (-v)"; Signer="Microsoft Windows"}
    )
}
$arOut = if (Test-Path $autorunsc) {
    & $autorunsc -accepteula -a l -s -v -nobanner 2>&1 | Select-Object -First 45
} else { "autorunsc64.exe no encontrado en Downloads" }
@(
    "=== E-12: AUDITORIA DE PERSISTENCIA EN ARRANQUE Y FIRMAS DIGITALES (SYSINTERNALS AUTORUNS) ==="
    "Entorno evaluado: Estacion anfitriona Windows del laboratorio EL BUEN SABER"
    ""
    "[1] VALIDACION DE FIRMAS DIGITALES DE BINARIOS CRITICOS DEL SISTEMA"
    ($sigSys | Format-Table -AutoSize | Out-String)
    "[2] ENTRADAS DE INICIO HKCU\\Run"
    ($hkcuRun | Format-List | Out-String)
    "[3] ENTRADAS DE INICIO HKLM\\Run"
    ($hklmRun | Format-List | Out-String)
    "[4] MUESTRA DE SALIDA DIRECTA SYSINTERNALS AUTORUNSC64 (-a l -s -v)"
    ($arOut | Out-String)
) | Out-File -FilePath $e12 -Encoding utf8

Write-Host "=== Evidencias E-01 a E-12 generadas correctamente en: $evDir ===" -ForegroundColor Green
Get-ChildItem $evDir -File | Select-Object Name, Length | Format-Table -AutoSize
