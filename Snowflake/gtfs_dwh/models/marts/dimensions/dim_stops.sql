
{{ config(
    materialized='table'
) }}

SELECT
    stop_id,
    stop_name,
    stop_lat,
    stop_lon

FROM {{ ref('stg_stops') }}
