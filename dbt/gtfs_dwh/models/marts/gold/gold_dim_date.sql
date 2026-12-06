
WITH date_range AS (
    SELECT
        MIN(start_date) AS min_date,
        MAX(end_date) AS max_date
    FROM {{ ref('stg_calendar') }}
),

generated_dates AS (
    SELECT
        DATEADD(
            DAY,
            f.value::INTEGER,
            d.min_date
        )::DATE AS full_date
    FROM date_range d,
    LATERAL FLATTEN(
        INPUT => ARRAY_GENERATE_RANGE(
            0,
            DATEDIFF(DAY, d.min_date, d.max_date) + 1
        )
    ) f
)

SELECT
    full_date,

    DAY(full_date) AS day_of_month,
    DAYNAME(full_date) AS day_name,
    DAYOFWEEKISO(full_date) AS day_of_week,

    WEEKISO(full_date) AS week_number,

    MONTH(full_date) AS month_number,
    MONTHNAME(full_date) AS month_name,

    QUARTER(full_date) AS quarter_number,

    YEAR(full_date) AS year,

    TO_CHAR(full_date, 'YYYY-MM') AS month_year,

    YEAR(full_date) * 100 + MONTH(full_date)
        AS year_month_sort,

    CASE
        WHEN DAYOFWEEKISO(full_date) IN (5, 6)
        THEN TRUE
        ELSE FALSE
    END AS is_weekend

FROM generated_dates
