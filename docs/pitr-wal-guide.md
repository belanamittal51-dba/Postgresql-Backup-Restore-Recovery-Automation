# WAL Archiving and Point-in-Time Recovery (PITR)

## Logical vs physical
- `pg_dump` creates a logical backup for portability, selective restore, and migration.
- A physical base backup captures PostgreSQL cluster data files in a recovery-compatible manner.
- WAL (Write-Ahead Log) records changes. A valid base backup plus the required continuous WAL archive can support recovery to a target point in time.

## PITR workflow concept
1. Take a consistent physical base backup.
2. Configure WAL archiving to copy completed WAL segments to durable protected storage.
3. Monitor archive success and preserve the base backup plus WAL sequence and metadata.
4. Restore the base backup to an isolated recovery host.
5. Configure recovery to replay archived WAL and stop at a selected time, transaction, or restore point.
6. Validate recovered data and application consistency before redirecting traffic.

Review version-specific PostgreSQL documentation for `archive_mode`, `archive_command`, `restore_command`, and recovery target settings. Example concept only:
```conf
archive_mode = on
# Design and test a safe archive_command for your environment.
```

PITR requires a valid base backup and an unbroken WAL chain. Monitor archive gaps, storage, permissions, and command failures. Always test on an isolated recovery instance and keep the original data untouched. Do not copy untested configuration into production.
