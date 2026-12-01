
{{ config(
    materialized='table'
) }}

SELECT
    route_id,
    agency_id,
    route_short_name,
    route_long_name,
    route_type,
    continuous_pickup,
    continuous_drop_off

FROM {{ ref('stg_routes') }}
