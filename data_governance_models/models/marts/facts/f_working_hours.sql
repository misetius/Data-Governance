select * from {{ ref('stg_working_hours') }}
where employee_id is not null and hours_worked is not null


