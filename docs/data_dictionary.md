# Move Smart — Data Dictionary

Confirm actual source headers against the supplied feed before implementing transformations.

| Source file | Purpose | Typical key / relationship |
|---|---|---|
| agency.txt | Transit agency information | agency_id (may be omitted in a single-agency feed) |
| stops.txt | Stops and stations | stop_id |
| routes.txt | Transit routes | route_id |
| trips.txt | Trips assigned to routes and service | trip_id |
| stop_times.txt | Arrival/departure times at stops | trip_id plus stop sequence |
| calendar.txt | Weekly service patterns and date range | service_id |
| calendar_dates.txt | Service exceptions | service_id plus date |
| shapes.txt | Geographic path points | shape_id plus point sequence |
| frequencies.txt | Headway-based service intervals | trip_id plus start time |
| translations.txt | Translated text values | Depends on table and record identifiers |
| feed_info.txt | Feed publisher and version metadata | Feed-level metadata |

## Warehouse layers
| Layer | Expected content | Main responsibility |
|---|---|---|
| Bronze | Raw source records | Snowflake ingestion |
| Silver | Cleaned and typed records | dbt staging/intermediate |
| Gold | Analytical dimensions and facts | dbt marts consumed by Power BI |

## Column-level documentation template
| Column | Data type | Description | Nullable? | Rules / notes |
|---|---|---|---|---|
| Add actual column | Add warehouse type | Explain its meaning | Yes / No | Add constraints or transformation logic |

GTFS files can have optional fields and feed-specific differences. Identifiers are often text identifiers. GTFS time values can exceed 24:00:00. Document source headers, target types, null handling, and transformation rules for every transformed column.
