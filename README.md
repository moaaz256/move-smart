# Move Smart

Move Smart is an end-to-end data engineering project built around public transportation data in the GTFS (General Transit Feed Specification) format.

The project uses a Snowflake data warehouse, dbt transformations, Apache Airflow orchestration, and Power BI analytics.

## Architecture

    GTFS source files
          |
          v
    Snowflake BRONZE
          |
          v
    dbt SILVER -> dbt GOLD
          |
          v
    Power BI dashboards

Apache Airflow orchestrates Snowflake ingestion and dbt execution.

## Technology stack

| Tool | Role |
|---|---|
| Snowflake | Data warehouse and raw Bronze layer |
| dbt | Data cleaning, transformations, tests, Silver/Gold models |
| Apache Airflow | Scheduling, orchestration, dependencies, retries, monitoring |
| Power BI | Dashboards and business analytics |
| SQL / Python | Data processing and workflow code |
| GTFS | Public transportation source format |

## Repository structure

    move-smart/
    ├── README.md
    ├── docs/                  # Project overview, architecture, data dictionary
    ├── data/                  # GTFS source files
    ├── snowflake/             # Snowflake setup and Bronze SQL
    ├── dbt/gtfs_dwh/          # dbt models, tests, and project config
    ├── airflow/               # Airflow DAGs, config guidance, dependencies
    └── powerbi/               # Reports, screenshots, KPI documentation

## Quick navigation
- [Project overview](docs/project_overview.md)
- [Architecture](docs/architecture.md)
- [Data dictionary](docs/data_dictionary.md)
- [Snowflake implementation](snowflake/README.md)
- [dbt project](dbt/gtfs_dwh/README.md)
- [Airflow orchestration](airflow/README.md)
- [Power BI layer](powerbi/README.md)
- [Warehouse schema PDF](MoveSmart_Data_Warehouse_Schema.pdf)

## Current implementation status

The repository includes Snowflake setup and Bronze ingestion scripts, an initial dbt staging model and source configuration, and an Airflow DAG scaffold. Silver/Gold models, full data quality coverage, automated stage upload, and Power BI reports remain work in progress until implemented and validated.

## Security and data handling
- Never commit passwords, tokens, private keys, populated profiles.yml, or Airflow connection secrets.
- Check the GTFS feed redistribution terms before sharing source data.
- Keep generated dbt artifacts and local environment files out of version control.
