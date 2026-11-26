#!/bin/sh
set -e
mkdir -p /var/lib/postgresql/data/backups_locales /evidencias
pg_dump -U postgres -d elbuensaber_prod -f /var/lib/postgresql/data/backups_locales/elbuensaber_prod_full.sql
printf "PGDMP_CORRUPTO_NO_VALIDO_0000\n" > /var/lib/postgresql/data/backups_locales/elbuensaber_semanal_corrupto.dump
chmod -R 777 /var/lib/postgresql/data/backups_locales
cp /var/lib/postgresql/data/backups_locales/elbuensaber_semanal_corrupto.dump /evidencias/backup_corrupto_test.dump
ls -la /var/lib/postgresql/data/backups_locales > /evidencias/E-05_permisos_backups_locales.txt
