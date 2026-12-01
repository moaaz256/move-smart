SELECT
    SERVICE_ID AS service_id,

    TRY_TO_NUMBER(MONDAY) AS monday,
    TRY_TO_NUMBER(TUESDAY) AS tuesday,
    TRY_TO_NUMBER(WEDNESDAY) AS wednesday,
    TRY_TO_NUMBER(THURSDAY) AS thursday,
    TRY_TO_NUMBER(FRIDAY) AS friday,
    TRY_TO_NUMBER(SATURDAY) AS saturday,
    TRY_TO_NUMBER(SUNDAY) AS sunday,

    TRY_TO_DATE(START_DATE, 'YYYYMMDD') AS start_date,
    TRY_TO_DATE(END_DATE, 'YYYYMMDD') AS end_date

FROM {{ source('gtfs_bronze', 'CALENDAR') }}