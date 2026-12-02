# dbt — GTFS Data Warehouse

This dbt project transforms raw GTFS tables in Snowflake into clean, tested, analytics-ready models.

## Model layers
- models/staging/gtfs/ — source declarations and staging models over Bronze.
- models/intermediate/ — reusable business logic and intermediate transformations.
- models/marts/dimensions/ — analytical dimensions.
- models/marts/facts/ — analytical fact tables.

dbt owns Silver and Gold transformations. Snowflake SQL scripts are reserved for environment setup and Bronze ingestion.

## Running dbt
Configure a local profiles.yml for the gtfs_dwh profile, or configure the equivalent connection in dbt Cloud. Never commit credentials.

From this directory, run:
    
    dbt debug
    dbt build

The Snowflake source tables must exist and be loaded before building models. Review source definitions and model SQL against the actual Bronze schemas before running.
