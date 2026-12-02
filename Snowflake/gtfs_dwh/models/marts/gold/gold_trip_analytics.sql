
{{ config(
    materialized='table'
) }}

WITH trip_stops AS (

    SELECT
        trip_id,
        COUNT(stop_id) AS total_stops,
        MIN(stop_sequence) AS first_stop_sequence,
        MAX(stop_sequence) AS last_stop_sequence

    FROM {{ ref('fact_stop_times') }}

    GROUP BY trip_id

),

first_last_stops AS (

    SELECT
        f.trip_id,

        MAX(
            CASE
                WHEN f.stop_sequence = ts.first_stop_sequence
                THEN s.stop_name
            END
        ) AS first_stop_name,

        MAX(
            CASE
                WHEN f.stop_sequence = ts.last_stop_sequence
                THEN s.stop_name
            END
        ) AS last_stop_name

    FROM {{ ref('fact_stop_times') }} AS f

    INNER JOIN trip_stops AS ts
        ON f.trip_id = ts.trip_id

    LEFT JOIN {{ ref('dim_stops') }} AS s
        ON f.stop_id = s.stop_id

    GROUP BY f.trip_id

)

SELECT
    t.trip_id,
    t.route_id,
    t.service_id,
    t.trip_headsign,
    t.direction_id,

    COALESCE(ts.total_stops, 0) AS total_stops,
    fl.first_stop_name,
    fl.last_stop_name

FROM {{ ref('dim_trips') }} AS t

LEFT JOIN trip_stops AS ts
    ON t.trip_id = ts.trip_id

LEFT JOIN first_last_stops AS fl
    ON t.trip_id = fl.trip_id
