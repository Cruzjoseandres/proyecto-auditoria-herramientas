#!/bin/bash
set -e
mkdir -p /evidencias

echo "=== [E-01] Inspección PostgreSQL: roles RBAC, superusuarios y bajas (R-01, R-03) ==="
PGPASSWORD=lab_postgres_weak123 psql -h 172.28.0.10 -U postgres -d elbuensaber_prod -c "
SELECT rolname, rolsuper, rolcreaterole, rolcreatedb, rolcanlogin, rolvaliduntil
FROM pg_roles
WHERE rolname NOT LIKE 'pg_%'
ORDER BY rolname;
" > /evidencias/E-01_roles_rbac_usuarios.txt 2>&1

echo "=== [E-02] Segregación multiuniversidad y mezcla de entornos Dev/QA/Prod (R-03, R-08) ==="
PGPASSWORD=lab_postgres_weak123 psql -h 172.28.0.10 -U postgres -d elbuensaber_prod -c "
SELECT datname, pg_size_pretty(pg_database_size(datname)) AS tamano FROM pg_database WHERE datistemplate = false ORDER BY datname;
SELECT table_schema, table_name FROM information_schema.tables WHERE table_schema = 'public' ORDER BY table_name;
SELECT id_universidad, COUNT(*) AS total_estudiantes FROM estudiantes GROUP BY id_universidad ORDER BY id_universidad;
SELECT tablename, rowsecurity FROM pg_tables WHERE schemaname = 'public' ORDER BY tablename;
" > /evidencias/E-02_segregacion_y_entornos.txt 2>&1

echo "=== [E-03] Parámetros de cifrado TLS, logging y datos sensibles en texto plano (R-04, R-05) ==="
PGPASSWORD=lab_postgres_weak123 psql -h 172.28.0.10 -U postgres -d elbuensaber_prod -c "
SELECT name, setting FROM pg_settings
WHERE name IN ('ssl','listen_addresses','logging_collector','log_statement','log_connections','log_disconnections','password_encryption')
ORDER BY name;
SELECT id_estudiante, id_universidad, nombre_completo, ci_documento, correo, password_portal FROM estudiantes ORDER BY id_estudiante LIMIT 8;
" > /evidencias/E-03_cifrado_y_logs_bd.txt 2>&1

echo "=== [E-04] Integridad referencial (FK/CHECK), anomalías e índices (R-09) ==="
PGPASSWORD=lab_postgres_weak123 psql -h 172.28.0.10 -U postgres -d elbuensaber_prod -c "
SELECT tc.table_name, tc.constraint_name, tc.constraint_type
FROM information_schema.table_constraints tc
WHERE tc.table_schema = 'public' AND tc.constraint_type IN ('FOREIGN KEY','CHECK')
ORDER BY tc.table_name;
SELECT id_calificacion, id_universidad, id_estudiante, materia, nota FROM calificaciones WHERE nota < 0 OR nota > 100 OR id_estudiante NOT IN (SELECT id_estudiante FROM estudiantes) ORDER BY id_calificacion;
SELECT id_pago, id_universidad, id_estudiante, concepto, monto_bs FROM pagos WHERE monto_bs <= 0 OR id_estudiante NOT IN (SELECT id_estudiante FROM estudiantes) ORDER BY id_pago;
SELECT tablename, indexname FROM pg_indexes WHERE schemaname = 'public' ORDER BY tablename;
SELECT (SELECT COUNT(*) FROM estudiantes) AS total_estudiantes, (SELECT COUNT(*) FROM calificaciones) AS total_calificaciones, (SELECT COUNT(*) FROM pagos) AS total_pagos;
" > /evidencias/E-04_integridad_fk_capacidad.txt 2>&1

echo "=== [E-05] Prueba controlada de respaldo y restauración con pg_dump / pg_restore (R-02) ==="
{
  echo "--- Prueba 1: Intento de restauración de copia semanal corrupta ---"
  PGPASSWORD=lab_postgres_weak123 pg_restore -l /evidencias/backup_corrupto_test.dump 2>&1 || true
  echo "--- Prueba 2: Generación de backup lógico y verificación de tamaño ---"
  PGPASSWORD=lab_postgres_weak123 pg_dump -h 172.28.0.10 -U postgres -d elbuensaber_prod -f /evidencias/backup_prueba_auditoria.sql 2>&1
  ls -lh /evidencias/backup_prueba_auditoria.sql
  echo "--- Verificación de texto plano en respaldo (primeras líneas con PII y cuentas) ---"
  grep -n -E "Ana Lucía|8241901-SC|CTA-LAB" /evidencias/backup_prueba_auditoria.sql | head -n 6
} > /evidencias/E-05_respaldos_y_restauracion.txt 2>&1

echo "=== [E-06] Escaneo de red y puertos expuestos con Nmap (R-07) ==="
nmap -sV -Pn -p 80,443,3306,5432,8080,1433 172.28.0.10 172.28.0.20 > /evidencias/E-06_nmap_puertos_servicios.txt 2>&1

echo "=== [E-07] Captura de tráfico HTTP sin TLS con tcpdump/tshark (R-04) ==="
tcpdump -i any -w /evidencias/E-07_trafico_sin_tls.pcap -c 25 port 8080 >/dev/null 2>&1 &
TCPDUMP_PID=$!
sleep 1
curl -s -X POST http://172.28.0.20:8080/api/login \
  -H "Content-Type: application/json" \
  -d '{"usuario":"app_saas_admin","password":"lab_app_pass"}' > /evidencias/E-07_http_login_response.json
curl -s "http://172.28.0.20:8080/api/notas?estudiante_id=1" > /dev/null
sleep 1
kill $TCPDUMP_PID 2>/dev/null || true
wait $TCPDUMP_PID 2>/dev/null || true
tshark -r /evidencias/E-07_trafico_sin_tls.pcap -Y "http" -V 2>&1 | grep -E "Request URI:|Full request URI:|Host:|usuario|password|JSON|Line-based" | head -n 40 > /evidencias/E-07_wireshark_trafico_texto_plano.txt 2>&1

echo "=== [E-08] Prueba controlada de Inyección SQL con SQLmap (R-06) ==="
python3 /opt/sqlmap/sqlmap.py -u "http://172.28.0.20:8080/api/notas?estudiante_id=1" \
  --batch --banner --dbs --level=1 --risk=1 --flush-session > /evidencias/E-08_sqlmap_inyeccion_sql.txt 2>&1

echo "=== [E-09] Inspección de credenciales en texto plano en configuración (.env) (R-08) ==="
{
  echo "--- Archivo revisado: api/.env (entorno de laboratorio) ---"
  cat /audit_targets/api.env
} > /evidencias/E-09_secretos_texto_plano_env.txt 2>&1

echo "ALL_DOCKER_AUDIT_TESTS_DONE"
