SELECT
    TABLE_NAME AS table_name,
    FIELD_NAME AS field_name,
    LANGUAGE AS language,
    FIELD_VALUE AS field_value,
    TRANSLATION AS translation

FROM {{ source('gtfs_bronze', 'TRANSLATIONS') }}