
{{ config(
    materialized='table'
) }}

SELECT
    trip_id,
    stop_id,
    stop_sequence,
    arrival_time,
    departure_time

FROM {{ ref('stg_stop_times') }}
