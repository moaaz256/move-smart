SELECT
    SHAPE_ID AS shape_id,
    TRY_TO_NUMBER(SHAPE_PT_SEQUENCE) AS shape_pt_sequence,
    TRY_TO_DOUBLE(SHAPE_PT_LAT) AS shape_pt_lat,
    TRY_TO_DOUBLE(SHAPE_PT_LON) AS shape_pt_lon

FROM {{ source('gtfs_bronze', 'SHAPES') }}