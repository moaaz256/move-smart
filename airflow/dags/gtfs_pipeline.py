"""Orchestrate the Move Smart Snowflake + dbt pipeline.

Prerequisites:
- GTFS files have been uploaded to the Snowflake stage referenced by the SQL scripts.
- Airflow connection 'snowflake_default' is configured.
- dbt and the Snowflake adapter are installed in the worker environment.
"""
from __future__ import annotations

import os
from pathlib import Path

import pendulum
from airflow import DAG
from airflow.operators.bash import BashOperator
from airflow.providers.common.sql.operators.sql import SQLExecuteQueryOperator

REPO_ROOT = Path(os.environ.get(
    "MOVE_SMART_REPO",
    Path(__file__).resolve().parents[2],
)).resolve()

SNOWFLAKE_SQL = REPO_ROOT / "snowflake" / "sql"
DBT_PROJECT_DIR = Path(os.environ.get(
    "DBT_PROJECT_DIR",
    str(REPO_ROOT / "dbt" / "gtfs_dwh"),
)).resolve()
DBT_PROFILES_DIR = os.environ.get("DBT_PROFILES_DIR", str(Path.home() / ".dbt"))

with DAG(
    dag_id="gtfs_snowflake_dbt_pipeline",
    description="Load GTFS Bronze tables in Snowflake and build dbt models.",
    start_date=pendulum.datetime(2026, 1, 1, tz="UTC"),
    schedule=None,
    catchup=False,
    default_args={"owner": "move-smart", "retries": 1},
    tags=["move-smart", "gtfs", "snowflake", "dbt"],
) as dag:

    setup_snowflake = SQLExecuteQueryOperator(
        task_id="setup_snowflake_environment",
        conn_id="snowflake_default",
        sql=str(SNOWFLAKE_SQL / "00_setup" / "01_create_environment.sql"),
        split_statements=True,
    )

    create_bronze_tables = SQLExecuteQueryOperator(
        task_id="create_bronze_tables",
        conn_id="snowflake_default",
        sql=str(SNOWFLAKE_SQL / "01_bronze" / "01_create_tables.sql"),
        split_statements=True,
    )

    load_bronze = SQLExecuteQueryOperator(
        task_id="load_gtfs_bronze",
        conn_id="snowflake_default",
        sql=str(SNOWFLAKE_SQL / "01_bronze" / "02_load_data.sql"),
        split_statements=True,
    )

    build_dbt = BashOperator(
        task_id="dbt_build",
        bash_command=(
            "dbt build "
            f"--project-dir '{DBT_PROJECT_DIR}' "
            f"--profiles-dir '{DBT_PROFILES_DIR}'"
        ),
    )

    setup_snowflake >> create_bronze_tables >> load_bronze >> build_dbt
