# AWS S3 Backup Storage — Lab Guide

S3 provides an off-host copy so one server or disk failure does not destroy every backup.

1. Create a private bucket in an appropriate AWS region.
2. Keep Block Public Access enabled.
3. Enable encryption, versioning, and a retention/lifecycle policy.
4. Prefer an EC2 IAM role with only required permissions to the chosen bucket/prefix.
5. Install AWS CLI and verify identity: `aws sts get-caller-identity`.
6. Upload and confirm object existence and size.

Example (replace bucket/file):
```bash
aws s3 cp ./company_production.dump s3://YOUR-PRIVATE-BUCKET/postgresql/lab/
aws s3 ls s3://YOUR-PRIVATE-BUCKET/postgresql/lab/
```

Never commit AWS keys, passwords, connection strings, or real customer data to GitHub. Avoid broad permissions such as unrestricted `s3:*`. Restrict download access and audit usage. Consider cross-account or cross-region copies for stronger DR.

Test by downloading a copy and restoring it in a lab. Successful upload alone does not prove recoverability. In automation, make upload failures visible in logs/alerts and fail the job if upload is required but unsuccessful.
