{{ config(materialized='table') }}

SELECT s.stop_id, s.stop_name, s.stop_lat, s.stop_lon,
       COUNT(DISTINCT f.trip_id) AS total_trips_serving_stop,
       COUNT(f.stop_id) AS total_stop_time_records
FROM {{ ref('dim_stops') }} s
LEFT JOIN {{ ref('fact_stop_times') }} f ON s.stop_id = f.stop_id
GROUP BY s.stop_id, s.stop_name, s.stop_lat, s.stop_lon
