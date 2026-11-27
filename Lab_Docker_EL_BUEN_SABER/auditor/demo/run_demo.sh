#!/usr/bin/env bash
set -uo pipefail

export PGPASSWORD="${PGPASSWORD:-lab_postgres_weak123}"

CYAN='\033[1;36m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
WHITE='\033[1;37m'
GRAY='\033[0;90m'
RED='\033[1;31m'
NC='\033[0m'

header() {
  local title="$1"
  local cmd="$2"
  echo ""
  echo -e "${CYAN}========================================================================${NC}"
  echo -e "${WHITE}  ${title}${NC}"
  echo -e "${CYAN}========================================================================${NC}"
  echo -e "${YELLOW}COMANDO EJECUTADO:${NC}"
  echo -e "${GREEN}  ${cmd}${NC}"
  echo -e "${GRAY}------------------------------------------------------------------------${NC}"
}

run_01() {
  local q="SELECT rolname, rolsuper, rolcreaterole, rolcreatedb, rolcanlogin, rolvaliduntil FROM pg_roles WHERE rolname NOT LIKE 'pg_%' ORDER BY rolname;"
  header "[E-01] HAL-01 — Roles RBAC, 4/5 SUPERUSER y cuenta activa de excolaborador" \
         "psql -h 172.28.0.10 -U postgres -d elbuensaber_prod -c \"$q\""
  psql -h 172.28.0.10 -U postgres -d elbuensaber_prod -c "$q"
}

run_02() {
  local q="SELECT datname, pg_size_pretty(pg_database_size(datname)) AS tamano FROM pg_database WHERE datistemplate = false ORDER BY datname; SELECT id_universidad, COUNT(*) AS estudiantes FROM estudiantes GROUP BY id_universidad ORDER BY id_universidad; SELECT tablename, rowsecurity FROM pg_tables WHERE schemaname = 'public' ORDER BY tablename;"
  header "[E-02] HAL-03 / HAL-08 — Entornos Prod/QA/Dev juntos, 6 universidades y RLS=false" \
         "psql -h 172.28.0.10 -U postgres -d elbuensaber_prod -c \"$q\""
  psql -h 172.28.0.10 -U postgres -d elbuensaber_prod -c "$q"
}

run_03() {
  local q="SELECT name, setting FROM pg_settings WHERE name IN ('ssl','listen_addresses','logging_collector','log_statement','log_connections','log_disconnections') ORDER BY name; SELECT id_estudiante, id_universidad, nombre_completo, ci_documento, password_portal FROM estudiantes ORDER BY id_estudiante LIMIT 6;"
  header "[E-03] HAL-04 / HAL-05 — Cifrado ssl=off, logs apagados y PII/claves en claro" \
         "psql -h 172.28.0.10 -U postgres -d elbuensaber_prod -c \"$q\""
  psql -h 172.28.0.10 -U postgres -d elbuensaber_prod -c "$q"
}

run_04() {
  local q="SELECT table_name, constraint_name, constraint_type FROM information_schema.table_constraints WHERE table_schema='public' AND constraint_type IN ('FOREIGN KEY','CHECK') ORDER BY table_name; SELECT id_calificacion, id_universidad, id_estudiante, materia, nota FROM calificaciones WHERE nota < 0 OR nota > 100 OR id_estudiante NOT IN (SELECT id_estudiante FROM estudiantes); SELECT id_pago, id_universidad, id_estudiante, concepto, monto_bs FROM pagos WHERE monto_bs <= 0 OR id_estudiante NOT IN (SELECT id_estudiante FROM estudiantes); SELECT tablename, indexname FROM pg_indexes WHERE schemaname='public' ORDER BY tablename;"
  header "[E-04] HAL-09 — Integridad referencial (0 FK), 4 registros anomalos e indices" \
         "psql -h 172.28.0.10 -U postgres -d elbuensaber_prod -c \"$q\""
  psql -h 172.28.0.10 -U postgres -d elbuensaber_prod -c "$q"
}

run_05() {
  header "[E-05] HAL-02 — Fallo pg_restore (dump corrupto), permisos 777 y backup en texto plano" \
         "pg_restore -l /evidencias/backup_corrupto_test.dump ; head -n 5 /evidencias/E-05_permisos_backups_locales.txt ; grep -n -E 'Ana Lucía|8241901-SC|CTA-LAB' /evidencias/backup_prueba_auditoria.sql | head -n 4"
  pg_restore -l /evidencias/backup_corrupto_test.dump || true
  echo "---"
  if [ -f /evidencias/E-05_permisos_backups_locales.txt ]; then
    head -n 5 /evidencias/E-05_permisos_backups_locales.txt
  else
    echo "(Generando lista de respaldos en /evidencias)"
    ls -la /evidencias/*.sql /evidencias/*.dump 2>/dev/null || true
  fi
  echo "---"
  if [ -f /evidencias/backup_prueba_auditoria.sql ]; then
    grep -n -E "Ana Lucía|8241901-SC|CTA-LAB" /evidencias/backup_prueba_auditoria.sql | head -n 4 || true
  else
    echo "(Ejecutando pg_dump rapido para inspeccion en texto plano)"
    pg_dump -h 172.28.0.10 -U postgres elbuensaber_prod | grep -n -E "Ana Lucía|8241901-SC|CTA-LAB" | head -n 4 || true
  fi
}

run_06() {
  header "[E-06] HAL-07 — Escaneo de puertos y servicios expuestos (Nmap)" \
         "nmap -sV -Pn -p 80,443,3306,5432,8080,1433 172.28.0.10 172.28.0.20"
  nmap -sV -Pn -p 80,443,3306,5432,8080,1433 172.28.0.10 172.28.0.20
}

run_07() {
  header "[E-07] HAL-04 — Captura en vivo de credenciales HTTP sin TLS (tcpdump + tshark)" \
         "rm -f /tmp/live.pcap && tcpdump -i any -w /tmp/live.pcap -c 20 port 8080 & curl -s -X POST http://172.28.0.20:8080/api/login ... && tshark -r /tmp/live.pcap -Y http -V"
  rm -f /tmp/live.pcap
  tcpdump -i any -w /tmp/live.pcap -c 20 port 8080 >/dev/null 2>&1 &
  local pid=$!
  sleep 1
  echo -e "${YELLOW}Respuesta de la API POST /api/login:${NC}"
  curl -s -X POST http://172.28.0.20:8080/api/login \
    -H "Content-Type: application/json" \
    -d '{"usuario":"app_saas_admin","password":"lab_app_pass"}'
  echo ""
  sleep 1
  kill "$pid" 2>/dev/null || true
  wait "$pid" 2>/dev/null || true
  echo -e "${YELLOW}Paquetes HTTP capturados en texto plano (tshark):${NC}"
  tshark -r /tmp/live.pcap -Y http -V 2>&1 | grep -E "Full request URI|usuario|password" | head -n 20 || true
}

run_08() {
  header "[E-08] HAL-06 — Prueba controlada de Inyeccion SQL en vivo (SQLmap ~25-30s)" \
         "python3 /opt/sqlmap/sqlmap.py -u 'http://172.28.0.20:8080/api/notas?estudiante_id=1' --batch --flush-session --banner --dbs --level=1 --risk=1"
  rm -rf /root/.local/share/sqlmap/output/172.28.0.20
  python3 /opt/sqlmap/sqlmap.py \
    -u 'http://172.28.0.20:8080/api/notas?estudiante_id=1' \
    --batch --flush-session --banner --dbs --level=1 --risk=1
}

run_09() {
  header "[E-09] HAL-08 — Secretos y credenciales en texto plano (api/.env)" \
         "cat /audit_targets/api.env"
  cat /audit_targets/api.env
  echo ""
}

dispatch() {
  case "${1,,}" in
    1|01|e-01|e01) run_01 ;;
    2|02|e-02|e02) run_02 ;;
    3|03|e-03|e03) run_03 ;;
    4|04|e-04|e04) run_04 ;;
    5|05|e-05|e05) run_05 ;;
    6|06|e-06|e06) run_06 ;;
    7|07|e-07|e07) run_07 ;;
    8|08|e-08|e08) run_08 ;;
    9|09|e-09|e09) run_09 ;;
    all|t|todas)
      for n in 1 2 3 4 5 6 7 8 9; do dispatch "$n"; done
      ;;
    *)
      echo -e "${RED}Opcion no valida: $1 (usa 1..9 o all)${NC}"
      return 1
      ;;
  esac
}

if [ $# -gt 0 ]; then
  for arg in "$@"; do
    dispatch "$arg"
  done
  exit 0
fi

while true; do
  echo ""
  echo -e "${CYAN}╔══════════════════════════════════════════════════════════════════════╗${NC}"
  echo -e "${CYAN}║   MENU DEMOSTRACION EN VIVO (DOCKER) — AUDITORIA BD EL BUEN SABER    ║${NC}"
  echo -e "${CYAN}╠══════════════════════════════════════════════════════════════════════╣${NC}"
  echo -e "${WHITE}║  [1] E-01 : psql — Roles RBAC, 4/5 SUPERUSER y excolaborador activo  ║${NC}"
  echo -e "${WHITE}║  [2] E-02 : psql — Prod/QA/Dev juntos, 6 universidades y RLS=false   ║${NC}"
  echo -e "${WHITE}║  [3] E-03 : psql — ssl=off, logs apagados y PII/claves en claro      ║${NC}"
  echo -e "${WHITE}║  [4] E-04 : psql — Integridad (0 FK), 4 registros anomalos e indices ║${NC}"
  echo -e "${WHITE}║  [5] E-05 : pg_restore fallido (95.67), permisos 777 y dump en claro ║${NC}"
  echo -e "${WHITE}║  [6] E-06 : Nmap — Escaneo de puertos 5432 (PG) y 8080 (API HTTP)    ║${NC}"
  echo -e "${WHITE}║  [7] E-07 : tcpdump + tshark — Login HTTP capturado en texto plano   ║${NC}"
  echo -e "${WHITE}║  [8] E-08 : SQLmap — Inyeccion SQL en vivo (~25-30 s, sin cache)     ║${NC}"
  echo -e "${WHITE}║  [9] E-09 : Secretos en texto plano (api/.env: DB_PASS + JWT_SECRET) ║${NC}"
  echo -e "${YELLOW}║  [T] Todas las pruebas (1 a 9)   |   [C] Limpiar pantalla  | [Q] Fin ║${NC}"
  echo -e "${CYAN}╚══════════════════════════════════════════════════════════════════════╝${NC}"
  read -rp "Elige prueba (1-9, T, C, Q): " opt
  case "${opt,,}" in
    q|quit|exit) break ;;
    c|clear) clear ;;
    "") continue ;;
    *) dispatch "$opt" ;;
  esac
done
