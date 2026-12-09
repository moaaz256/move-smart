# Move Smart — Data Dictionary

This document summarizes the GTFS source entities used by the Move Smart warehouse. Refer to the actual feed headers when adapting the pipeline to a different GTFS provider.

## GTFS source files

| Source file | Description | Typical key / relationship |
|---|---|---|
| `agency.txt` | Transit agency information | `agency_id` (may be omitted for a single-agency feed) |
| `routes.txt` | Transit routes and route types | `route_id` |
| `trips.txt` | Trips assigned to routes and services | `trip_id`, `route_id`, `service_id` |
| `stops.txt` | Stops and stations, including coordinates | `stop_id` |
| `stop_times.txt` | Stop sequence and scheduled arrival/departure times | `trip_id` + `stop_sequence` |
| `calendar.txt` | Weekly service patterns and date range | `service_id` |
| `frequencies.txt` | Headway-based service intervals | `trip_id` + `start_time` |
| `shapes.txt` | Geographic points describing trip paths | `shape_id` + point sequence |
| `translations.txt` | Localized text values | Depends on table and record identifiers |
| `feed_info.txt` | Feed publisher, language, and version metadata | Feed-level metadata |

## Warehouse layers

| Layer | Expected content | Main responsibility |
|---|---|---|
| Bronze | Raw source records | Snowflake ingestion |
| Silver | Cleaned and typed source models | dbt staging |
| Gold | Analytical dimensions, facts, and aggregations | dbt marts |
| BI | Reports and visual analysis | Power BI |

## Analytical model groups

- **Dimensions:** route, stop, and trip descriptive entities.
- **Fact:** stop-time records connecting trips and stops with scheduled sequence information.
- **Gold analytics:** route-level, stop-level, trip-level, and date-oriented analysis.

## Data considerations

- GTFS files may contain optional fields and feed-specific variations.
- Identifiers are commonly text values and should not be converted to numbers without a clear reason.
- GTFS time values can exceed `24:00:00`; they should not be treated as ordinary time-of-day values without preserving service-day semantics.
- Geographic coordinates should be checked for valid latitude and longitude ranges.
- Calendar exceptions may be supplied in `calendar_dates.txt`; include and model that file when it is part of the source feed.
