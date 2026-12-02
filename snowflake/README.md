# Snowflake — GTFS Data Warehouse

This directory contains Snowflake environment setup and raw Bronze ingestion SQL.

- sql/00_setup/ — warehouse, database, schemas, file format, and stage.
- sql/01_bronze/ — Bronze table definitions and source loading.
- ../data/ — supplied GTFS source files.
- ../docs/architecture.md — end-to-end architecture.

## Execution order
1. Run sql/00_setup/01_create_environment.sql.
2. Upload required GTFS files to the Snowflake stage created by the setup script.
3. Run sql/01_bronze/01_create_tables.sql.
4. Run sql/01_bronze/02_load_data.sql.
5. Review every COPY result and investigate rejected rows.

Silver and Gold transformations are managed in dbt/gtfs_dwh/, not duplicated here. Do not store credentials in SQL files or this repository.
