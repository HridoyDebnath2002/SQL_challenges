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
| DB-010 | Inventory count | 2 |
| DB-011 | Missing inventory | 0 |
| DB-012 | Negative stock | 0 |
| DB-013 | Outstanding procedure | 60 |
| DB-014 | Unknown order procedure | No rows |
| DB-015 | Transaction update | Stock decreases by one |
| DB-016 | Rollback | Original stock restored |
| DB-017 | Negative stock constraint | Rejected |
| DB-018 | Duplicate email | Rejected |
| DB-019 | Orphan order | Rejected |
| DB-020 | Zero quantity | Rejected |
| DB-021 | Sales total | 350 |
| DB-022 | Collection total | 290 |
| DB-023 | Outstanding total | 60 |
| DB-024 | Empty orders | 0 |
