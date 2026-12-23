# PostgreSQL Backup, Restore, Recovery & Automation DBA Project

**Beginner / Junior DBA / Fresher / Intern / Student hands-on project**

Practice PostgreSQL backup and restore on Linux, automate logical backups with Bash and Cron, copy backup files to AWS S3, and learn recovery planning including WAL archiving and Point-in-Time Recovery (PITR).

> **Safety:** Practice only on a lab server. Test restores before relying on backups. Never use destructive restore commands against production without approval, a recovery plan, and a verified backup.

## Project goals
- Understand backup types and DBA recovery responsibilities.
- Create and verify logical backups with `pg_dump`.
- Restore using `pg_restore` and `psql`.
- Automate dated backups and retention with Bash.
- Schedule jobs with Cron and review logs.
- Store backup copies in private Amazon S3.
- Learn physical backup, WAL archiving, PITR, and disaster recovery concepts.

## Repository map
- `scripts/backup_db.sh` — custom-format logical backup.
- `scripts/restore_custom_backup.sh` — restore to a separate target database.
- `sql/sample_setup.sql` — sample schema and practice data.
- `cron/backup-crontab.example` — example schedule.
- `docs/backup-restore-guide.md` — step-by-step backup and restore.
- `docs/aws-s3-guide.md` — secure S3 upload and verification.
- `docs/pitr-wal-guide.md` — WAL/PITR overview.
- `docs/disaster-recovery-checklist.md` — recovery checklist.
- `screenshots/evidence/README.md` — evidence checklist.
- `notebooks/Project_Learning_Notes.ipynb` — learning notebook.

## Lab prerequisites
Linux (Ubuntu or Amazon Linux), PostgreSQL server/client tools, a lab database, Bash, Cron, and optionally AWS CLI with a least-privilege S3 role/policy. Adjust commands to your OS and PostgreSQL version.

## Quick start
1. Read `docs/backup-restore-guide.md`.
2. Create a lab database and load `sql/sample_setup.sql`.
3. Configure environment variables and run `scripts/backup_db.sh`.
4. Restore into a separate test database.
5. Validate tables and rows, then study Cron and S3 guides.
6. Record your own successful outputs and screenshots.

## DBA best practices
- Never commit credentials, AWS keys, connection strings, or customer data.
- Prefer EC2 IAM roles over hard-coded AWS access keys.
- Encrypt backups, restrict bucket access, and set retention/lifecycle policies.
- Monitor job exit codes, logs, free disk space, backup age, and S3 upload results.
- Define RPO (acceptable data loss) and RTO (acceptable recovery time).
- A backup is not proven until a restore test succeeds.

## Learning outcomes
Explain backup types, create and restore logical backups, automate jobs, verify recoverability, describe S3 protection, and outline a disaster recovery plan.

**Educational lab template:** review and test in your environment before production use.