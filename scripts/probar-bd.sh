#!/usr/bin/env bash
# Prueba el esquema en un Postgres local (sin Supabase): crea una base temporal,
# aplica el simulador de Supabase, las migraciones, la semilla y las pruebas.
# Uso: PGURL=postgres://postgres@localhost:5432 npm run test:bd
set -euo pipefail
cd "$(dirname "$0")/.."
BASE="${PGURL:-postgres://postgres@localhost:5432}"
DB="hsse_prueba_$$"
psql "$BASE/postgres" -qc "create database $DB" >/dev/null
trap 'psql "$BASE/postgres" -qc "drop database if exists $DB" >/dev/null' EXIT
P="psql $BASE/$DB -q -v ON_ERROR_STOP=1"
$P -f supabase/tests/stub_supabase.sql
for f in supabase/migrations/*.sql; do $P -f "$f"; done
$P -f supabase/seed.sql
$P -f supabase/tests/rls_test.sql
