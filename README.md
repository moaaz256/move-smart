<div align="center">

# Move Smart
### End-to-End Public Transportation Data Engineering Platform

Transforming GTFS transit data into a cloud data warehouse and analytics-ready insights.

[![Snowflake](https://img.shields.io/badge/Snowflake-Cloud%20DWH-29B5E8?logo=snowflake&logoColor=white)](https://www.snowflake.com/)
[![dbt](https://img.shields.io/badge/dbt-Transformations-FF694B?logo=dbt&logoColor=white)](https://www.getdbt.com/)
[![Apache Airflow](https://img.shields.io/badge/Apache%20Airflow-Orchestration-017CEE?logo=apacheairflow&logoColor=white)](https://airflow.apache.org/)
[![Power BI](https://img.shields.io/badge/Power%20BI-Analytics-F2C811?logo=powerbi&logoColor=black)](https://powerbi.microsoft.com/)
[![SQL](https://img.shields.io/badge/SQL-Snowflake%20SQL-4479A1?logo=postgresql&logoColor=white)](https://www.snowflake.com/)

</div>

---

## Overview

**Move Smart** is an end-to-end Data Engineering project built on public transportation data provided in the **GTFS (General Transit Feed Specification)** format.

The platform ingests transit feed files into **Snowflake**, transforms and tests the data with **dbt**, orchestrates the workflow using **Apache Airflow**, and presents the resulting analytics through **Power BI** dashboards.

The project follows the **Medallion Architecture** to separate raw, cleaned, and analytics-ready data.

## Dashboard Preview

The following screenshots show selected pages from the Power BI report.

| Network & Fleet Overview | Route & Trip Analysis |
|:---:|:---:|
| ![Network and fleet overview](powerbi/screenshots/Network%20and%20fleet%20overview.jpeg) | ![Route and trip analysis](powerbi/screenshots/Route%20and%20trip%20analysis.jpeg) |

| Stop & Spatial Analysis | Frequency & Peaks Analysis |
|:---:|:---:|
| ![Stop and spatial analysis](powerbi/screenshots/Stop%20and%20spatial%20analysis.jpeg) | ![Frequency and peaks analysis](powerbi/screenshots/Frequancy%20and%20peaks%20analysis.jpeg) |

## Architecture

```mermaid
flowchart TD
    A["GTFS Source Files"] --> B["Snowflake · BRONZE"]
    B --> C["dbt · SILVER"]
    C --> D["dbt · GOLD"]
    D --> E["Power BI Dashboards"]
    F["Apache Airflow"] -. "Orchestrates ingestion & transformations" .-> B
    F -. "Runs dbt build and tests" .-> C
    F -. "Coordinates model dependencies" .-> D
```

### Medallion layers

| Layer | Purpose | Implementation |
|---|---|---|
| **Bronze** | Preserve source GTFS records in their raw form | Snowflake SQL |
| **Silver** | Clean, standardize, cast, and validate source data | dbt staging and intermediate models |
| **Gold** | Provide dimensional and analytical models for reporting | dbt marts |
| **Analytics** | Explore transit network, routes, stops, trips, and service patterns | Power BI |

## Technology Stack

| Technology | Role in the project |
|---|---|
| **Snowflake** | Cloud data warehouse, storage, stages, file formats, and Bronze ingestion |
| **dbt Core** | SQL transformations, model dependencies, data tests, and documentation |
| **Apache Airflow** | Workflow orchestration, task dependencies, scheduling, and monitoring |
| **Power BI** | Interactive dashboards and business intelligence |
| **SQL** | Data definition, ingestion, transformation, and analytics |
| **Python** | Airflow DAG implementation and workflow logic |
| **GTFS** | Standardized public transportation data format |

## Data & Analytics

The project works with GTFS entities including:

- **Agency** — transit agency information.
- **Routes** — public transportation routes and route types.
- **Trips** — scheduled trips assigned to routes and services.
- **Stops** — stops and stations, including geographic coordinates.
- **Stop Times** — arrival/departure schedule and stop sequence for each trip.
- **Calendar & Frequencies** — service availability and headway-based schedules.
- **Shapes** — geographic paths followed by transit trips.
- **Translations & Feed Info** — localized text and feed metadata.

The warehouse includes staging transformations, analytical dimensions and facts, and Gold models for route, stop, trip, and date analysis.

## Workflow Orchestration

Apache Airflow coordinates the pipeline:

1. Check the Snowflake connection.
2. Validate that required Bronze tables exist and contain data.
3. Build dbt staging models and run their data tests.
4. Build dbt marts and run downstream tests.

The DAG is available at [airflow/dags/gtfs_pipeline.py](airflow/dags/gtfs_pipeline.py). The Airflow deployment files are included under [airflow/](airflow/).

### Airflow execution evidence

![Airflow DAG success](airflow/evidence/airflow_dag_success.png)

## Repository Structure

```text
move-smart/
├── airflow/
│   ├── dags/                  # Pipeline orchestration DAG
│   ├── evidence/              # Execution screenshots and dbt logs
│   ├── config/                # Local, non-versioned configuration
│   ├── Dockerfile
│   ├── docker-compose.yaml
│   └── requirements.txt
├── data/                      # GTFS source files
├── dbt/
│   └── gtfs_dwh/
│       ├── models/
│       │   ├── staging/       # Source-based cleaning and standardization
│       │   ├── intermediate/  # Reusable transformation layer
│       │   └── marts/         # Dimensions, facts, and Gold analytics
│       └── dbt_project.yml
├── docs/
│   ├── architecture.md
│   ├── data_dictionary.md
│   └── project_overview.md
├── powerbi/
│   └── screenshots/           # Dashboard previews
├── snowflake/
│   └── sql/
│       ├── 00_setup/           # Warehouse, database, schemas, stage
│       └── 01_bronze/          # Bronze tables and data loading
├── MoveSmart_Data_Warehouse_Schema.pdf
├── LICENSE
└── README.md
```

## Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/moaaz256/move-smart.git
cd move-smart
```

### 2. Prepare Snowflake

Run the SQL scripts in this order:

1. [Create the Snowflake environment](snowflake/sql/00_setup/01_create_environment.sql).
2. Upload the required GTFS files to the configured Snowflake stage.
3. [Create Bronze tables](snowflake/sql/01_bronze/01_create_tables.sql).
4. [Load the GTFS data](snowflake/sql/01_bronze/02_load_data.sql).

Review the COPY results and investigate any rejected records.

### 3. Run dbt

Configure a local `profiles.yml` for the `gtfs_dwh` profile. Keep credentials outside version control.

```bash
cd dbt/gtfs_dwh
dbt debug
dbt build
dbt docs generate
```

The dbt project expects the Bronze source tables to be available in Snowflake before the models are built.

### 4. Run Airflow

Use the Docker Compose configuration under `airflow/` as the local orchestration environment. Configure the `snowflake_default` Airflow connection and the dbt profile directory before triggering the DAG.

```bash
cd airflow
docker compose up -d
```

The DAG validates the loaded Bronze layer before running dbt. See the execution evidence under `airflow/evidence/`.

### 5. Explore Power BI

Connect Power BI to the Gold models in Snowflake. Dashboard screenshots are available in [powerbi/screenshots/](powerbi/screenshots/).

## Documentation

- [Project overview](docs/project_overview.md)
- [Architecture and data flow](docs/architecture.md)
- [GTFS data dictionary](docs/data_dictionary.md)
- [Warehouse schema (PDF)](MoveSmart_Data_Warehouse_Schema.pdf)

## Project Evidence

The repository includes Airflow execution screenshots and dbt run logs under [airflow/evidence/](airflow/evidence/), along with selected Power BI dashboard screenshots under [powerbi/screenshots/](powerbi/screenshots/).

## Security & Data Notes

- Never commit passwords, access tokens, private keys, populated `profiles.yml` files, or Airflow connection secrets.
- Keep local configuration and generated artifacts out of version control.
- Confirm the GTFS feed's redistribution terms before reusing or sharing the source data.

---

<div align="center">

**Move Smart · Data Engineering Project**

Built with Snowflake, dbt, Apache Airflow, and Power BI.

</div>
