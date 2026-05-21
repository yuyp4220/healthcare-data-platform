{{ config(materialized='table') }}

select
    patient_id,
    gender,
    age,
    diagnosis,
    cost,

    case
        when age < 18 then 'child'
        when age < 50 then 'adult'
        else 'senior'
    end as age_group

from raw.patients