# 01 — Bronze Layer

The Bronze layer stores data loaded from the original GTFS files with minimal transformation.

## Responsibilities

- Create one raw table for each supplied source file.
- Keep source field names recognizable.
- Use VARCHAR columns initially where appropriate to preserve source values.
- Load staged files with `COPY INTO`.
- Review COPY command results, row counts, and rejected records.

## Suggested implementation order

1. Confirm the actual files and their header rows.
2. Create the corresponding Bronze tables.
3. Upload the files to the Snowflake stage.
4. Load each file into its matching table.
5. Record the number of rows loaded and any errors.

Do not use `ON_ERROR = 'CONTINUE'` as a substitute for reviewing load errors. Investigate rejected records and document any accepted exceptions.
