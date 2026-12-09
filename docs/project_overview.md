# Move Smart — Project Overview

Move Smart is an end-to-end Data Engineering project that transforms public transportation data in the GTFS (General Transit Feed Specification) format into analytics-ready warehouse models and Power BI dashboards.

## Project goals

1. Load GTFS source files into Snowflake Bronze.
2. Clean and standardize source records with dbt.
3. Build Silver and Gold models following Medallion Architecture.
4. Apply data quality tests to key fields and relationships.
5. Orchestrate the workflow with Apache Airflow.
6. Present transit-network and service analytics in Power BI.

## Technology stack

| Technology | Responsibility |
|---|---|
| Snowflake | Cloud data warehouse, Bronze storage, staging area, and SQL ingestion |
| dbt | SQL transformations, Silver/Gold models, data tests, and documentation |
| Apache Airflow | Workflow orchestration, task dependencies, scheduling, and monitoring |
| Power BI | Interactive reports and dashboards |
| SQL / Python | Data definition, transformations, and orchestration logic |
| GTFS | Public transportation source data format |

## Main deliverables

- Snowflake environment and Bronze ingestion scripts.
- dbt source definitions, staging models, dimensional models, fact model, Gold analytics models, and data tests.
- Airflow DAG and Docker-based local environment.
- Power BI dashboard screenshots.
- Architecture, data dictionary, and warehouse schema documentation.

See the root [README](../README.md) for the architecture diagram, screenshots, setup instructions, and repository navigation.

## Data handling

The supplied GTFS files are stored in `data/`. GTFS feeds can have optional fields and feed-specific differences; source headers and transformation assumptions should be reviewed when adapting the project to another feed. Confirm redistribution rights before sharing feed data.

Never commit credentials, private keys, populated dbt profiles, or Airflow connection secrets.
