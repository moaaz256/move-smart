SELECT
    STOP_ID   AS stop_id,
    STOP_NAME AS stop_name,
    TRY_TO_DOUBLE(STOP_LAT) AS stop_lat,
    TRY_TO_DOUBLE(STOP_LON) AS stop_lon

FROM {{ source('gtfs_bronze', 'STOPS') }}