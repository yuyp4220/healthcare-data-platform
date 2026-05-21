{{ config(materialized='table') }}

select
    diagnosis,
    age_group,
    count(*) as patient_count,
    avg(cost) as avg_cost,
    sum(cost) as total_cost
from {{ ref('stg_patients') }}
group by diagnosis, age_group