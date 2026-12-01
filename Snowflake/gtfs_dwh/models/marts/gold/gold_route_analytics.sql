
{{ config(
    materialized='table'
) }}

WITH trip_level AS (

    SELECT
        t.route_id,
        t.trip_id,
        COUNT(f.stop_id) AS stop_count

    FROM {{ ref('dim_trips') }} AS t

    LEFT JOIN {{ ref('fact_stop_times') }} AS f
        ON t.trip_id = f.trip_id

    GROUP BY
        t.route_id,
        t.trip_id

),

route_summary AS (

    SELECT
        route_id,
        COUNT(trip_id) AS total_trips,
        SUM(stop_count) AS total_stop_time_records,
        AVG(stop_count) AS avg_stops_per_trip

    FROM trip_level

    GROUP BY route_id

),

route_stops AS (

    SELECT
        t.route_id,
        COUNT(DISTINCT f.stop_id) AS unique_stops_served

    FROM {{ ref('dim_trips') }} AS t

    INNER JOIN {{ ref('fact_stop_times') }} AS f
        ON t.trip_id = f.trip_id

    GROUP BY t.route_id

)

SELECT
    r.route_id,
    r.route_short_name,
    r.route_long_name,
    r.route_type,

    COALESCE(s.total_trips, 0) AS total_trips,
    COALESCE(rs.unique_stops_served, 0) AS unique_stops_served,
    COALESCE(s.total_stop_time_records, 0) AS total_stop_time_records,
    COALESCE(s.avg_stops_per_trip, 0) AS avg_stops_per_trip

FROM {{ ref('dim_routes') }} AS r

LEFT JOIN route_summary AS s
    ON r.route_id = s.route_id

LEFT JOIN route_stops AS rs
    ON r.route_id = rs.route_id
