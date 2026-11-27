# Proyecto de Auditoría de Bases de Datos — EL BUEN SABER (Herramientas, Laboratorio y Evidencias)

Repositorio oficial del equipo de auditoría (**Mario Pereyra Justiniano · Jose Andrez Cruz Perez · Paula Andrea Mendez S.**) con el **laboratorio Docker blindado para la defensa en vivo**, las **12 capturas reales (`E-01` a `E-12`)**, la **Guía de Defensa en Vivo para José**, los **papeles de trabajo (`PT-01` a `PT-10`)**, las **actas documentales (`E-13` a `E-15`)** y los **4 informes finales en PDF (APA 7)**.

> **Para la defensa en vivo (José Cruz):** lee primero [**GUIA_DEFENSA_JOSE.md**](GUIA_DEFENSA_JOSE.md).

---

## Arranque rápido y menú de demostración en vivo (1 tecla por prueba)

### En Windows (compatible con Docker Desktop y Docker en WSL2)

```powershell
cd Lab_Docker_EL_BUEN_SABER
.\scripts_windows\arrancar_lab.ps1
.\scripts_windows\demo_en_vivo.ps1
```

### En cualquier sistema operativo (Windows / macOS / Linux, directo dentro del contenedor)

```bash
cd Lab_Docker_EL_BUEN_SABER
docker compose up -d --build
docker exec -it elbuensaber-auditor demo
```

- Presiona **`1` a `9`** para ejecutar en vivo **`E-01` a `E-09`** (`psql`, `pg_restore`, `Nmap`, `tcpdump + tshark`, `SQLmap` con limpieza automática de caché `--flush-session`, y `api/.env`).
- Desde `demo_en_vivo.ps1` en Windows también puedes presionar **`10`**, **`11`**, **`12`** (o **`A`**) para abrir **WinAudit**, **TCPView** y **Autoruns**.
- Para apagar y limpiar al finalizar:

```powershell
docker compose down -v
```

---

## Contenido del repositorio

- `GUIA_DEFENSA_JOSE.md` — Guía operativa paso a paso para ensayar hoy y presentar las 12 herramientas en vivo mañana (checklist previo, mapa tecla→evidencia→guion de 15 s, combo rápido de 2 min y plan B).
- `Lab_Docker_EL_BUEN_SABER/` — Entorno portable Docker (`PostgreSQL 16` + `API Flask` + `Auditor` con `restart: unless-stopped`):
  - `auditor/demo/run_demo.sh` (`/usr/local/bin/demo`) — Menú blindado dentro del contenedor (sin errores de comillas ni caché).
  - `scripts_windows/arrancar_lab.ps1` — Arranca el stack y activa keep-alive automático en WSL2 para que no se suspendan los contenedores.
  - `scripts_windows/demo_en_vivo.ps1` — Lanzador interactivo `1`–`12` para Windows (Docker Desktop o WSL2).
  - `evidencias/capturas_reales_mario/` — Las **12 capturas PNG reales** (`E-01` a `E-12`) integradas en los informes impresos.
  - `evidencias/actas_documentales/` (`E-13` a `E-15`) y `evidencias/papeles_de_trabajo/` (`PT-01` a `PT-10`).
- `Entregables_PDF_Impresion/` — Los 4 entregables finales listos para impresión (`E1` Informe Principal 101 págs., `E2` Informe Ejecutivo, `E3` Informe Técnico 25 págs., `E4` Plan de Seguimiento).
- `Informe_Final_Auditoria_EL_BUEN_SABER.pdf` — Copia actualizada en raíz del Informe Principal (`E1`, 101 págs., con las 12 capturas reales e índices nativos sincronizados).
- `Papeles_de_Trabajo_PT01_PT10.md` y `Matrices_Fase3_Analisis_y_Capacidad_COBIT5.md` — Trazabilidad documental y evaluación COBIT 5 (`10/11` procesos en Nivel 0, `1` en Nivel 1).
