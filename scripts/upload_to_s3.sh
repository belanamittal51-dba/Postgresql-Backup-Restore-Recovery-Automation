#!/usr/bin/env bash
# Upload one verified lab backup to a private S3 bucket.
set -Eeuo pipefail
BACKUP_FILE="${BACKUP_FILE:?Set BACKUP_FILE to the local backup path}"
S3_URI="${S3_URI:?Set S3_URI, e.g. s3://private-bucket/postgresql/lab/}"
[[ -s "$BACKUP_FILE" ]] || { echo "Backup missing/empty: $BACKUP_FILE" >&2; exit 1; }
aws sts get-caller-identity >/dev/null
aws s3 cp "$BACKUP_FILE" "$S3_URI" --sse AES256
aws s3 ls "$S3_URI$(basename "$BACKUP_FILE")"
echo "Upload and object listing succeeded. Still perform a download-and-restore test."
