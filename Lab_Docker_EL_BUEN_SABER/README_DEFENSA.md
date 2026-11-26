# Laboratorio Portable en Docker — Auditoría de Bases de Datos (EL BUEN SABER)

Este entorno reproduce de manera controlada y 100 % portable los escenarios de riesgo `R-01` a `R-09` de **EL BUEN SABER** para demostrar todas las herramientas en vivo en cualquier laptop con Docker Desktop.

## 1. Requisitos
- Docker Desktop encendido.
- Opcional para demo visual en Windows: **DBeaver Community**, **Wireshark**, **WinAudit**, **TCPView** y **Autoruns**.

## 2. Levantar el laboratorio en 10 segundos
```powershell
cd 03_Proyecto_Auditoria\02_Papeles_de_Trabajo_y_Evidencias\Lab_Docker_EL_BUEN_SABER
$env:COMPOSE_BAKE = "false"
docker compose up -d --build
```
*(En Mac/Linux usar `COMPOSE_BAKE=false docker compose up -d --build`.)*

## 3. Datos de conexión local para DBeaver / pgAdmin (Demo en vivo)
- **Host:** `localhost`
- **Puerto:** `5433` *(mapeado al puerto estándar interno `5432` de PostgreSQL en Docker)*
- **Base de datos:** `elbuensaber_prod` *(también visibles `elbuensaber_qa` y `elbuensaber_dev` en la misma instancia)*
- **Usuario:** `postgres` *(o `app_saas_admin`)*
- **Contraseña de laboratorio:** `lab_postgres_weak123` *(o `lab_app_pass`)*
- **API HTTP vulnerable (sin TLS):** `http://localhost:8085/api/notas?estudiante_id=1`

## 4. Ejecutar toda la batería de pruebas reales (Nmap, Wireshark/tshark, SQLmap, psql/pg_dump)
```powershell
docker exec elbuensaber-auditor /usr/local/bin/run_audit_lab.sh
```
Todas las evidencias generadas se guardan automáticamente en la carpeta `evidencias/` (`E-01` a `E-09`).

## 5. Apagar el laboratorio al finalizar la defensa
```powershell
docker compose down -v
```
