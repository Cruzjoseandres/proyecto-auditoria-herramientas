# Guía de Defensa en Vivo — Demostración de Herramientas (José Cruz)

**Proyecto:** Auditoría de Bases de Datos — *EL BUEN SABER*  
**Equipo:** Mario Pereyra Justiniano · Jose Andrez Cruz Perez · Paula Andrea Mendez S.  
**Responsable de la demo en vivo:** José Cruz (ejecutando en la laptop de Mario, con respaldo idéntico en este repositorio para ensayar hoy).

---

## 1. Cómo practicar HOY en tu propia PC (Docker Desktop o WSL2)

```powershell
git pull origin main
cd Lab_Docker_EL_BUEN_SABER
.\scripts_windows\arrancar_lab.ps1
.\scripts_windows\demo_en_vivo.ps1
```

> **Alternativa universal (Windows, macOS o Linux, sin PowerShell):**
> ```bash
> docker compose up -d --build
> docker exec -it elbuensaber-auditor demo
> ```
> El menú dentro del contenedor (`demo`) tiene **exactamente las mismas opciones `1` a `9`** y funciona sin errores de comillas ni de caché.

---

## 2. Checklist 5 minutos ANTES de pasar al frente (en la laptop de Mario)

Mario te dejará lista la laptop con estos 4 puntos verificados:

1. **Laboratorio encendido + WSL2 activo:** se habrá ejecutado `.\scripts_windows\arrancar_lab.ps1` (abre automáticamente una ventana minimizada de `wsl sleep 14400` para que WSL2 **no se apague** mientras esperan turno).
2. **Una sola terminal abierta y maximizada** (Windows Terminal, fuente legible para el proyector) ya posicionada en `.\scripts_windows\demo_en_vivo.ps1`.
3. **Verificación rápida (`S`):** presionar `S` en el menú para confirmar que los 3 contenedores (`elbuensaber-db`, `elbuensaber-api`, `elbuensaber-auditor`) aparecen `Up` y `healthy`.
4. **Herramientas de Windows listas (opcional, solo si la docente las pide):** ubicadas en `Downloads\WinAudit\`, `Downloads\TCPView\` y `Downloads\Autoruns\`. Se abren desde el mismo menú con `10`, `11`, `12` o todas juntas con `A`.

---

## 3. Mapa rápido de las 12 pruebas (qué apretar, qué señalar y qué decir en 15 segundos)

> **Consejo clave:** Cada opción del menú (`1` a `12`) coincide exactamente con el número de evidencia del informe (`E-01` a `E-12`). No tienes que escribir ningún comando largo a mano.

| Tecla | Evidencia | Herramienta | Tiempo | Qué señalar en pantalla | Qué decir en 15 segundos (guion) |
| :---: | :---: | :--- | :---: | :--- | :--- |
| **`1`** | **E-01** | `psql` (PostgreSQL 16) | 2 s | `rolsuper = t` en 4 de 5 cuentas y `dev_exempleado_carlos` activo | *"Aquí comprobamos el hallazgo crítico **HAL-01**: 4 de 5 roles tienen privilegios de superusuario, incluyendo la cuenta de un excolaborador aún habilitada (`rolcanlogin=t`) y sin caducidad."* |
| **`2`** | **E-02** | `psql` (PostgreSQL 16) | 2 s | 3 BD juntas (`prod/qa/dev`), 6 universidades (`60` estudiantes), `rowsecurity = f` | *"Confirmamos **HAL-03** y **HAL-08**: Producción, QA y Desarrollo conviven en el mismo servidor y las 6 universidades comparten tablas sin Row-Level Security (`rowsecurity = f`)."* |
| **`3`** | **E-03** | `psql` (PostgreSQL 16) | 2 s | `ssl = off`, `logging_collector = off`, columna `password_portal` legible | *"Comprobamos **HAL-04** y **HAL-05**: el motor opera sin cifrado TLS (`ssl=off`), sin bitácoras de auditoría activas y almacena datos personales y contraseñas en texto plano."* |
| **`4`** | **E-04** | `psql` (PostgreSQL 16) | 2 s | `0 FOREIGN KEY`, notas `135.00` / `-10.00`, pago `-350.00` y huérfanos `9999` / `8888` | *"Aquí evidenciamos **HAL-09**: no existen claves foráneas (`0 FK`) ni reglas de negocio en BD, lo que permitió ingresar notas fuera de rango, montos negativos y registros huérfanos."* |
| **`5`** | **E-05** | `pg_restore` / `ls` / `grep` | 2 s | Error `unsupported version (95.67)`, permisos `rwxrwxrwx (777)` y datos legibles en `.sql` | *"Validamos **HAL-02**: el respaldo de prueba falla al restaurarse por corrupción, la carpeta local tiene permisos `777` y el dump guarda datos personales sin cifrar."* |
| **`6`** | **E-06** | **Nmap** | 6 s | `5432/tcp open postgresql` y `8080/tcp open http (Werkzeug)` | *"Con **Nmap** (**HAL-07**) identificamos los dos servicios expuestos en la red interna: el motor PostgreSQL en el puerto `5432` y la API HTTP sin TLS en el `8080`."* |
| **`7`** | **E-07** | **tcpdump + tshark** | 4 s | `POST http://172.28.0.20:8080/api/login` + `usuario` y `password` en claro | *"Con **tcpdump y tshark** (**HAL-04**) interceptamos en tiempo real una autenticación hacia la API: al no existir HTTPS/TLS, las credenciales viajan completamente legibles en la red."* |
| **`8`** | **E-08** | **SQLmap** | 25–30 s | `Parameter: estudiante_id is vulnerable`, banner `PostgreSQL 16.16`, `3` esquemas | *"Con **SQLmap** (**HAL-06**) demostramos de forma controlada que el parámetro `estudiante_id` es vulnerable a inyección SQL, permitiendo extraer el banner del motor y los esquemas."* |
| **`9`** | **E-09** | `cat api.env` | 1 s | `DB_USER`, `DB_PASSWORD` y `JWT_SECRET` en texto plano | *"Evidencia **E-09** (**HAL-08**): el archivo de configuración de la API almacena credenciales de base de datos y la clave `JWT_SECRET` en texto plano sin bóveda de secretos."* |
| **`10`** | **E-10** | **WinAudit** (GUI) | 10 s | Árbol izquierdo → *Sistema Operativo*: `Windows 11 Pro Build 26300` | *"En el host anfitrión (**HAL-07**), **WinAudit** nos permite levantar inventario de sistema operativo, parches y configuración base."* |
| **`11`** | **E-11** | **TCPView** (GUI) | 5 s | Ordenar por columna `State` → puertos `135`, `139`, `445` en `Listen` | *"Con **TCPView** verificamos en vivo los puertos locales en escucha y qué proceso/PID los mantiene abiertos."* |
| **`12`** | **E-12** | **Autoruns** (GUI) | 5 s | Pestaña `Logon` → entradas `Run` y columna `Publisher` | *"Con **Autoruns** revisamos los procesos configurados al arranque del sistema y si cuentan con firma digital verificada."* |

---

## 4. Si la docente solo te da 2 minutos: "El Combo Ganador" (Top 4 pruebas)

Si el tiempo es corto y debes impactar rápido, ejecuta en este orden:

1. **Tecla `1` (`E-01` — `psql`)**: 2 segundos → muestra los `4/5` superusuarios y al excolaborador activo (`HAL-01`).
2. **Tecla `6` (`E-06` — `Nmap`)**: 6 segundos → muestra los puertos `5432` y `8080` expuestos (`HAL-07`).
3. **Tecla `7` (`E-07` — `tshark`)**: 4 segundos → captura en vivo el login con usuario y contraseña en texto plano (`HAL-04`).
4. **Tecla `8` (`E-08` — `SQLmap`)**: ~25 segundos → **mientras corre SQLmap, explica en voz alta el hallazgo `HAL-06`** (consultas SQL concatenadas sin parametrizar y remediación con *prepared statements*). Cuando termines de hablar, ya estará el resultado verde en pantalla.

*(Total: menos de 90 segundos, cubriendo los 4 hallazgos más visuales y críticos).*

---

## 5. Plan B — Solución rápida ante cualquier imprevisto en vivo

| Qué pasó | Solución inmediata (5 segundos) |
| :--- | :--- |
| Sale `cannot connect` o el contenedor no responde | Presiona **`S`** en el menú (arranca los contenedores automáticamente). Si persiste, ejecuta `.\scripts_windows\arrancar_lab.ps1`. |
| La pantalla quedó llena de texto de la prueba anterior | Presiona **`C`** en el menú para limpiar antes de lanzar la siguiente prueba. |
| La salida es muy larga para el proyector (ej. `E-04` o `E-08`) | Usa **`Ctrl + rueda del ratón`** hacia abajo para achicar un punto la fuente en Windows Terminal. |
| La docente pide repetir `SQLmap` (`8`) o `tshark` (`7`) | **Vuelve a presionar `8` o `7` sin miedo**: el script borra automáticamente la caché de `sqlmap` (`--flush-session`) y el archivo `/tmp/live.pcap` en cada ejecución. |
| **Nota técnica sobre `E-04` si la docente pregunta por `CHECK`** | PostgreSQL 16 muestra automáticamente restricciones `CHECK` internas del tipo `*_not_null` por cada columna `NOT NULL`, pero **0 `FOREIGN KEY`** y **0 reglas `CHECK` de negocio** (por eso entraron notas de `135.00` y `-10.00`). |
| Se corta el tiempo o falla el proyector en vivo | Las **12 capturas reales (`E-01` a `E-12`)** ya están impresas dentro de los informes **E1** y **E3** y guardadas en `evidencias/capturas_reales_mario/` y en Google Drive. |

---

## 6. Números clave que debes tener en mente (100 % alineados con los 4 informes)

- **Cumplimiento del checklist (`26` controles):** `1` Cumple (`CHK-19`), `4` Parciales, `21` No Cumplen → **11,5 %** de cumplimiento ponderado.
- **Hallazgos (`10` en total):** **6 Críticos**, **3 Altos**, **1 Medio** (`HAL-01` a `HAL-10`).
- **Madurez COBIT 5 (`11` procesos evaluados):** **10 en Nivel 0 (90,9 %)** y **1 en Nivel 1** (`BAI09/BAI10`).
- **Datos reales del laboratorio:** **6 universidades** (`UNI-01` a `UNI-06`), **60 estudiantes**, **123 calificaciones** (`3` anómalas), **61 pagos** (`1` anómalo).
