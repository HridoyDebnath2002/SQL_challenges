# SQL Database Testing

QA-focused SQL Server validation using a fictional sales database and synthetic records. Compatible with SQL Server 2014 syntax; execution on that version is not yet verified.

## Safety
Use an isolated local or disposable SQL Server instance only. Never run these scripts against production. Setup creates a dedicated database and refuses to recreate an existing database. No real customer data is used.

## Run order
1. Enable SQLCMD Mode in SSMS, review and run `database/01-create-database.sql` on the isolated instance. Stop on any error; do not continue setup against an existing database.
2. Run `database/02-seed-data.sql` once.
3. Run `database/03-inventory.sql`.
4. Run all scripts in `tests/` in numeric order using SQLCMD mode.
5. Compare results with `docs/test-cases.md`.

Execution is pending. No SQL Server test results are claimed.

## Automated execution
GitHub Actions starts a disposable SQL Server 2022 Developer container without publishing a database port, runs 24 checks and uploads the SQL output. The container is removed afterward. SQL Server 2014 runtime compatibility remains unverified. The CI password is disposable and must never be reused.
