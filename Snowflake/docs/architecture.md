# Architecture

## Overview

Move Smart follows the Medallion Architecture. Data moves through three logical layers in Snowflake:

```text
GTFS files
   |
   v
Snowflake internal stage
   |
   v
BRONZE  -> raw ingested records
   |
   v
SILVER  -> cleaned, standardized, typed records
   |
   v
GOLD    -> business-ready analytical models
```

## Source

The source consists of GTFS text files. Common files include:

- `agency.txt`
- `stops.txt`
- `routes.txt`
- `trips.txt`
- `stop_times.txt`
- `calendar.txt` and/or `calendar_dates.txt`
- `shapes.txt`
- `frequencies.txt`
- `translations.txt`

The exact set of files depends on the supplied feed. Optional files should not be assumed to exist.

## Bronze layer

**Purpose:** preserve source data with minimal transformation.

Recommended practices:
- Load source files into dedicated raw tables.
- Initially retain source fields as VARCHAR where practical, so ingestion is not blocked by type conversion.
- Keep source column names recognizable.
- Record load outcomes and investigate rejected rows.
- Avoid destructive cleaning in this layer.

## Silver layer

**Purpose:** create reliable, standardized datasets.

Typical operations may include:
- Casting dates, times, numeric values, and identifiers to suitable types.
- Trimming whitespace and normalizing empty values.
- Handling duplicates using documented business keys.
- Validating required fields and relationships.
- Applying GTFS-specific rules only after checking the feed and specification.

Do not assume every table uses the same deduplication key. Define keys per entity and preserve source lineage where useful.

## Gold layer

**Purpose:** provide models that answer agreed analytical questions.

Potential subject areas include route and stop analysis, trip schedules, service availability, and transit network coverage. Final Gold tables should be designed from explicit questions and verified source fields rather than created as generic placeholders.

## Snowflake objects

The planned naming convention is:

- Warehouse: `GTFS_WH`
- Database: `GTFS_DWH`
- Schemas: `BRONZE`, `SILVER`, `GOLD`
- Stage and file format: documented in the setup SQL scripts.

If the actual Snowflake object names differ, update this document to match the environment.

## Operational flow

1. Create or verify the warehouse, database, schemas, file format, and stage.
2. Upload the GTFS files to the stage.
3. Create Bronze tables matching the source files.
4. Load files and inspect COPY results.
5. Build Silver transformations and run validation checks.
6. Define analytical requirements and build Gold models.
7. Document the outputs and refresh process.
