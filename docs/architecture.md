
# Architecture

## Local Pipeline

```text
CSV Files
    ↓
Airflow DAG
    ↓
Python Ingestion
    ↓
PostgreSQL raw.patients
    ↓
dbt staging.stg_patients
    ↓
dbt marts.fct_patient_costs
    ↓
dbt tests
````

## Cloud Pipeline

```text
CSV Files
    ↓
Google Cloud Storage
    ↓
BigQuery healthcare_warehouse.patients_raw
    ↓
dbt-bigquery stg_patients_bigquery
```

## Tool Responsibilities

| Tool       | Responsibility             |
| ---------- | -------------------------- |
| Python     | Ingest CSV data            |
| PostgreSQL | Local warehouse            |
| dbt        | Transform and test data    |
| Airflow    | Orchestrate pipeline tasks |
| GCS        | Cloud raw storage          |
| BigQuery   | Cloud warehouse            |
| Terraform  | Provision cloud resources  |


