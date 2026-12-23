#!/usr/bin/env bash
# Restore a custom dump into a NEW test database. Review target before running.
set -Eeuo pipefail
BACKUP_FILE="${BACKUP_FILE:?Set BACKUP_FILE to your dump path}"
TARGET_DB="${TARGET_DB:-company_restore_test}"
PGHOST="${PGHOST:-localhost}"; PGPORT="${PGPORT:-5432}"; PGUSER="${PGUSER:-postgres}"
[[ -s "$BACKUP_FILE" ]] || { echo "Backup missing/empty: $BACKUP_FILE" >&2; exit 1; }
export PGHOST PGPORT PGUSER
echo "Target database: $TARGET_DB"
createdb --maintenance-db=postgres "$TARGET_DB"
pg_restore --verbose --no-owner --dbname="$TARGET_DB" "$BACKUP_FILE"
psql --dbname="$TARGET_DB" --command="SELECT current_database(), now();"
echo "Validate tables, rows, constraints, extensions, permissions, and application behavior."
