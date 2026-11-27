# EVIDENCIA E-14 — Acta de Entrevista Técnica y Observación Directa: Gestión de Cambios, Incidentes y Capacidad

| Campo | Detalle |
| :--- | :--- |
| **Código de evidencia** | `E-14` |
| **Papeles de trabajo asociados** | `PT-05`, `PT-06`, `PT-09` (Controles `CHK-03`, `CHK-14`, `CHK-20`, `CHK-25`; Hallazgos `HAL-05`, `HAL-06`, `HAL-09`) |
| **Fecha de ejecución** | 21 al 25 de septiembre de 2026 |
| **Área / Contraparte entrevistada** | Administradores de Base de Datos (DBA) y Líder de Desarrollo Backend |
| **Equipo auditor participante** | Mario Pereyra Justiniano (Auditor Jefe), Jose Andrez Cruz Perez (Seguridad), Paula Andrea Mendez S. (Cumplimiento) |
| **Criterios contrastados** | COBIT 5 (`BAI04`, `BAI06`, `DSS02`, `MEA01`); ISO/IEC 27001:2022 (`A.5.24`, `A.8.6`, `A.8.15`, `A.8.32`) |

## 1. Objetivo de la verificación
Validar mediante entrevista técnica y observación directa cómo se aprueban y prueban los cambios sobre esquemas y consultas SQL, cómo se gestionan los registros de auditoría e incidentes de seguridad en BD, y qué controles preventivos existen sobre capacidad de almacenamiento y rendimiento.

## 2. Registro de entrevista estructurada y observación directa

| Control verificado | Pregunta / Observación directa | Resultado verificado |
| :--- | :--- | :--- |
| **Control de cambios (`CHK-03`)** | Revisión de historial de despliegues y entrevistas a Backend/DBA sobre pases a producción. | Los cambios de consultas SQL y modificaciones de tablas se despliegan directamente sin comité de cambios, sin revisión de código seguro (SAST/DAST) ni aprobación formal documentada. Corroborado por la exposición de 5 vectores SQLi en `/api/notas` (`E-08`). |
| **Retención y protección de logs (`CHK-14`)** | Inspección operativa del servidor y entrevista sobre bitácoras de auditoría. | No existe colector externo de solo anexado ni SIEM; las bitácoras nativas permanecen desactivadas (`logging_collector = off`, `log_statement = none` en `E-03`) para evitar consumo de disco. |
| **Gestión de incidentes (`CHK-20`)** | Solicitud del procedimiento de clasificación, escalamiento y respuesta a incidentes de BD. | No existe protocolo documentado ni bitácora formal de incidentes de seguridad; los fallos operativos se atienden de forma reactiva por mesa de ayuda. |
| **Capacidad e índices (`CHK-25`)** | Observación de paneles de monitoreo y rutinas de mantenimiento preventivo. | No existen alertas automáticas de saturación de disco (ej. 75 % / 85 %), política de archivado histórico ni mantenimiento de índices secundarios (corroborado en `E-04`: 0 índices secundarios en las tablas operativas). |

## 3. Conclusión de la evidencia E-14
Se confirma el incumplimiento de `CHK-03`, `CHK-14`, `CHK-20` y `CHK-25`, demostrando la ausencia de gobierno de cambios, ceguera forense ante incidentes y falta de monitoreo preventivo de capacidad en el entorno de bases de datos.

**Validado y cerrado:** Jose Andrez Cruz Perez (Auditor de Seguridad) y Paula Andrea Mendez S. (Auditora de Cumplimiento) · Revisado por: Mario Pereyra Justiniano (Auditor Jefe) · Fecha de cierre de acta: 25 de septiembre de 2026.
