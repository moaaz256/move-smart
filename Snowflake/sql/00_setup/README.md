# 00 — Snowflake Setup

This folder contains scripts for preparing the Snowflake environment.

Planned scripts:

- Create or configure the `GTFS_WH` warehouse.
- Create the `GTFS_DWH` database.
- Create the `BRONZE`, `SILVER`, and `GOLD` schemas.
- Define the GTFS CSV file format.
- Create the named stage used to upload and load source files.

Check whether each object already exists before creating or replacing it. Avoid replacing a stage that may already contain uploaded files.

Never commit credentials. Use Snowflake's secure connection and credential-management options.
