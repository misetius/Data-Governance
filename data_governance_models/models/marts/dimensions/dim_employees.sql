select
    employee_id,
    department,
    job_title,
    employment_status,
    (
        employee_id is not null
        and nullif(trim(department), '') is not null
        and nullif(trim(job_title), '') is not null
        and nullif(trim(employment_status), '') is not null
    ) as is_complete_data
from {{ ref('stg_employees') }}