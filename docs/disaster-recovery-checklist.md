# PostgreSQL Disaster Recovery Checklist

## Prepare
- [ ] Inventory databases, dependencies, owners, and escalation contacts.
- [ ] Define RPO (maximum acceptable data loss) and RTO (maximum recovery time).
- [ ] Schedule logical/physical backups and monitor WAL archive continuity.
- [ ] Keep protected copies away from the primary server/account as policy requires.
- [ ] Encrypt backups, restrict access, and document key recovery.
- [ ] Monitor backup completion, age, disk capacity, and archive gaps.
- [ ] Perform restore drills and record duration/results.
- [ ] Document PostgreSQL version, extensions, roles, configuration, and application dependencies.

## Recover
- [ ] Confirm incident lead and recovery objective.
- [ ] Preserve failed host/logs for investigation.
- [ ] Identify correct backup and verify provenance/checksum where available.
- [ ] Restore to an isolated safe host first.
- [ ] Restore required roles, extensions, configuration, and data.
- [ ] Apply PITR only with a verified recovery chain and approved target.
- [ ] Validate schema, critical row counts, business queries, and application behavior.
- [ ] Obtain owner approval before redirecting production traffic.

## After recovery
- [ ] Monitor errors, replication, storage, and performance.
- [ ] Record achieved RPO/RTO and issues.
- [ ] Improve controls based on root cause.
- [ ] Establish fresh backups and test a new restore.
