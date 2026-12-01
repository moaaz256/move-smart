# Snowflake — GTFS Data Warehouse

This folder contains the Snowflake implementation and supporting documentation for Move Smart.

## Contents

- `docs/` — project overview, architecture, and data dictionary.
- `data/` — guidance for local GTFS source files.
- `sql/` — setup, Bronze ingestion, Silver transformations, Gold models, and quality checks.
- `analysis/` — exploratory analysis.
- `reports/` — project reports and presentation material.

## Implementation status

The Snowflake environment and Bronze ingestion are being developed. Silver, Gold, and quality-check work should be marked complete only after the SQL is implemented and validated.

Start with [SQL setup](sql/00_setup/README.md), then follow the [Bronze ingestion guide](sql/01_bronze/README.md).
