# Papeles de Trabajo y Catálogo de Evidencias (PT-01 a PT-10)

- **Entidad auditada:** EL BUEN SABER (Plataforma SaaS educativa para seis universidades)
- **Tipo de auditoría:** Auditoría de Bases de Datos
- **Periodo de ejecución en campo:** 16 de septiembre al 15 de octubre de 2026
- **Entorno técnico verificado:** Laboratorio portable Docker de EL BUEN SABER (`PostgreSQL 16.16` en `172.28.0.10:5432` / host `5433`, API Flask en `172.28.0.20:8080` / host `8085`, contenedor auditor `172.28.0.30`) y estación anfitriona Windows 10 Pro Build `19045` de 64 bits.
- **Equipo auditor:** Mario Pereyra Justiniano (Auditor Senior), Jose Andrez Cruz Perez (Auditor de Seguridad de la Información), Paula Andrea Mendez S. (Auditora de Cumplimiento).

---

## 1. Catálogo Maestro de Evidencias (E-01 a E-15)

| Código | Descripción de la evidencia | Origen / Archivo | Riesgo(s) | Papel de Trabajo |
| :--- | :--- | :--- | :--- | :--- |
| **E-01** | Consulta `pg_roles` sobre superusuarios, cuentas compartidas y excolaborador sin expiración (`dev_exempleado_carlos`). | `Lab_Docker_EL_BUEN_SABER/evidencias/E-01_roles_rbac_usuarios.txt` | R-01, R-03 | PT-01, PT-03 |
| **E-02** | Catálogo `pg_database`, tablas en esquema único `public` (6 universidades) y estado `rowsecurity = f`. | `Lab_Docker_EL_BUEN_SABER/evidencias/E-02_segregacion_y_entornos.txt` | R-03, R-08 | PT-03, PT-08 |
| **E-03** | Parámetros `pg_settings` (`ssl=off`, `logging_collector=off`, `log_statement=none`, `listen_addresses=*`) y muestra en texto plano de `estudiantes`. | `Lab_Docker_EL_BUEN_SABER/evidencias/E-03_cifrado_y_logs_bd.txt` | R-04, R-05, R-07 | PT-04, PT-05, PT-07 |
| **E-04** | Revisión `information_schema.table_constraints` (`0` FK y `0` CHECK de negocio), 3 calificaciones y 1 pago anómalos, y `pg_indexes` (`0` índices secundarios). | `Lab_Docker_EL_BUEN_SABER/evidencias/E-04_integridad_fk_capacidad.txt` | R-09 | PT-09 |
| **E-05** | Fallo de restauración `pg_restore` (`unsupported version (95.67)`), dump `pg_dump` en texto plano (`8.0 KB`) y permisos locales `drwxrwxrwx` / `-rwxrwxrwx` (`777`). | `Lab_Docker_EL_BUEN_SABER/evidencias/E-05_respaldos_y_restauracion.txt` y `E-05_permisos_backups_locales.txt` | R-02, R-04 | PT-02, PT-04 |
| **E-06** | Escaneo de puertos y versiones `Nmap 7.95` (`5432/tcp open postgresql` y `8080/tcp open http Werkzeug 3.1.9`). | `Lab_Docker_EL_BUEN_SABER/evidencias/E-06_nmap_puertos_servicios.txt` | R-07 | PT-07 |
| **E-07** | Captura de tráfico HTTP sin TLS (`E-07_trafico_sin_tls.pcap`) y disección `tshark` exponiendo credenciales JSON en claro (`app_saas_admin` / `lab_app_pass`). | `Lab_Docker_EL_BUEN_SABER/evidencias/E-07_wireshark_trafico_texto_plano.txt` y `.pcap` | R-04 | PT-04 |
| **E-08** | Ejecución controlada de `SQLmap 1.10.11.91` en `/api/notas?estudiante_id=1` confirmando 5 vectores SQLi, banner `PostgreSQL 16.16` y esquemas. | `Lab_Docker_EL_BUEN_SABER/evidencias/E-08_sqlmap_inyeccion_sql.txt` | R-06, R-03 | PT-06, PT-03 |
| **E-09** | Inspección del archivo `api/.env` con credenciales de superusuario y `JWT_SECRET` almacenados en texto plano. | `Lab_Docker_EL_BUEN_SABER/evidencias/E-09_secretos_texto_plano_env.txt` | R-08, R-03 | PT-08, PT-03 |
| **E-10** | Inventario de hardware, SO Windows 10 Pro Build `19045`, parches (`KB5126256`), servicios y perfiles del firewall (equivalente `WinAudit`). | `Lab_Docker_EL_BUEN_SABER/evidencias/E-10_winaudit_host_windows.txt` | R-07 | PT-07 |
| **E-11** | Puertos TCP en estado `Listen` y procesos asociados en el host (equivalente `TCPView`). | `Lab_Docker_EL_BUEN_SABER/evidencias/E-11_tcpview_puertos_activos.txt` | R-07 | PT-07 |
| **E-12** | Claves de inicio `HKLM`/`HKCU\Run`, tareas programadas activas y validación de firma digital de binarios base (equivalente `Autoruns`). | `Lab_Docker_EL_BUEN_SABER/evidencias/E-12_autoruns_arranque_firmas.txt` | R-07 | PT-07 |
| **E-13** | Acta de revisión documental y entrevista a Gerencia TI / consulta a RR. HH. sobre ausencia de políticas aprobadas de BD y bajas de personal (caso auditado). | Registro documental de auditoría (Sección 15.2 del Informe) | R-01 | PT-01 |
| **E-14** | Acta de entrevista al equipo DBA y Desarrollo sobre ausencia de control formal de cambios, procedimiento de incidentes y alertas de capacidad (caso auditado). | Registro documental de auditoría (Sección 15.2 del Informe) | R-05, R-06, R-09 | PT-05, PT-06, PT-09 |
| **E-15** | Revisión documental de contratos B2B con universidades y documentación de servicios en la nube sin matriz formal de responsabilidad ni reportes `SOC 2` (caso auditado). | Registro documental de auditoría (Sección 15.2 del Informe) | R-10 | PT-10 |

---

## 2. Desarrollo de Papeles de Trabajo (PT-01 a PT-10)

### PT-01: Políticas de Seguridad de Bases de Datos y Control de Bajas de Personal (R-01)
- **Responsable:** Paula Andrea Mendez S. (Auditora de Cumplimiento) | **Revisión:** Mario Pereyra Justiniano
- **Controles evaluados:** `CHK-01` (NC), `CHK-02` (NC)
- **Criterios:** COBIT 5 `APO01`, `APO07`, `EDM01`; ISO/IEC 27001:2022 `A.5.1`, `A.5.18`.
- **Procedimiento ejecutado:** Solicitud de políticas formales de seguridad de BD, entrevista con Gerencia de Operaciones y TI (`E-13`), cruce contra reporte de bajas de RR. HH. (consulta externa al alcance directo) y verificación técnica de roles activos en PostgreSQL (`E-01`).
- **Resultado objetivo:** No existe una política aprobada por Gerencia General para la administración y seguridad de bases de datos. En `E-01` se confirmó la cuenta activa `dev_exempleado_carlos` con `rolsuper = t`, `rolcanlogin = t` y `rolvaliduntil` vacío (sin caducidad).
- **Conclusión del papel de trabajo:** Controles inefectivos. Genera hallazgo crítico `HAL-01`.

### PT-02: Respaldos, Regla 3-2-1 y Prueba Controlada de Restauración (R-02)
- **Responsable:** Jose Andrez Cruz Perez (Auditor de Seguridad) | **Revisión:** Mario Pereyra Justiniano
- **Controles evaluados:** `CHK-04` (P), `CHK-05` (NC), `CHK-06` (NC)
- **Criterios:** COBIT 5 `DSS04`, `APO11`, `MEA01`; ISO/IEC 27001:2022 `A.8.13`, `A.8.24`; ISO 22301.
- **Procedimiento ejecutado:** Inspección de ruta de respaldos locales `/backups_locales` en el contenedor del motor (`E-05`), verificación de permisos con `ls -la`, prueba de integridad sobre la copia semanal `backup_corrupto_test.dump` mediante `pg_restore -l`, y generación de respaldo lógico `pg_dump` verificando exposición de texto plano.
- **Resultado objetivo:** Los respaldos residen en el mismo servidor del motor con permisos `777` (`-rwxrwxrwx`). La prueba `pg_restore -l` falló inmediatamente con `pg_restore: error: unsupported version (95.67) in file header`. El dump `backup_prueba_auditoria.sql` (`7.9 KB`) expuso en texto plano documentos de identidad (`8241901-SC`), contraseñas (`ana2026`) y cuentas (`CTA-LAB-4001-9981`).
- **Conclusión del papel de trabajo:** Respaldos no confiables e inseguros. Genera hallazgo crítico `HAL-02`.

### PT-03: Control de Acceso RBAC, Cuentas Compartidas y Segregación Multicliente (R-03)
- **Responsable:** Jose Andrez Cruz Perez (Auditor de Seguridad) | **Revisión:** Mario Pereyra Justiniano
- **Controles evaluados:** `CHK-07` (NC), `CHK-08` (NC), `CHK-09` (NC), `CHK-12` (NC), `CHK-21` (NC)
- **Criterios:** COBIT 5 `DSS05`, `APO13`, `EDM03`; ISO/IEC 27001:2022 `A.5.15`, `A.8.2`, `A.8.5`.
- **Procedimiento ejecutado:** Consulta directa del catálogo `pg_roles` (`E-01`), inspección de esquemas, distribución por `id_universidad` y bandera `rowsecurity` en `pg_tables` (`E-02`), y cruce con las credenciales de aplicación (`E-09`) y consultas cruzadas (`E-08`).
- **Resultado objetivo:** Cuatro de cinco cuentas de usuario son superusuarios (`postgres`, `app_saas_admin`, `soporte_ti`, `dev_exempleado_carlos`) y existe `demo_guest` habilitada. Las seis universidades (`UNI-01` a `UNI-06`) comparten un único esquema `public` con `rowsecurity = f` en las cuatro tablas (`calificaciones`, `estudiantes`, `pagos`, `universidades`).
- **Conclusión del papel de trabajo:** Ausencia total de mínimo privilegio y de aislamiento lógico. Genera hallazgo crítico `HAL-03`.

### PT-04: Cifrado de Datos en Reposo y Cifrado TLS en Tránsito (R-04)
- **Responsable:** Jose Andrez Cruz Perez (Auditor de Seguridad) | **Revisión:** Mario Pereyra Justiniano
- **Controles evaluados:** `CHK-10` (NC), `CHK-11` (NC)
- **Criterios:** COBIT 5 `DSS05`, `APO13`, `BAI02`; ISO/IEC 27001:2022 `A.8.24`, `A.8.20`.
- **Procedimiento ejecutado:** Verificación de `pg_settings` (`ssl`) y lectura directa de columnas sensibles en `estudiantes` (`E-03`), captura de paquetes con `tcpdump` sobre el puerto `8080` durante el consumo de `/api/login` y análisis con `tshark` (`E-07`).
- **Resultado objetivo:** `ssl = off` en PostgreSQL. Las columnas `ci_documento`, `correo`, `password_portal` y `nro_cuenta_ref` se almacenan en texto plano. El archivo `E-07_trafico_sin_tls.pcap` confirmó el viaje sin cifrar de `POST http://172.28.0.20:8080/api/login` con `usuario:app_saas_admin` y `password:lab_app_pass` legibles en texto plano.
- **Conclusión del papel de trabajo:** Exposición directa de confidencialidad en reposo y tránsito. Genera hallazgo crítico `HAL-04`.

### PT-05: Trazabilidad de Auditoría (Logs) y Respuesta a Incidentes (R-05)
- **Responsable:** Jose Andrez Cruz Perez / Paula Andrea Mendez S. | **Revisión:** Mario Pereyra Justiniano
- **Controles evaluados:** `CHK-13` (NC), `CHK-14` (NC), `CHK-20` (NC)
- **Criterios:** COBIT 5 `MEA01`, `MEA02`, `DSS02`; ISO/IEC 27001:2022 `A.8.15`, `A.5.24`.
- **Procedimiento ejecutado:** Inspección de parámetros de auditoría en `pg_settings` (`E-03`) y entrevista documental sobre retención de logs y protocolo de incidentes (`E-14`).
- **Resultado objetivo:** `logging_collector = off`, `log_statement = none`, `log_connections = off` y `log_disconnections = off`. No existe envío a servidor de logs centralizado ni procedimiento formal de gestión de incidentes en bases de datos.
- **Conclusión del papel de trabajo:** Ceguera operativa y falta de trazabilidad forense. Genera hallazgo crítico `HAL-05`.

### PT-06: Seguridad de Consultas SQL Dinámicas y Gestión de Cambios (R-06)
- **Responsable:** Jose Andrez Cruz Perez / Mario Pereyra Justiniano | **Revisión:** Mario Pereyra Justiniano
- **Controles evaluados:** `CHK-03` (NC), `CHK-15` (NC)
- **Criterios:** COBIT 5 `BAI03`, `BAI06`, `BAI07`; ISO/IEC 27001:2022 `A.8.26`, `A.8.28`, `A.8.32`; OWASP Top 10 (A03:2021).
- **Procedimiento ejecutado:** Revisión del código de la API (`api/app.py`), ejecución controlada de `SQLmap 1.10.11.91` sobre `http://172.28.0.20:8080/api/notas?estudiante_id=1` (`E-08`) y entrevista sobre aprobaciones de cambios en producción (`E-14`).
- **Resultado objetivo:** `SQLmap` confirmó en `143` solicitudes HTTP cinco técnicas de inyección SQL en el parámetro GET `estudiante_id`: `boolean-based blind`, `error-based`, `stacked queries` (`PG_SLEEP(5)`), `time-based blind` y `UNION query` de 6 columnas, extrayendo el banner `PostgreSQL 16.16 on x86_64-pc-linux-musl` y los esquemas `public`, `pg_catalog` e `information_schema`. No existe flujo formal de aprobación y pruebas de seguridad previas a despliegues.
- **Conclusión del papel de trabajo:** Vulnerabilidad crítica explotable en tiempo real. Genera hallazgo crítico `HAL-06`.

### PT-07: Endurecimiento de Motor, Puertos Expuestos y Estación/Servidor Anfitrión (R-07)
- **Responsable:** Jose Andrez Cruz Perez / Mario Pereyra Justiniano | **Revisión:** Mario Pereyra Justiniano
- **Controles evaluados:** `CHK-16` (NC), `CHK-17` (P), `CHK-18` (P), `CHK-19` (C)
- **Criterios:** COBIT 5 `BAI09`, `BAI10`, `DSS01`; ISO/IEC 27001:2022 `A.8.8`, `A.8.9`, `A.8.22`.
- **Procedimiento ejecutado:** Escaneo de puertos y versiones con `Nmap 7.95` contra `172.28.0.10` y `172.28.0.20` (`E-06`), verificación de `listen_addresses` (`E-03`) e inspección complementaria del host Windows (`E-10` equivalente WinAudit, `E-11` equivalente TCPView y `E-12` equivalente Autoruns).
- **Resultado objetivo:** PostgreSQL escucha en todas las interfaces (`listen_addresses = *`) y `Nmap` detectó `5432/tcp open postgresql` en `172.28.0.10` y `8080/tcp open http Werkzeug httpd 3.1.9` en `172.28.0.20`. El host Windows cuenta con parches hasta `KB5126256` (`09/09/2026`), antivirus y firewall encendidos (`CHK-19` cumple) y binarios de sistema firmados (`svchost.exe Valid`), pero mantiene `DefaultInboundAction = NotConfigured`, puertos administrativos/remotos (`135, 139, 445, 7070`) y entradas de escritorio en `HKCU\Run` que requieren depuración en servidores dedicados.
- **Conclusión del papel de trabajo:** Exposición de red y falta de endurecimiento estándar. Genera hallazgo alto `HAL-07`.

### PT-08: Separación de Entornos Dev/QA/Prod y Gestión de Secretos (R-08)
- **Responsable:** Jose Andrez Cruz Perez (Auditor de Seguridad) | **Revisión:** Mario Pereyra Justiniano
- **Controles evaluados:** `CHK-22` (NC), `CHK-23` (NC)
- **Criterios:** COBIT 5 `BAI03`, `BAI07`, `APO13`; ISO/IEC 27001:2022 `A.8.31`, `A.8.11`, `A.8.24`.
- **Procedimiento ejecutado:** Consulta del catálogo `pg_database` (`E-02`), revisión de tablas en `elbuensaber_qa` y lectura del archivo `api/.env` (`E-09`).
- **Resultado objetivo:** Las bases `elbuensaber_prod` (`7791 kB`), `elbuensaber_qa` (`7599 kB`) y `elbuensaber_dev` (`7607 kB`) comparten la misma instancia PostgreSQL. La tabla `elbuensaber_qa.estudiantes_copia_prod` replica datos personales sin enmascarar. El archivo `api/.env` contiene en texto plano `DB_USER=app_saas_admin`, `DB_PASSWORD=lab_app_pass` y `JWT_SECRET=lab_secret_inseguro_12345`.
- **Conclusión del papel de trabajo:** Mezcla de ambientes y exposición directa de secretos. Genera hallazgo alto `HAL-08`.

### PT-09: Integridad Referencial, Reglas de Negocio y Capacidad/Índices (R-09)
- **Responsable:** Jose Andrez Cruz Perez / Mario Pereyra Justiniano | **Revisión:** Mario Pereyra Justiniano
- **Controles evaluados:** `CHK-24` (NC), `CHK-25` (NC)
- **Criterios:** COBIT 5 `DSS06`, `APO11`, `BAI04`; ISO/IEC 27001:2022 `A.8.6`, `A.8.26`.
- **Procedimiento ejecutado:** Consulta a `information_schema.table_constraints`, búsqueda de registros anómalos o huérfanos en `calificaciones` y `pagos`, inventario de `pg_indexes` (`E-04`) y entrevista operativa sobre alertas de disco (`E-14`).
- **Resultado objetivo:** Existen `0` restricciones `FOREIGN KEY` y `0` restricciones `CHECK` de rango de negocio (solo `13` restricciones `NOT NULL` internas). Se detectaron tres anomalías activas en `calificaciones` (`nota = 135.00`, `nota = -10.00` y registro huérfano `id_estudiante = 9999`) y una en `pagos` (`id_estudiante = 8888`, `monto_bs = -350.00`). Solo existen los cuatro índices `pkey`, sin índices secundarios ni alertas preventivas de capacidad.
- **Conclusión del papel de trabajo:** Corrupción lógica demostrada y riesgo de degradación ante picos de matrícula. Genera hallazgo alto `HAL-09`.

### PT-10: Gobierno de Servicios en la Nube, SLAs y Aseguramiento SOC 2 (R-10)
- **Responsable:** Paula Andrea Mendez S. (Auditora de Cumplimiento) | **Revisión:** Mario Pereyra Justiniano
- **Controles evaluados:** `CHK-26` (P)
- **Criterios:** COBIT 5 `EDM01`, `APO09`, `APO10`, `MEA03`; ISO/IEC 27001:2022 `A.5.19`, `A.5.23`; `ISAE 3402 / SOC 2`.
- **Procedimiento ejecutado:** Revisión documental de contratos B2B con las universidades y documentación de proveedores cloud, complementada con entrevista a Asesoría Legal y Gerencia TI (`E-15`).
- **Resultado objetivo:** Existen acuerdos comerciales básicos con las universidades y contratación de infraestructura en la nube, pero falta una matriz formal de responsabilidad compartida, no existen metas medibles de `RTO`/`RPO` en los SLAs de base de datos y no se revisan informes anuales `SOC 2 Tipo II` o `ISAE 3402` del proveedor cloud.
- **Conclusión del papel de trabajo:** Gobierno de terceros incompleto. Genera hallazgo de severidad media `HAL-10`.
