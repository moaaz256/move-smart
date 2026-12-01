# 02 — Silver Layer

The Silver layer will contain cleaned and standardized GTFS data.

Before implementing transformations:

- Inspect the actual Bronze table definitions and source values.
- Define suitable Snowflake data types for each field.
- Decide how blank strings and NULL values should be handled.
- Define entity-specific keys and duplicate rules.
- Validate references between routes, trips, stops, and service records.
- Preserve useful source lineage where appropriate.

Add one SQL script per logical transformation or related group of tables. Document assumptions and validation results alongside the SQL.
