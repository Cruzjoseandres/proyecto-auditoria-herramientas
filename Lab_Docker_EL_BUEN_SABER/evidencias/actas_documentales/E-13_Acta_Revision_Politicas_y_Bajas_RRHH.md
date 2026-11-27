# EVIDENCIA E-13 — Acta de Revisión Documental y Entrevista: Políticas de BD y Control de Bajas (RR. HH.)

| Campo | Detalle |
| :--- | :--- |
| **Código de evidencia** | `E-13` |
| **Papel de trabajo asociado** | `PT-01` (Controles `CHK-01`, `CHK-02`; Hallazgo `HAL-01`; Riesgo `R-01`) |
| **Fecha de ejecución** | 18 al 22 de septiembre de 2026 |
| **Área / Contraparte entrevistada** | Departamento de Operaciones y TI (CTO) y consulta externa a Recursos Humanos |
| **Auditora responsable** | Paula Andrea Mendez S. (Auditora de Cumplimiento) |
| **Supervisión y revisión** | Mario Pereyra Justiniano (Auditor Senior / Auditor Jefe) |
| **Criterios contrastados** | COBIT 5 (`EDM01`, `APO01`, `APO07`); ISO/IEC 27001:2022 (`A.5.1`, `A.5.18`) |

## 1. Objetivo de la verificación
Comprobar la existencia, aprobación formal y difusión de políticas internas de gestión y seguridad de bases de datos, así como la existencia y ejecución oportuna del procedimiento de altas, modificaciones y bajas de cuentas privilegiadas ante desvinculaciones de personal técnico.

## 2. Documentación solicitada y resultado de revisión documental

| Documento solicitado | Estado verificado | Observación objetiva |
| :--- | :---: | :--- |
| Política formal de seguridad y administración de bases de datos aprobada por Gerencia General | **Inexistente** | El área maneja únicamente guías operativas informales de soporte sin aprobación directiva ni control de versiones. |
| Procedimiento formal de altas, modificaciones y bajas de accesos a BD (flujo RR. HH. → TI) | **Inexistente** | Las bajas de personal técnico se comunican verbalmente o por mensajería sin ticket obligatorio ni SLA de revocación. |
| Padrón de desvinculaciones de personal TI (últimos 12 meses) proporcionado por RR. HH. | **Recibido (consulta)** | Se constató la desvinculación del exdesarrollador backend identificado con la cuenta `dev_exempleado_carlos`. |

## 3. Registro de entrevista estructurada (CTO — Operaciones y TI)

1. **¿Cuenta EL BUEN SABER con una política aprobada por Gerencia General que regule la administración, seguridad y respaldos de las bases de datos?**  
   *Respuesta registrada:* "No disponemos de una política formal aprobada por Directorio; el crecimiento con las seis universidades priorizó la entrega funcional y trabajamos con acuerdos técnicos internos."
2. **¿Cómo se notifica a los DBAs cuando un colaborador de TI o Desarrollo deja la empresa?**  
   *Respuesta registrada:* "Recursos Humanos avisa por correo o chat interno, pero no existe una lista de verificación vinculante para dar de baja cuentas dentro del motor PostgreSQL."
3. **Al cruzar el padrón de bajas de RR. HH. contra `pg_roles` (`E-01`), se observó activa la cuenta `dev_exempleado_carlos` con `rolsuper = t` y sin fecha de expiración. ¿Estaba autorizada su permanencia?**  
   *Respuesta registrada:* "No, corresponde a personal desvinculado que debió revocarse al finalizar su contrato; no se realizó conciliación periódica de cuentas."

## 4. Conclusión de la evidencia E-13
Se constata el incumplimiento total de `CHK-01` (ausencia de política formal de BD aprobada) y `CHK-02` (ausencia de proceso vinculante de bajas corroborado técnicamente en `E-01` por la persistencia de `dev_exempleado_carlos` como superusuario sin vencimiento).

**Validado y cerrado:** Paula Andrea Mendez S. (Auditora de Cumplimiento) · Revisado por: Mario Pereyra Justiniano (Auditor Jefe) · Fecha de cierre de acta: 25 de septiembre de 2026.
