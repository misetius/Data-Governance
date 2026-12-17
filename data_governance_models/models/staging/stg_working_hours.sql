with source as (
    select * from {{ ref('employees_daily_work_and_sales') }}
)

select * from source