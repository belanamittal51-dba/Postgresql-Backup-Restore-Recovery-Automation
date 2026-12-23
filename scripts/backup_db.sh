#!/usr/bin/env bash
# Lab custom-format backup. Configure DB_NAME, BACKUP_DIR, PGHOST, PGPORT, PGUSER.
set -Eeuo pipefail
DB_NAME="${DB_NAME:-company_production}"
BACKUP_DIR="${BACKUP_DIR:-$HOME/pg_backups}"
PGHOST="${PGHOST:-localhost}"; PGPORT="${PGPORT:-5432}"; PGUSER="${PGUSER:-postgres}"
RETENTION_DAYS="${RETENTION_DAYS:-7}"
STAMP="$(date +%Y%m%d_%H%M%S)"
BACKUP_FILE="$BACKUP_DIR/${DB_NAME}_$STAMP.dump"
mkdir -p "$BACKUP_DIR"
LOG_FILE="${LOG_FILE:-$BACKUP_DIR/backup.log}"
exec >>"$LOG_FILE" 2>&1
echo "[$(date -Is)] Starting backup: $DB_NAME on $PGHOST:$PGPORT"
export PGHOST PGPORT PGUSER
# Keep passwords out of scripts. Use approved .pgpass/secret management.
pg_dump --format=custom --verbose --dbname="$DB_NAME" --file="$BACKUP_FILE"
test -s "$BACKUP_FILE"
pg_restore --list "$BACKUP_FILE" >/dev/null
find "$BACKUP_DIR" -maxdepth 1 -type f -name "${DB_NAME}_*.dump" -mtime +"$RETENTION_DAYS" -print -delete
echo "[$(date -Is)] Backup succeeded: $BACKUP_FILE"
