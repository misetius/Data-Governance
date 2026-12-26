{% set min_cohort_size = 5 %}

with source as (
    select * from {{ ref('customers') }}
),

first_names as (
    select * from {{ ref('finnish_first_names') }}
),

enriched as (
    select
        coalesce(nullif(trim(s.city), ''), 'unknown') as city,
        extract(year from s.signup_date)::int as signup_year,
        coalesce(n.sex, 'unknown') as inferred_gender_group
    from source as s
    left join first_names as n
        on n.first_name = s.first_name
),

aggregated as (
    select
        city,
        signup_year,
        inferred_gender_group,
        count(*) as customer_count
    from enriched
    group by
        city,
        signup_year,
        inferred_gender_group
),

anonymized as (
    select
        case
            when customer_count < {{ min_cohort_size }} then 'other'
            else city
        end as city,
        case
            when customer_count < {{ min_cohort_size }} then null::int
            else signup_year
        end as signup_year,
        inferred_gender_group,
        customer_count
    from aggregated
)

select
    concat_ws(
        '_',
        city,
        coalesce(cast(signup_year as varchar), 'unknown'),
        inferred_gender_group
    ) as cohort_key,
    city,
    signup_year,
    inferred_gender_group,
    sum(customer_count) as customer_count
from anonymized
group by
    city,
    signup_year,
    inferred_gender_group
