# Move Smart — Architecture

## End-to-end data flow

```mermaid
flowchart TD
    A["GTFS Source Files"] --> B["Snowflake BRONZE"]
    B --> C["dbt SILVER"]
    C --> D["dbt GOLD"]
    D --> E["Power BI"]
    F["Apache Airflow"] -.-> B
    F -.-> C
    F -.-> D
```

Airflow coordinates the Snowflake validation and dbt execution sequence. Power BI consumes the analytical models in the Gold layer.

## Component responsibilities

### Snowflake
- Hosts the `GTFS_DWH` database and the `BRONZE`, `SILVER`, and `GOLD` schemas.
- Provides the warehouse, file format, and stage used by the ingestion process.
- Stores raw GTFS records in Bronze.

### dbt
- Declares the Snowflake Bronze tables as sources.
- Builds staging models for cleaning and standardization.
- Builds analytical dimensions, fact tables, and Gold analytics models.
- Runs data quality tests and manages model dependencies.
- Uses Silver and Gold as the transformation output layers.

### Apache Airflow
- Checks the Snowflake connection.
- Validates the presence and non-empty state of required Bronze tables.
- Runs dbt staging and mart builds in dependency order.
- Exposes task-level execution status and logs.

The DAG expects the GTFS source files to have been uploaded to the Snowflake stage and loaded into Bronze before dbt runs. Configure the Airflow Snowflake connection and dbt profile outside the repository.

### Power BI
Connects to the validated Gold models and presents route, stop, trip, service frequency, and network analysis. Selected report screenshots are stored under `powerbi/screenshots/`.

## Medallion layers

| Layer | Purpose | Main implementation |
|---|---|---|
| Bronze | Preserve raw source records | Snowflake SQL |
| Silver | Clean, type, standardize, and validate source data | dbt staging models |
| Gold | Provide analytics-ready facts, dimensions, and aggregated models | dbt marts |
| BI | Present business-facing insights | Power BI |

## Execution prerequisites

1. Create the Snowflake warehouse, database, schemas, file format, and stage.
2. Upload the required GTFS files to the configured stage.
3. Create and load the Bronze tables.
4. Configure dbt connectivity using a local profile or dbt Cloud.
5. Configure the Airflow `snowflake_default` connection and dbt runtime.
6. Trigger the DAG and review task logs and dbt test results.
7. Connect Power BI to the Gold models.

GTFS optional files must not be assumed to exist. GTFS time values may exceed 24:00:00, and identifiers should generally remain strings unless documented otherwise.
