
{{ config(
    materialized='table'
) }}

SELECT
    trip_id,
    route_id,
    service_id,
    trip_headsign,
    direction_id,
    shape_id

FROM {{ ref('stg_trips') }}
