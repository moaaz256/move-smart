SELECT
    TRIP_ID AS trip_id,
    STOP_ID AS stop_id,
    TRY_TO_NUMBER(STOP_SEQUENCE) AS stop_sequence,
    ARRIVAL_TIME AS arrival_time,
    DEPARTURE_TIME AS departure_time

FROM {{ source('gtfs_bronze', 'STOP_TIMES') }}