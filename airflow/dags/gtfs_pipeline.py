
import pendulum

from airflow import DAG
from airflow.operators.python import PythonOperator
from airflow.operators.bash import BashOperator
from airflow.providers.snowflake.hooks.snowflake import SnowflakeHook


TABLES = [
    "AGENCY",
    "CALENDAR",
    "FEED_INFO",
    "FREQUENCIES",
    "ROUTES",
    "SHAPES",
    "STOP_TIMES",
    "STOPS",
    "TRANSLATIONS",
    "TRIPS",
]

DBT_PATH = "/opt/move-smart/dbt/gtfs_dwh"
DBT_PROFILES = "/opt/airflow/config/dbt"
DBT_EXECUTABLE = "/home/airflow/dbt-venv/bin/dbt"


def get_snowflake_connection():
    hook = SnowflakeHook(snowflake_conn_id="snowflake_default")
    return hook.get_conn()


def check_snowflake_connection():
    conn = get_snowflake_connection()

    try:
        cursor = conn.cursor()
        cursor.execute(
            """
            SELECT
                CURRENT_DATABASE(),
                CURRENT_SCHEMA(),
                CURRENT_WAREHOUSE(),
                CURRENT_ROLE()
            """
        )

        result = cursor.fetchone()
        print(f"Snowflake connection successful: {result}")

        cursor.close()
    finally:
        conn.close()


def validate_bronze():
    conn = get_snowflake_connection()

    try:
        cursor = conn.cursor()
        missing_tables = []
        empty_tables = []

        print("========== BRONZE VALIDATION ==========")

        for table in TABLES:
            cursor.execute(
                """
                SELECT COUNT(*)
                FROM GTFS_DWH.INFORMATION_SCHEMA.TABLES
                WHERE TABLE_SCHEMA = 'BRONZE'
                  AND TABLE_NAME = %s
                  AND TABLE_TYPE = 'BASE TABLE'
                """,
                (table,),
            )

            exists = cursor.fetchone()[0]

            if not exists:
                missing_tables.append(table)
                print(f"{table}: NOT FOUND")
                continue

            cursor.execute(
                f"SELECT COUNT(*) FROM GTFS_DWH.BRONZE.{table}"
            )

            count = cursor.fetchone()[0]
            print(f"{table}: {count} rows")

            if count == 0:
                empty_tables.append(table)

        cursor.close()

        if missing_tables or empty_tables:
            raise ValueError(
                f"Bronze validation failed. "
                f"Missing tables: {missing_tables}. "
                f"Empty tables: {empty_tables}."
            )

        print("Bronze validation completed successfully.")

    finally:
        conn.close()


with DAG(
    dag_id="gtfs_snowflake_dbt_pipeline",
    description="Move Smart GTFS pipeline from Bronze through Silver and Gold.",
    start_date=pendulum.datetime(2026, 1, 1, tz="UTC"),
    schedule=None,
    catchup=False,
    default_args={
        "owner": "move-smart",
        "retries": 0,
    },
    tags=["move-smart", "gtfs", "snowflake", "dbt"],
) as dag:

    check_connection = PythonOperator(
        task_id="check_snowflake_connection",
        python_callable=check_snowflake_connection,
    )

    bronze_validation = PythonOperator(
        task_id="validate_bronze",
        python_callable=validate_bronze,
    )

    dbt_staging = BashOperator(
        task_id="dbt_staging",
        bash_command=(
            f"{DBT_EXECUTABLE} build "
            f"--project-dir {DBT_PATH} "
            f"--profiles-dir {DBT_PROFILES} "
            "--select path:models/staging"
        ),
    )

    dbt_marts = BashOperator(
        task_id="dbt_marts",
        bash_command=(
            f"{DBT_EXECUTABLE} build "
            f"--project-dir {DBT_PATH} "
            f"--profiles-dir {DBT_PROFILES} "
            "--select path:models/marts"
        ),
    )

    check_connection >> bronze_validation >> dbt_staging >> dbt_marts
