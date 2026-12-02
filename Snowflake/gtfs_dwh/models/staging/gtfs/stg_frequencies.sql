SELECT
    TRIP_ID AS trip_id,
    START_TIME AS start_time,
    END_TIME AS end_time,
    TRY_TO_NUMBER(HEADWAY_SECS) AS headway_secs

FROM {{ source('gtfs_bronze', 'FREQUENCIES') }}