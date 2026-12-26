select
    employee_id,
    work_date,
    department,
    job_title,
    hours_worked,
    sales_count,
    sales_amount_eur,
    (
        employee_id is not null
        and work_date is not null
        and nullif(trim(department), '') is not null
        and nullif(trim(job_title), '') is not null
        and hours_worked is not null
        and hours_worked >= 0
        and sales_count is not null
        and sales_count >= 0
        and sales_amount_eur is not null
        and sales_amount_eur >= 0
    ) as is_complete_data
from {{ ref('stg_working_hours') }}
