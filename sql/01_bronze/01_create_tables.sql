
  CREATE OR REPLACE TABLE AGENCY (
  agency_id VARCHAR,
  agency_name VARCHAR,
  agency_url VARCHAR,
  agency_timezone VARCHAR

);

CREATE OR REPLACE TABLE GTFS_DWH.BRONZE.CALENDAR (
  monday VARCHAR,
  tuesday VARCHAR,
  wednesday VARCHAR,
  thursday VARCHAR,
  friday VARCHAR,
  saturday VARCHAR,
  sunday VARCHAR,
  start_date VARCHAR,
  end_date VARCHAR,
  service_id VARCHAR
);

CREATE OR REPLACE TABLE FEED_INFO (
  feed_publisher_name VARCHAR,
  feed_publisher_url VARCHAR,
  feed_start_date VARCHAR,
  feed_end_date VARCHAR,
  feed_version VARCHAR,
  feed_lang VARCHAR
);

CREATE OR REPLACE TABLE ROUTES (
  route_id VARCHAR,
  agency_id VARCHAR,
  route_long_name VARCHAR,
  route_short_name VARCHAR,
  route_type VARCHAR,
  continuous_pickup VARCHAR,
  continuous_drop_off VARCHAR
);

CREATE OR REPLACE TABLE SHAPES (
  shape_id VARCHAR,
  shape_pt_sequence VARCHAR,
  shape_pt_lat VARCHAR,
  shape_pt_lon VARCHAR
);

CREATE OR REPLACE TABLE STOP_TIMES (
  trip_id VARCHAR,
  stop_id VARCHAR,
  stop_sequence VARCHAR,
  arrival_time VARCHAR,
  departure_time VARCHAR

);

CREATE OR REPLACE TABLE STOPS (
  stop_id VARCHAR,
  stop_name VARCHAR,
  stop_lat VARCHAR,
  stop_lon VARCHAR
);

CREATE OR REPLACE TABLE TRANSLATIONS (
  table_name VARCHAR,
  field_name VARCHAR,
  language VARCHAR,
  field_value VARCHAR,
  translation VARCHAR
);

CREATE OR REPLACE TABLE TRIPS (
  route_id VARCHAR,
  service_id VARCHAR,
  trip_headsign VARCHAR,
  direction_id VARCHAR,
  shape_id VARCHAR,
  trip_id VARCHAR
);

CREATE OR REPLACE TABLE FREQUENCIES (
  trip_id VARCHAR,
  start_time VARCHAR,
  end_time VARCHAR,
  headway_secs VARCHAR
);
