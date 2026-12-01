# Move Smart — GTFS Data Warehouse on Snowflake

Move Smart is a data engineering project that builds an analytical data warehouse from **GTFS (General Transit Feed Specification)** public transportation data.

The project uses **Snowflake** and the **Medallion Architecture** to organize raw transit data into Bronze, Silver, and Gold layers.

> **Project status:** In progress. This repository documents the project structure and implementation as the pipeline is developed.

## Project goals

- Ingest GTFS text files into Snowflake.
- Preserve source data in a raw Bronze layer.
- Clean, standardize, and validate data in the Silver layer.
- Prepare analytical models in the Gold layer.
- Document the architecture, transformations, and data quality checks.

## Architecture

```text
GTFS source files (.txt)
        |
        v
  Snowflake Stage
        |
        v
   BRONZE layer
 (raw source tables)
        |
        v
   SILVER layer
(cleaned and typed data)
        |
        v
    GOLD layer
(analytics-ready models)
```

See [architecture documentation](docs/architecture.md) for details.

## Repository structure

```text
move-smart/
├── README.md
├── .gitignore
├── docs/
├── data/
├── sql/
│   ├── 00_setup/
│   ├── 01_bronze/
│   ├── 02_silver/
│   ├── 03_gold/
│   └── 04_quality_checks/
├── analysis/
└── reports/
```

## Technology stack

- **Snowflake** — cloud data platform and warehouse.
- **SQL** — table creation, loading, transformations, and data checks.
- **GTFS** — source data format for public transportation information.
- **Medallion Architecture** — Bronze, Silver, and Gold data organization.

## Getting started

1. Review the [project overview](docs/project_overview.md).
2. Read the [architecture](docs/architecture.md).
3. Review the [data dictionary](docs/data_dictionary.md).
4. Start with the SQL setup scripts and Bronze ingestion documentation.
5. Keep credentials and local data files out of Git.

## Important notes

- Do not commit Snowflake passwords, private keys, or account credentials.
- Keep original GTFS source files in the local `data/` directory; the files are ignored by Git where applicable.
- Confirm each feed's actual columns and GTFS version before writing transformations.
- Record load results and investigate rejected rows instead of assuming every file loaded successfully.

## Project documentation

- [Project overview](docs/project_overview.md)
- [Architecture](docs/architecture.md)
- [Data dictionary](docs/data_dictionary.md)
- [Data folder guide](data/README.md)
- [SQL implementation guide](sql/README.md)
