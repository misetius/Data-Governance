with source as (
    select
        employee_id,
        department,
        job_title,
        employment_status
    from {{ ref('employees') }}
)

select *
from source