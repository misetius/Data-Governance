with source as (
    select * from {{ ref('customers') }}
),

first_names as (
    select * from {{ ref('finnish_first_names') }}
)

select
    concat_ws('_', s.city, cast(extract(year from s.signup_date) as varchar), n.sex) as cohort_key,
    s.city,
    extract(year from s.signup_date) as signup_year,
    n.sex as inferred_gender_group,
    count(*) as customer_count
from source as s
left join first_names as n
    on n.first_name = s.first_name
group by
    s.city,
    extract(year from s.signup_date),
    n.sex