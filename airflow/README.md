# Apache Airflow — Move Smart

Airflow orchestrates the Snowflake ingestion and dbt transformation workflow.

## Initial DAG
The DAG in dags/gtfs_pipeline.py runs:
1. Create/verify the Snowflake environment.
2. Create Bronze tables.
3. Load GTFS files already uploaded to the Snowflake stage.
4. Run dbt build to build models and execute tests.

This is an initial orchestration scaffold. It does not upload local GTFS files to the Snowflake stage; stage upload is a prerequisite and can be automated later.

## Setup
Install dependencies in an Airflow environment compatible with your Python version. Use the official Airflow constraints file for your exact Airflow version when installing Airflow itself.

Configure an Airflow connection with ID snowflake_default using the Snowflake connection type. Store credentials in the Airflow UI or a secrets backend, not in DAG code.

Install dbt with the Snowflake adapter in the worker environment. Set DBT_PROJECT_DIR and DBT_PROFILES_DIR environment variables if defaults do not match your deployment.

Place this repository where the Airflow scheduler and workers can access it, enable gtfs_snowflake_dbt_pipeline, and trigger a test run. Verify Snowflake COPY results and dbt test outcomes before relying on a schedule.

Directories: dags/ contains DAGs, plugins/ optional plugins, config/ non-secret configuration guidance, and requirements.txt lists provider/dbt dependencies. Never commit secrets or populated connection exports.
