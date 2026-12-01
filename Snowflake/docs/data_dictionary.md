# Data Dictionary

This document is a starting point for documenting the GTFS source and the warehouse tables. Confirm the actual columns against the supplied feed before implementing SQL transformations.

## Common GTFS entities

| Source file | Purpose | Typical key / relationship |
|---|---|---|
| `agency.txt` | Transit agency information | `agency_id` (may be omitted in a single-agency feed) |
| `stops.txt` | Stops and stations | `stop_id` |
| `routes.txt` | Transit routes | `route_id` |
| `trips.txt` | Trips assigned to routes and service | `trip_id`; references route and service |
| `stop_times.txt` | Arrival/departure times at stops | `trip_id` plus stop sequence |
| `calendar.txt` | Weekly service patterns and date range | `service_id` |
| `calendar_dates.txt` | Service exceptions for specific dates | `service_id` plus date |
| `shapes.txt` | Geographic path points | `shape_id` plus point sequence |
| `frequencies.txt` | Headway-based service intervals | `trip_id` plus start time |
| `translations.txt` | Translated text values | Depends on table and record identifiers |

## Warehouse layers

| Layer | Expected content | Main responsibility |
|---|---|---|
| Bronze | Raw source records | Faithful ingestion |
| Silver | Cleaned and typed records | Consistency and validation |
| Gold | Analytical models | Query-friendly business outputs |

## Column-level documentation template

For each implemented table, record:

| Column | Data type | Description | Nullable? | Rules / notes |
|---|---|---|---|---|
| Add actual column | Add Snowflake type | Explain its meaning | Yes / No | Add constraints or transformation logic |

## Important notes

- GTFS files can have optional fields and feed-specific differences.
- Some identifiers are text identifiers; do not automatically convert them to numbers.
- GTFS time values can exceed `24:00:00`; do not treat them as ordinary clock times without a suitable transformation.
- Document the actual source header, target type, null handling, and transformation rule for every Silver column.
