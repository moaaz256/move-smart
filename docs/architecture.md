# Move Smart — Architecture

## End-to-end flow
    GTFS source files
           |
           v
    Snowflake BRONZE (raw tables)
           |
           v
    dbt SILVER (cleaned and standardized)
           |
           v
    dbt GOLD (analytics-ready models)
           |
           v
    Power BI reports and dashboards

Apache Airflow orchestrates Snowflake setup/load followed by dbt build.

## Component responsibilities
### Snowflake
- Hosts GTFS_DWH and BRONZE, SILVER, and GOLD schemas.
- Stores raw GTFS records in Bronze and provides the warehouse, file format, and stage.

### dbt
- Defines Bronze sources.
- Builds staging models and applies cleaning and standardization.
- Organizes transformations into staging, intermediate, and marts.
- Runs model and data quality tests.
- Owns SQL transformations for Silver and Gold; these are not duplicated as standalone Snowflake scripts.

### Apache Airflow
- Defines task dependencies and execution order.
- Runs Snowflake SQL scripts and the dbt build command.
- Provides scheduling, retries, and task-level monitoring.
- Requires configured Airflow connections and a working dbt runtime.
- The initial DAG expects source files to have already been uploaded to the Snowflake stage. Stage upload automation can be added later.

### Power BI
Connects to validated Gold models and presents agreed KPIs and transit-network analysis. Reports, screenshots, and KPI documentation live under powerbi/.

## Medallion layers
| Layer | Purpose | Main implementation |
|---|---|---|
| Bronze | Preserve raw source records | Snowflake SQL |
| Silver | Clean, type, standardize, validate | dbt staging/intermediate |
| Gold | Analytics-ready facts and dimensions | dbt marts |

## Operational prerequisites
1. Create or verify the Snowflake warehouse, database, schemas, file format, and stage.
2. Upload GTFS files to the stage referenced by the SQL scripts.
3. Ensure Bronze tables exist and load the source files.
4. Configure the dbt Snowflake profile without committing credentials.
5. Configure the Airflow Snowflake connection and install required providers.
6. Run the DAG and verify tasks, dbt tests, and Gold outputs.
7. Connect Power BI to validated Gold models.

GTFS optional files must not be assumed to exist. GTFS time values may exceed 24:00:00, and identifiers should generally remain strings unless documented otherwise.
