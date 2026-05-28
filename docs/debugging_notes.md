````md
# Debugging Notes

## Airflow Logs 403 Error

### Problem

Airflow UI could not display task logs.

Error:

```text
403 FORBIDDEN
````

---

### Root Cause

Airflow webserver and scheduler were using different secret keys.

---

### Fix

Add the same secret key to:

* airflow-init
* airflow-webserver
* airflow-scheduler

in `docker-compose.yml`.

```yaml
AIRFLOW__WEBSERVER__SECRET_KEY: "healthcare_secret_key"
```

---

## Missing Database Environment Variables

### Problem

Airflow ingestion task failed with:

```text
DB_PORT=None
```

---

### Root Cause

The Airflow container could not access the local `.env` file.

---

### Fix

Add database environment variables directly into Airflow services in `docker-compose.yml`.

```yaml
DB_HOST: postgres
DB_PORT: 5432
DB_NAME: healthcare_db
DB_USER: admin
DB_PASSWORD: admin
```

---

## dbt Command Not Found

### Problem

Airflow task failed with:

```text
dbt: command not found
```

---

### Root Cause

`dbt-postgres` was installed locally but not inside the Airflow runtime container.

---

### Fix

Install dbt inside the Airflow runtime.

Example:

```yaml
_PIP_ADDITIONAL_REQUIREMENTS: "dbt-postgres"
```

Alternative solution:

* build a custom Airflow image with dbt preinstalled.

---

## dbt profiles.yml Missing

### Problem

dbt could not find:

```text
profiles.yml
```

---

### Root Cause

The Airflow runtime did not contain dbt connection configuration.

---

### Fix

Create:

```text
dbt/healthcare_dbt/profiles.yml
```

Then execute dbt using:

```bash
dbt run --profiles-dir .
```

---

## BigQuery Permission Error

### Problem

dbt failed with:

```text
Access Denied: User does not have bigquery.jobs.create
```

---

### Root Cause

The Google account did not have sufficient BigQuery IAM permissions.

---

### Fix

Add the following IAM roles:

* BigQuery Job User
* BigQuery Data Editor

in:

```text
IAM & Admin → IAM
```

---

## BigQuery Dataset Location Mismatch

### Problem

dbt failed with:

```text
Dataset was not found in location EU
```

---

### Root Cause

The dataset region did not match the `location` value in `profiles.yml`.

---

### Fix

Update:

```yaml
location:
```

to exactly match the BigQuery dataset location.

Examples:

```yaml
location: EU
```

or

```yaml
location: europe-west1
```

---

## Invalid Project ID

### Problem

dbt failed with:

```text
Invalid project ID 'YOUR_PROJECT_ID'
```

---

### Root Cause

Placeholder text was still present in the SQL model.

---

### Fix

Replace:

```sql
YOUR_PROJECT_ID
```

with the real GCP project ID.

Example:

```sql
SELECT *
FROM `lunar-alpha-497010-f7.healthcare_warehouse.patients_raw`
```

---

# Key Engineering Lesson

Airflow orchestrates tasks, but every task runtime still requires:

* packages
* environment variables
* credentials
* configs
* network access

inside the execution environment.

```
```
