WITH generated_dates AS (
    SELECT
        c.service_id,
        DATEADD(
            DAY,
            f.value::INTEGER,
            c.start_date
        )::DATE AS service_date,
        CASE DAYOFWEEKISO(
            DATEADD(DAY, f.value::INTEGER, c.start_date)::DATE
        )
            WHEN 1 THEN c.monday
            WHEN 2 THEN c.tuesday
            WHEN 3 THEN c.wednesday
            WHEN 4 THEN c.thursday
            WHEN 5 THEN c.friday
            WHEN 6 THEN c.saturday
            WHEN 7 THEN c.sunday
        END AS active_day
    FROM {{ ref('stg_calendar') }} c,
    LATERAL FLATTEN(
        INPUT => ARRAY_GENERATE_RANGE(
            0,
            DATEDIFF(DAY, c.start_date, c.end_date) + 1
        )
    ) f
),

active_services AS (
    SELECT
        service_id,
        service_date
    FROM generated_dates
    WHERE active_day = 1
),

daily_trips AS (
    SELECT
        a.service_date,
        t.route_id,
        COUNT(DISTINCT t.trip_id) AS trip_count
    FROM active_services a
    INNER JOIN {{ ref('stg_trips') }} t
        ON a.service_id = t.service_id
    GROUP BY
        a.service_date,
        t.route_id
)

SELECT
    service_date,
    DAYNAME(service_date) AS day_name,
    DAYOFWEEKISO(service_date) AS day_number,
    MONTH(service_date) AS month_number,
    MONTHNAME(service_date) AS month_name,
    YEAR(service_date) AS year,
    route_id,
    trip_count
FROM daily_trips