# Matrices de Análisis de Fase 3 y Evaluación de Capacidad COBIT 5

- **Entidad auditada:** EL BUEN SABER (Auditoría de Bases de Datos)
- **Base de evidencia:** `PT-01` a `PT-10` y evidencias `E-01` a `E-15` (Laboratorio Docker `PostgreSQL 16.16` + estación Windows + revisión documental y entrevistas).
- **Consolidado de cumplimiento (`N = 26` controles):** `1` Cumple (`3,8 %`), `4` Cumple Parcialmente (`15,4 %`), `21` No Cumple (`80,8 %`). Índice ponderado: `11,5 %`.
- **Consolidado de hallazgos (`N = 10`):** `6` Críticos, `3` Altos, `1` Medio. **Dictamen recomendado:** Adverso / Desfavorable.

---

## Matriz 1: Evidencias Analizadas

| ID | Elemento evaluado | Criterio de auditoría | Resultado observado | Evidencia / PT |
| :--- | :--- | :--- | :--- | :--- |
| EV-01 | Políticas de seguridad de BD y control de bajas | COBIT APO01, APO07 / ISO A.5.1, A.5.18 | Sin política aprobada; cuenta `dev_exempleado_carlos` activa con `rolsuper=t` y sin vencimiento | E-01, E-13 / PT-01 |
| EV-02 | Respaldos, aislamiento 3-2-1 y restauración | COBIT DSS04 / ISO A.8.13, A.8.24 / ISO 22301 | Backups en servidor local con permisos `777` y texto plano; `pg_restore` falló (`unsupported version 95.67`) | E-05 / PT-02 |
| EV-03 | Roles RBAC, cuentas DBA y segregación multicliente | COBIT DSS05, APO13 / ISO A.5.15, A.8.2, A.8.5 | 4 de 5 roles son `SUPERUSER`; 6 universidades en esquema único `public` con `rowsecurity=f` | E-01, E-02, E-09 / PT-03 |
| EV-04 | Cifrado en reposo y TLS en tránsito | COBIT DSS05, BAI02 / ISO A.8.24, A.8.20 | `ssl=off`; `ci_documento` y `password_portal` en claro; `tshark` capturó credenciales HTTP en claro | E-03, E-07 / PT-04 |
| EV-05 | Registros de auditoría (logs) e incidentes | COBIT MEA01, DSS02 / ISO A.8.15, A.5.24 | `logging_collector=off`, `log_statement=none`, `log_connections=off`; sin protocolo de incidentes | E-03, E-14 / PT-05 |
| EV-06 | Seguridad de consultas SQL y control de cambios | COBIT BAI03, BAI06 / ISO A.8.28, A.8.32 / OWASP Top 10:2021 A03 | `SQLmap` explotó 5 vectores SQLi en `/api/notas` (143 reqs, banner `PostgreSQL 16.16`); sin aprobación de cambios | E-08, E-14 / PT-06 |
| EV-07 | Hardening de motor, puertos y host Windows | COBIT BAI09, BAI10, DSS01 / ISO A.8.8, A.8.9, A.8.22 | `listen_addresses=*`, `Nmap` vio `5432/tcp` y `8080/tcp` abiertos; host Windows parcheado (`KB5126256`) pero con servicios de escritorio y firewall inbound `NotConfigured` | E-03, E-06, E-10, E-11, E-12 / PT-07 |
| EV-08 | Entornos Dev/QA/Prod y gestión de secretos | COBIT BAI03, APO13 / ISO A.8.31, A.8.11, A.8.24 | `prod`, `qa` y `dev` en la misma instancia; PII real sin enmascarar en QA; `api/.env` en texto plano | E-02, E-09 / PT-08 |
| EV-09 | Integridad referencial (FK/CHECK) e índices | COBIT DSS06, BAI04 / ISO A.8.6, A.8.26 | `0` FK, `0` CHECK de negocio; 3 notas anómalas (`135`, `-10`, `id=9999`) y 1 pago (`-350 Bs`, `id=8888`); `0` índices secundarios | E-04, E-14 / PT-09 |
| EV-10 | Gobierno cloud, SLAs y reportes SOC 2 | COBIT EDM01, APO09, APO10 / ISO A.5.19, A.5.23 | Contratos base vigentes sin matriz de responsabilidad compartida, sin SLAs de RTO/RPO ni verificación `SOC 2` | E-15 / PT-10 |

---

## Matriz 2: Evaluación de Cumplimiento y Capacidad COBIT 5 (ISO/IEC 15504)

| Proceso COBIT 5 | Dominio | Controles CHK asociados | Cumplimiento | Nivel ISO 15504 (0-5) | Escala N-P-L-F (PA 1.1) | Justificación técnica basada en evidencia |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **EDM01 / EDM03** | Gobierno | CHK-01, CHK-07, CHK-26 | No cumple / Parcial | Nivel 1 (Incompleto hacia 0) -> **Nivel 0** | **N (10 %)** | Sin política formal de seguridad de BD ni lineamientos de riesgo multicliente o matriz cloud aprobados (`E-13`, `E-15`). |
| **APO01 / APO07** | Gestión | CHK-01, CHK-02 | No cumple | **Nivel 0** (Incompleto) | **N (5 %)** | Falta normativa formal y se confirmó superusuario activo de excolaborador (`dev_exempleado_carlos`, `E-01`). |
| **APO09 / APO10** | Gestión | CHK-26 | Parcial | **Nivel 0** (Incompleto) | **P (40 %)** | Existen contratos comerciales y servicios en la nube, pero sin matriz de responsabilidad ni validación `SOC 2` (`E-15`); bajo ISO/IEC 15504 un PA 1.1 en `P (40 %)` permanece en Nivel 0. |
| **APO13** | Gestión | CHK-08, CHK-10, CHK-23 | No cumple | **Nivel 0** (Incompleto) | **N (5 %)** | Sin cifrado de datos sensibles, sin gestor de secretos (`api/.env` en claro) y sin mínimo privilegio (`E-03`, `E-09`). |
| **BAI03 / BAI06 / BAI07** | Gestión | CHK-03, CHK-15, CHK-22 | No cumple | **Nivel 0** (Incompleto) | **N (0 %)** | Inyección SQL crítica en API (`E-08`), mezcla de `Dev/QA/Prod` sin enmascarar (`E-02`) y despliegues sin control de cambios (`E-14`). |
| **BAI04** | Gestión | CHK-25 | No cumple | **Nivel 0** (Incompleto) | **N (10 %)** | Ausencia de índices secundarios en tablas transaccionales y de alertas automatizadas de capacidad (`E-04`, `E-14`). |
| **BAI09 / BAI10** | Gestión | CHK-17, CHK-18, CHK-19 | Parcial | **Nivel 1** (Ejecutado) | **L (55 %)** | El host anfitrión presenta parches recientes (`KB5126256`) y binarios base firmados, pero carece de línea base de endurecimiento de servidor (`E-10` a `E-12`). |
| **DSS01 / DSS02** | Gestión | CHK-16, CHK-20 | No cumple | **Nivel 0** (Incompleto) | **N (10 %)** | Puertos `5432` y `8080` expuestos (`listen_addresses=*`, `E-06`) y atención reactiva sin procedimiento de incidentes (`E-14`). |
| **DSS04** | Gestión | CHK-04, CHK-05, CHK-06 | No cumple / Parcial | **Nivel 0** (Incompleto) | **P (20 %)** | Existen dumps locales `pg_dump`, pero en el mismo servidor, permisos `777`, texto plano y falla crítica de `pg_restore` (`E-05`). |
| **DSS05 / DSS06** | Gestión | CHK-07 a CHK-12, CHK-21, CHK-24 | No cumple | **Nivel 0** (Incompleto) | **N (0 %)** | Cero RBAC (4/5 superusuarios), `rowsecurity=f`, `ssl=off`, tráfico HTTP en claro y `0` FK/CHECK con datos corruptos (`E-01` a `E-04`, `E-07`). |
| **MEA01 / MEA02 / MEA03** | Gestión | CHK-09, CHK-13, CHK-14, CHK-26 | No cumple | **Nivel 0** (Incompleto) | **N (0 %)** | Logging completamente apagado (`logging_collector=off`, `log_statement=none`) y sin monitoreo independiente de cumplimiento (`E-03`). |

> **Capacidad global observada:** Nivel 0 (Proceso Incompleto) en 10 de 11 agrupaciones evaluadas (90,9 %) y Nivel 1 (Proceso Ejecutado de forma ad hoc) únicamente en 1 agrupación (`BAI09/BAI10`, 9,1 %), muy por debajo del objetivo mínimo de Nivel 2-3 requerido para un proveedor SaaS multicliente.

---

## Matriz 3: Desviaciones y Debilidades Detectadas

| Código | Debilidad / Desviación identificada | Estado esperado (Criterio) | Estado real (Evidencia) | Brecha crítica |
| :--- | :--- | :--- | :--- | :--- |
| DES-01 | Política ausente y baja tardía de excolaborador | Política aprobada y revocación inmediata en bajas | Sin política; `dev_exempleado_carlos` activo como `SUPERUSER` (`E-01`) | Acceso administrativo no autorizado tras desvinculación |
| DES-02 | Respaldos locales corruptos, abiertos y sin cifrar | Regla 3-2-1, cifrado y pruebas exitosas de restore | Backups locales `777` en claro y `pg_restore` fallido (`E-05`) | Riesgo directo de pérdida irreversible de datos |
| DES-03 | Superusuarios compartidos y mezcla multicliente | RBAC nominal, mínimo privilegio y aislamiento RLS/esquema | 4/5 superusuarios; 6 universidades en `public` con `rowsecurity=f` (`E-01`, `E-02`) | Acceso cruzado y falta de trazabilidad individual |
| DES-04 | Ausencia de cifrado en reposo y TLS en red | Cifrado de PII/credenciales y TLS obligatorio | `ssl=off`, PII en texto plano y login HTTP capturado (`E-03`, `E-07`) | Interceptación de credenciales y fuga masiva de PII |
| DES-05 | Auditoría del motor apagada y sin plan de incidentes | Logs activos de DDL/DML/login en repositorio inmutable | `logging_collector=off`, `log_statement=none`; sin protocolo (`E-03`, `E-14`) | Imposibilidad de detección e investigación forense |
| DES-06 | Inyección SQL en API y ausencia de control de cambios | Consultas parametrizadas y cambios aprobados/probados | 5 vectores SQLi confirmados por `SQLmap` en `/api/notas` (`E-08`) | Extracción o alteración total de la BD vía web |
| DES-07 | Puertos de BD expuestos y endurecimiento incompleto | Acceso de BD restringido por red y hardening documentado | `listen_addresses=*`, `5432/tcp` y `8080/tcp` abiertos (`E-06`, `E-11`) | Superficie de ataque innecesaria en red interna/externa |
| DES-08 | Mezcla de Dev/QA/Prod y secretos en texto plano | Entornos separados, datos enmascarados y bóveda de secretos | `prod`, `qa` y `dev` en misma instancia; `api/.env` en claro (`E-02`, `E-09`) | Filtración de datos reales y compromiso por robo de archivo |
| DES-09 | Sin integridad referencial ni índices secundarios | FK/CHECK obligatorios, borrado lógico e índices/alertas | `0` FK, `0` CHECK de negocio, 4 registros corruptos, `0` índices sec. (`E-04`) | Corrupción silenciosa de notas/pagos y lentitud operativa |
| DES-10 | Gobierno cloud sin matriz de responsabilidad ni SOC 2 | Matriz formal, SLAs con RTO/RPO y revisión anual SOC 2 | Solo contratos base sin evidencia de aseguramiento cloud (`E-15`) | Ambigüedad ante incidentes y brechas contractuales B2B |

---

## Matriz 4: Hallazgos de Auditoría (HAL-01 a HAL-10)

| Código | Título del hallazgo | Área | Condición | Criterio | Evidencia | Causa | Efecto |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **HAL-01** | Ausencia de política de BD y cuenta activa de excolaborador con privilegio superusuario | TI / Cumplim. | No existe política aprobada de BD y permanece activa `dev_exempleado_carlos` (`rolsuper=t`, sin expiración). | COBIT APO01, APO07; ISO A.5.1, A.5.18 | E-01, E-13 / PT-01 | Ausencia de gobierno documental y desconexión entre bajas de RR. HH. y TI. | Acceso ilegítimo persistente con control total del motor y riesgo de sabotaje o fuga. |
| **HAL-02** | Fallo de restauración de respaldo, permisos abiertos y almacenamiento en el mismo servidor sin cifrado | TI / DBA | `pg_restore` falló (`unsupported version 95.67`); backups en `/backups_locales` del mismo servidor, permisos `777` y texto plano. | COBIT DSS04; ISO A.8.13, A.8.24; ISO 22301 | E-05 / PT-02 | Inexistencia de estrategia 3-2-1, cifrado de dumps y calendario de pruebas de restauración. | Pérdida irrecuperable de registros de las seis universidades ante fallos o ransomware. |
| **HAL-03** | Inexistencia de RBAC, uso de superusuarios compartidos y falta de segregación lógica multicliente | TI / DBA | 4 de 5 roles son `SUPERUSER`; la API usa `app_saas_admin`; 6 universidades comparten `public` con `rowsecurity=f`. | COBIT DSS05, APO13; ISO A.5.15, A.8.2, A.8.5 | E-01, E-02, E-09 / PT-03 | Configuración rápida por comodidad operativa sin diseño de perfiles ni aislamiento por cliente. | Filtración de datos entre universidades y pérdida total de atribución de acciones. |
| **HAL-04** | Falta de cifrado de datos sensibles en reposo y transmisión de credenciales en texto plano sin TLS | TI / Redes | `ssl=off` en PostgreSQL; `ci_documento`, `password_portal` y cuentas sin cifrar; `tshark` capturó login HTTP en claro. | COBIT DSS05, BAI02; ISO A.8.24, A.8.20 | E-03, E-07 / PT-04 | Omisión de certificados TLS y falta de cifrado/hashing en el diseño de esquema y API. | Captura directa de credenciales en red y exposición de datos personales y financieros. |
| **HAL-05** | Desactivación total de logs de auditoría y ausencia de procedimiento de respuesta a incidentes | TI / Operac. | `logging_collector=off`, `log_statement=none`, `log_connections=off`; sin flujo documentado de incidentes. | COBIT MEA01, DSS02; ISO A.8.15, A.5.24 | E-03, E-14 / PT-05 | Parámetros por defecto del motor sin estrategia de monitoreo ni repositorio SIEM. | Imposibilidad de detectar intrusiones o identificar responsables ante alteración de notas/pagos. |
| **HAL-06** | Vulnerabilidad crítica de inyección SQL en la API y ausencia de control de cambios | Desarrollo / TI | `SQLmap` explotó 5 vectores SQLi en `/api/notas?estudiante_id=1`, extrayendo banner y esquemas; sin control de cambios. | COBIT BAI03, BAI06; ISO A.8.28, A.8.32; OWASP Top 10:2021 A03 | E-08, E-14 / PT-06 | Concatenación directa de entradas en consultas SQL y despliegues sin revisión de seguridad. | Lectura, modificación o borrado completo de la base de datos desde peticiones HTTP. |
| **HAL-07** | Exposición de puertos de base de datos y API sin endurecimiento integral del servidor | TI / Infra. | `listen_addresses=*`, `Nmap` detectó `5432/tcp` y `8080/tcp` abiertos; servicios no esenciales y firewall inbound `NotConfigured` en host. | COBIT BAI09, BAI10, DSS01; ISO A.8.8, A.8.9, A.8.22 | E-03, E-06, E-10..E-12 / PT-07 | Despliegue con configuración por defecto sin segmentación de red ni guía de hardening. | Aumento de la superficie de ataque y riesgo de compromiso lateral del motor de BD. |
| **HAL-08** | Coexistencia de entornos Dev/QA/Prod con datos sin enmascarar y credenciales en texto plano | Desarrollo / TI | `prod`, `qa` y `dev` en la misma instancia; `elbuensaber_qa` copia PII real sin enmascarar; `api/.env` guarda claves en claro. | COBIT BAI03, APO13; ISO A.8.31, A.8.11, A.8.24 | E-02, E-09 / PT-08 | Ahorro de infraestructura y ausencia de gestor de secretos y scripts de anonimización. | Compromiso de producción por errores en pruebas y robo directo de credenciales de superusuario. |
| **HAL-09** | Ausencia de integridad referencial (FK/CHECK), registros corruptos y falta de índices y alertas | TI / Desarrollo | `0` FK, `0` CHECK de negocio; notas `135`, `-10` y huérfano `9999`; pago `-350 Bs` (`8888`); `0` índices secundarios ni alertas. | COBIT DSS06, BAI04; ISO A.8.6, A.8.26 | E-04, E-14 / PT-09 | Diseño relacional incompleto que delega validaciones a la aplicación sin control en BD. | Distorsión de historiales académicos y estados financieros, más caídas en picos de matrícula. |
| **HAL-10** | Deficiencias en gobierno de servicios en la nube, SLAs y aseguramiento de terceros | Legal / TI | Sin matriz formal de responsabilidad compartida, sin SLAs medibles de RTO/RPO y sin revisión de reportes `SOC 2 / ISAE 3402`. | COBIT EDM01, APO09, APO10; ISO A.5.19, A.5.23 | E-15 / PT-10 | Gestión contractual centrada solo en facturación comercial sin cláusulas técnicas de seguridad. | Responsabilidades difusas ante incidentes cloud e incumplimiento de expectativas B2B. |

---

## Matriz 5: Evaluación de Riesgos Asociados a los Hallazgos (Confirmados)

| Hallazgo | Riesgo Fase I | Valor Fase I (P×I) | Valor Confirmado Fase III (P×I) | Nivel Confirmado | Variación y justificación técnica |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **HAL-01** | R-01 | 3 × 3 = 9 (Crítico) | **3 × 3 = 9** | **Crítico** | Ratificado: se confirmó superusuario activo de excolaborador y ausencia de política (`E-01`, `E-13`). |
| **HAL-02** | R-02 | 2 × 3 = 6 (Alto) | **3 × 3 = 9** | **Crítico** | **Elevado a Crítico:** `E-05` probó corrupción real (`pg_restore` fallido), permisos `777` y texto plano en el mismo host. |
| **HAL-03** | R-03 | 3 × 3 = 9 (Crítico) | **3 × 3 = 9** | **Crítico** | Ratificado: 4/5 superusuarios compartidos y 6 universidades sin RLS en `public` (`E-01`, `E-02`). |
| **HAL-04** | R-04 | 2 × 3 = 6 (Alto) | **3 × 3 = 9** | **Crítico** | **Elevado a Crítico:** `E-03` y `E-07` confirmaron `ssl=off`, PII en claro y captura real de credenciales HTTP. |
| **HAL-05** | R-05 | 3 × 3 = 9 (Crítico) | **3 × 3 = 9** | **Crítico** | Ratificado: todos los parámetros de logging del motor están desactivados (`E-03`). |
| **HAL-06** | R-06 | 3 × 3 = 9 (Crítico) | **3 × 3 = 9** | **Crítico** | Ratificado: 5 vectores de inyección SQL explotados en vivo con `SQLmap` (`E-08`). |
| **HAL-07** | R-07 | 2 × 3 = 6 (Alto) | **2 × 3 = 6** | **Alto** | Ratificado: puertos `5432` y `8080` expuestos (`E-06`); mitigado parcialmente por parches vigentes en host (`E-10`). |
| **HAL-08** | R-08 | 2 × 3 = 6 (Alto) | **2 × 3 = 6** | **Alto** | Ratificado: `prod`, `qa` y `dev` juntos con PII sin enmascarar y `.env` en claro (`E-02`, `E-09`). |
| **HAL-09** | R-09 | 3 × 2 = 6 (Alto) | **3 × 2 = 6** | **Alto** | Ratificado: 4 registros corruptos activos sin FK/CHECK y sin índices secundarios (`E-04`). |
| **HAL-10** | R-10 | 2 × 2 = 4 (Medio) | **2 × 2 = 4** | **Medio** | Ratificado: falta matriz cloud, SLAs RTO/RPO y revisión anual `SOC 2` (`E-15`). |
