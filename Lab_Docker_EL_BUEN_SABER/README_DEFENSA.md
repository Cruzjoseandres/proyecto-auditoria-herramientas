# Guión de Demostración Funcional en Tiempo Real — EL BUEN SABER

Este guión permite ejecutar y demostrar en vivo **todas las herramientas de auditoría** en tu laptop (sin depender de capturas ni internet durante la defensa).

## 0. Preparación Previa (10 minutos antes de entrar al aula)

1. Abrir una terminal PowerShell en `Lab_Docker_EL_BUEN_SABER`.
2. Ejecutar `.\scripts_windows\arrancar_lab.ps1` y verificar que los 3 contenedores (`elbuensaber-db`, `elbuensaber-api`, `elbuensaber-auditor`) estén `Up (healthy)`.
3. Abrir las herramientas visuales listas en barra de tareas:
   - Navegador con `http://localhost:8085/api/universidades` y `http://localhost:8085/api/notas?estudiante_id=1`.
   - **TCPView** (`Downloads\TCPView\tcpview64.exe`), **Autoruns** (`Downloads\Autoruns\Autoruns64.exe`) y **WinAudit** (`Downloads\WinAudit\WinAudit_3_4_6.exe`).
   - **DBeaver** (si está instalado) o consola `psql` conectada a `localhost:5433` (`elbuensaber_prod`, usuario `postgres`, clave `lab_postgres_weak123`).

---

## 1. Secuencia en Vivo Sugerida (2 a 3 minutos efectivos durante/tras Diapositiva 6)

### Prueba 1 — Catálogos PostgreSQL (`psql` / DBeaver) → Demuestra `HAL-01`, `HAL-03`, `HAL-04`, `HAL-05`, `HAL-09`
```powershell
wsl -e bash -c "docker exec elbuensaber-auditor bash -c \"PGPASSWORD=lab_postgres_weak123 psql -h 172.28.0.10 -U postgres -d elbuensaber_prod -c 'SELECT rolname, rolsuper, rolcanlogin, rolvaliduntil FROM pg_roles WHERE rolname NOT LIKE '\''pg_%'\'' ORDER BY rolname; SELECT tablename, rowsecurity FROM pg_tables WHERE schemaname='\''public'\''; SELECT name, setting FROM pg_settings WHERE name IN ('\''ssl'\'','\''logging_collector'\'','\''log_statement'\'','\''listen_addresses'\'');'\""
```
*Qué explicar:* 4 de 5 roles son superusuario incluida la cuenta de excolaborador `dev_exempleado_carlos` sin caducidad; `rowsecurity = f` en las 4 tablas compartidas por las 6 universidades; `ssl = off` y `logging_collector = off`.

### Prueba 2 — Respaldos inseguros y fallo de restauración (`pg_restore`) → Demuestra `HAL-02`
```powershell
wsl -e bash -c "docker exec elbuensaber-auditor bash -c 'pg_restore -l /evidencias/backup_corrupto_test.dump || true'"
```
*Qué explicar:* La prueba real falla de inmediato (`unsupported version 95.67`), demostrando que sin pruebas periódicas de restauración la empresa no detecta copias dañadas ni permisos abiertos `777`.

### Prueba 3 — Escaneo de red y puertos (`Nmap`) → Demuestra `HAL-07`
```powershell
wsl -e bash -c "docker exec elbuensaber-auditor nmap -sV -Pn -p 80,443,3306,5432,8080,1433 172.28.0.10 172.28.0.20"
```
*Qué explicar:* Expone `5432/tcp` (PostgreSQL) y `8080/tcp` (`Werkzeug httpd` de desarrollo sin HTTPS).

### Prueba 4 — Tráfico sin TLS en texto plano (`tcpdump` / `tshark` / Wireshark) → Demuestra `HAL-04`
```powershell
wsl -e bash -c "docker exec elbuensaber-auditor tshark -r /evidencias/E-07_trafico_sin_tls.pcap -Y http -V | grep -E 'Full request URI|usuario|password'"
```
*Qué explicar:* Las credenciales `app_saas_admin` viajan completamente legibles en texto plano al autenticarse en `/api/login`.

### Prueba 5 — Inyección SQL en tiempo real (`SQLmap`) → Demuestra `HAL-06`
```powershell
wsl -e bash -c "docker exec elbuensaber-auditor python3 /opt/sqlmap/sqlmap.py -u 'http://172.28.0.20:8080/api/notas?estudiante_id=1' --batch --banner --dbs"
```
*Qué explicar:* Confirma los 5 vectores de inyección SQL explotables sobre `/api/notas` y extrae el banner `PostgreSQL 16` y los esquemas bajo privilegios de superusuario.

### Prueba 6 — Herramientas de host Windows (`TCPView`, `Autoruns`, `WinAudit`) → Demuestra `HAL-07`
- Mostrar en ventana **TCPView** los puertos locales `5433` y `8085` activos junto a los puertos del sistema (`135`, `139`, `445`).
- Mostrar en ventana **Autoruns** las firmas digitales verificadas de binarios críticos del sistema y entradas de inicio de usuario.
- Mostrar en **WinAudit** el inventario del sistema operativo, parches al día y estado de firewall.
