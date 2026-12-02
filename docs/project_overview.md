# Move Smart — Project Overview

Move Smart is an end-to-end data engineering project that transforms public transportation data in the GTFS (General Transit Feed Specification) format into analytics-ready datasets and Power BI reports.

## Objectives
1. Ingest GTFS source files into Snowflake Bronze.
2. Clean and standardize data with dbt.
3. Build Silver and Gold models using Medallion Architecture.
4. Add data quality tests and documentation.
5. Orchestrate execution, dependencies, retries, and scheduling with Apache Airflow.
6. Build Power BI dashboards on validated Gold models.

## Technology stack
| Technology | Responsibility |
|---|---|
| Snowflake | Cloud data warehouse and Bronze storage |
| dbt | SQL transformations, Silver/Gold models, tests, documentation |
| Apache Airflow | Workflow orchestration, scheduling, dependencies, monitoring |
| Power BI | Business intelligence reports and dashboards |
| SQL / Python | Data definition, transformations, orchestration code |
| GTFS | Public transportation source data format |

The repository contains initial Snowflake setup and Bronze SQL, a dbt starter project, and an Airflow DAG scaffold. Treat a component as implemented only after its code has been executed and validated.

GTFS source files are kept in data/. Confirm redistribution rights before sharing feed data. Never commit passwords, private keys, Airflow connection secrets, or local dbt profiles.
