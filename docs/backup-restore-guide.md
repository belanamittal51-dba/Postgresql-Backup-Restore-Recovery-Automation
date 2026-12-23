# PostgreSQL Backup & Restore Guide — Beginner

## Backup types and tools
- `pg_dump`: logical backup of one database.
- `pg_dump -Fc`: custom format, compressed and flexible for `pg_restore`.
- `pg_dump -Fp`: plain SQL text; restore with `psql`.
- `pg_dump -Fd`: directory format; supports parallel dump/restore.
- `pg_dumpall`: cluster-wide SQL dump, including global objects such as roles. Protect and review it.

## Create a lab database
```bash
createdb company_production
psql -d company_production -f sql/sample_setup.sql
```

## Custom-format backup and inspection
```bash
pg_dump -Fc -d company_production -f company_production.dump
pg_restore --list company_production.dump
```

## Restore into a separate test database
```bash
createdb company_restore_test
pg_restore --verbose --no-owner -d company_restore_test company_production.dump
psql -d company_restore_test -c '\\dt'
psql -d company_restore_test -c 'SELECT count(*) FROM employees;'
```
Roles, ownership, extensions, and tablespaces may need separate planning. `--no-owner` is convenient for a lab restore but may differ from production requirements.

## Plain SQL
```bash
pg_dump -Fp -d company_production -f company_production.sql
createdb company_plain_test
psql -d company_plain_test -f company_production.sql
```

## Directory format / parallel jobs
```bash
pg_dump -Fd -j 4 -d company_production -f company_production_dir
createdb company_directory_test
pg_restore -j 4 -d company_directory_test company_production_dir
```
Adjust parallelism to available resources.

## Verification
Check command exit status, file size, archive listing, restore success, tables, row counts, constraints, indexes, and critical queries. Record restore time and warnings. A backup is trustworthy only after restore tests.

**Safety:** Do not drop or overwrite production during practice. Confirm host and database name before any restore operation. Backups may contain sensitive data.
