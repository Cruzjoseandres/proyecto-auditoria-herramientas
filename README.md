# Proyecto de Auditoría de Bases de Datos — EL BUEN SABER (Herramientas y Evidencias)

Repositorio de trabajo compartido del equipo de auditoría con el **laboratorio portable Docker**, las **evidencias técnicas recolectadas (`E-01` a `E-12`)**, los **papeles de trabajo (`PT-01` a `PT-10`)**, las **matrices de Fase III (COBIT 5 / ISO 15504)** y el **Informe Integral actualizado (87 páginas)**.

## Contenido del repositorio

- `Informe_Final_Auditoria_EL_BUEN_SABER.pdf` — Informe integral actualizado (Fases I a V, 87 páginas, formato APA 7, índices verificados).
- `Papeles_de_Trabajo_PT01_PT10.md` — Papeles de trabajo consolidados (`PT-01` a `PT-10`), incluyendo el detalle documental de `E-13` a `E-15`.
- `Matrices_Fase3_Analisis_y_Capacidad_COBIT5.md` — Las cinco matrices de análisis de Fase III y la evaluación de capacidad COBIT 5 / ISO/IEC 15504.
- `Lab_Docker_EL_BUEN_SABER/` — Entorno portable Docker que reproduce de forma controlada los escenarios de riesgo `R-01` a `R-09`:
  - `docker-compose.yml`, `db/init.sql`, `db/init_backups.sh`, `api/app.py`, `api/.env` (credenciales ficticias exclusivas de laboratorio).
  - `auditor/run_audit_lab.sh` — Script automatizado de pruebas técnicas (`psql`, `pg_dump`, `pg_restore`, `Nmap`, `tshark`, `SQLmap`).
  - `evidencias/` — Salidas reales recolectadas (`E-01` a `E-12`, `.pcap`, `.json`, `.sql`, `.dump`).
  - `README_DEFENSA.md` — Guía rápida para levantar y ejecutar la demostración en vivo.

## Levantar el laboratorio Docker rápidamente

```powershell
cd Lab_Docker_EL_BUEN_SABER
$env:COMPOSE_BAKE = "false"
docker compose up -d --build
docker exec elbuensaber-auditor /usr/local/bin/run_audit_lab.sh
```

Para apagar y limpiar al finalizar:

```powershell
docker compose down -v
```
