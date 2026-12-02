
SELECT
    AGENCY_ID       AS agency_id,
    AGENCY_NAME     AS agency_name,
    AGENCY_URL      AS agency_url,
    AGENCY_TIMEZONE AS agency_timezone

FROM {{ source('gtfs_bronze', 'AGENCY') }}
