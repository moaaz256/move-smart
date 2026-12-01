# Move Smart

Move Smart is a data engineering project using public transportation data in the **GTFS (General Transit Feed Specification)** format.

The repository is organized by technology and project component. The current implementation is focused on Snowflake.

## Project structure

```text
move-smart/
├── README.md
├── .gitignore
└── Snowflake/
    ├── README.md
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

## Snowflake project

All Snowflake-specific documentation, data guidance, SQL scripts, analysis, and reports are stored in [Snowflake/](Snowflake/).

Start here:
- [Snowflake project guide](Snowflake/README.md)
- [Project overview](Snowflake/docs/project_overview.md)
- [Architecture](Snowflake/docs/architecture.md)
- [SQL implementation guide](Snowflake/sql/README.md)

## Project status

The project is in progress. The repository documents the intended workflow; individual layers should be considered complete only after their implementation and validation.

## Security

Do not commit passwords, access tokens, private keys, or other credentials. Keep local source data out of Git unless redistribution is explicitly permitted.
