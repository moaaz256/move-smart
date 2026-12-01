# SQL Implementation

SQL scripts are organized by the warehouse lifecycle:

1. `00_setup/` — Snowflake resources and configuration.
2. `01_bronze/` — raw table creation and ingestion.
3. `02_silver/` — cleaning, typing, and standardization.
4. `03_gold/` — analytical models.
5. `04_quality_checks/` — validation and reconciliation queries.

Run scripts in order where dependencies require it. Review object names and the active Snowflake role/database/schema before execution.

Do not store passwords, tokens, private keys, or other secrets in SQL files.
