SELECT
    TRIP_ID       AS trip_id,
    ROUTE_ID      AS route_id,
    SERVICE_ID    AS service_id,
    TRIP_HEADSIGN AS trip_headsign,
    TRY_TO_NUMBER(DIRECTION_ID) AS direction_id,
    SHAPE_ID      AS shape_id

FROM {{ source('gtfs_bronze', 'TRIPS') }}
