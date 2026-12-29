# Database test cases

All cases are designed for the supplied synthetic seed data. Status: Not run.

| ID | Check | Expected |
|---|---|---|
| DB-001 | Customer count | 2 |
| DB-002 | Missing or blank email | 0 |
| DB-003 | Duplicate email | 0 |
| DB-004 | Orphan orders | 0 |
| DB-005 | Invalid line quantity or price | 0 |
| DB-006 | Order total mismatch | 0 |
| DB-007 | Overpayment | 0 |
| DB-008 | Fully paid order | 250.00 paid |
| DB-009 | Partial payment | 60.00 outstanding |
