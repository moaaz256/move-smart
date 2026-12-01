
SELECT
    ROUTE_ID AS route_id,
    AGENCY_ID AS agency_id,
    ROUTE_LONG_NAME AS route_long_name,
    ROUTE_SHORT_NAME AS route_short_name,

    TRY_TO_NUMBER(ROUTE_TYPE) AS route_type,

    TRY_TO_NUMBER(CONTINUOUS_PICKUP) AS continuous_pickup,
    TRY_TO_NUMBER(CONTINUOUS_DROP_OFF) AS continuous_drop_off

FROM {{ source('gtfs_bronze', 'ROUTES') }}
