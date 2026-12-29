# SQL Database Testing

QA-focused SQL Server validation using a fictional sales database and synthetic records. Compatible with SQL Server 2014 syntax; execution on that version is not yet verified.

## Safety
Use an isolated local or disposable SQL Server instance only. Never run these scripts against production. Setup creates a dedicated database and refuses to recreate an existing database. No real customer data is used.

## Run order
1. Enable SQLCMD Mode in SSMS, review and run `database/01-create-database.sql` on the isolated instance. Stop on any error; do not continue setup against an existing database.
2. Run `database/02-seed-data.sql` once.
3. Run `tests/01-data-validation.sql` and `tests/02-business-rules.sql`.
4. Compare results with `docs/test-cases.md`.

Execution is pending. No SQL Server test results are claimed.
