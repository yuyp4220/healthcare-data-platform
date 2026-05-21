from datetime import datetime

from airflow import DAG
from airflow.operators.bash import BashOperator


with DAG(
    dag_id="healthcare_pipeline",
    start_date=datetime(2024, 1, 1),
    schedule_interval="@daily",
    catchup=False,
    tags=["healthcare", "de-project"],
) as dag:

    load_patients = BashOperator(
        task_id="load_patients",
        bash_command="cd /opt/airflow && python ingestion/load_patients.py",
    )

    dbt_run = BashOperator(
    task_id="dbt_run",
    bash_command="cd /opt/airflow/dbt/healthcare_dbt && dbt run --profiles-dir .",
)

    dbt_test = BashOperator(
        task_id="dbt_test",
        bash_command="cd /opt/airflow/dbt/healthcare_dbt && dbt test --profiles-dir .",
    )

load_patients >> dbt_run >> dbt_test