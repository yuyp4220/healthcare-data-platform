````md
# Healthcare Data Platform

## Project Overview

This project demonstrates an end-to-end healthcare analytics data platform using both local and cloud-based modern data engineering tools.

The pipeline includes:

- Data ingestion
- Data warehousing
- Data transformation
- Data quality testing
- Workflow orchestration
- Cloud storage
- Infrastructure as Code

---

# Architecture

## Local Pipeline

```text
CSV Files
    ↓
Python Ingestion
    ↓
PostgreSQL (raw layer)
    ↓
dbt staging models
    ↓
dbt marts
    ↓
dbt tests
    ↓
Airflow orchestration
````

---

## Cloud Pipeline

```text
Local CSV
    ↓
Google Cloud Storage (GCS)
    ↓
BigQuery raw tables
    ↓
dbt BigQuery models
```

---

# Tech Stack

| Category               | Technology           |
| ---------------------- | -------------------- |
| Programming            | Python               |
| Database               | PostgreSQL           |
| Transformation         | dbt                  |
| Orchestration          | Apache Airflow       |
| Containerization       | Docker               |
| Cloud Storage          | Google Cloud Storage |
| Cloud Warehouse        | BigQuery             |
| Infrastructure as Code | Terraform            |

---

# Project Structure

```text
healthcare-data-platform/
│
├── airflow/
│   ├── dags/
│   ├── logs/
│   └── plugins/
│
├── data/
│   └── patients.csv
│
├── dbt/
│   └── healthcare_dbt/
│
├── ingestion/
│   └── load_patients.py
│
├── terraform/
│
├── docs/
│   └── debugging_notes.md
│
├── docker-compose.yml
│
└── README.md
```

---

# Local Setup

## 1. Clone Repository

```bash
git clone <repository-url>
cd healthcare-data-platform
```

---

## 2. Start Services

```bash
docker compose up -d
```

---

## 3. Run Ingestion

```bash
python ingestion/load_patients.py
```

---

## 4. Run dbt

```bash
cd dbt/healthcare_dbt

dbt run
dbt test
```

---

## 5. Run Airflow DAG

```bash
docker compose exec airflow-scheduler airflow dags trigger healthcare_pipeline
```

---

# Cloud Setup

## GCS

* Created a private GCS bucket
* Uploaded `patients.csv`

---

## BigQuery

* Created dataset:

```text
healthcare_warehouse
```

* Loaded CSV into:

```text
patients_raw
```

---

## dbt BigQuery

Created a dbt model on BigQuery:

```text
stg_patients_bigquery
```

---

# Terraform

Terraform was used to provision:

* GCS bucket
* BigQuery dataset

---

# Key Engineering Concepts Learned

* Workflow orchestration
* Runtime environment debugging
* Docker networking
* dbt transformations
* Cloud object storage
* Cloud warehouse ingestion
* Infrastructure as Code
* Airflow task lifecycle

---

# Common Debugging Issues

See:

```text
docs/debugging_notes.md
```

for:

* Airflow runtime issues
* dbt configuration issues
* BigQuery IAM problems
* dataset location mismatches

---

# Future Improvements

* CI/CD pipeline
* Automated testing
* Production-grade Airflow image
* Partitioned BigQuery tables
* Data quality monitoring
* Incremental dbt models

---

# Author

Healthcare Data Platform Project
Built as a modern Data Engineering portfolio project.

```
```
