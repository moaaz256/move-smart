# 04 — Data Quality Checks

Store SQL queries that verify the completeness, validity, and consistency of the warehouse data.

Possible checks include:

- Source-to-Bronze row-count reconciliation.
- Required-field NULL checks.
- Duplicate checks using documented entity keys.
- Orphan relationship checks (for example, trips referencing missing routes).
- Valid date and numeric value checks.
- Stop-time sequence and trip consistency checks.
- Gold model reconciliation against Silver sources.

Record the expected result for each check. A query returning zero rows is meaningful only when the check's logic and expected outcome are documented.
