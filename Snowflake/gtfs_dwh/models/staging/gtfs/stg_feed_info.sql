SELECT
    FEED_PUBLISHER_NAME AS feed_publisher_name,
    FEED_PUBLISHER_URL AS feed_publisher_url,
    TRY_TO_DATE(FEED_START_DATE, 'YYYYMMDD') AS feed_start_date,
    TRY_TO_DATE(FEED_END_DATE, 'YYYYMMDD') AS feed_end_date,
    FEED_VERSION AS feed_version,
    FEED_LANG AS feed_lang

FROM {{ source('gtfs_bronze', 'FEED_INFO') }}