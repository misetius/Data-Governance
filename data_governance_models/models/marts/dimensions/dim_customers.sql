{{ config(
    materialized = 'incremental',
    unique_key = ['cohort_key', 'is_complete_data'],
    on_schema_change = 'fail',
    incremental_strategy = 'merge'
) }}

with source_customers as (
    select
        cohort_key,
        city,
        signup_year,
        case
            when inferred_gender_group = 'Mies' then 'male'
            when inferred_gender_group = 'Nainen' then 'female'
            else inferred_gender_group
        end as inferred_gender_group,
        customer_count
    from {{ ref('stg_gdpr_customers') }}
)

{% if is_incremental() %}
, max_year as (
    select coalesce(max(signup_year), 1900) as min_year
    from {{ this }}
)
{% endif %}

select
    s.cohort_key,
    s.city,
    s.signup_year,
    s.inferred_gender_group,
    s.customer_count,
    (
        nullif(trim(s.cohort_key), '') is not null
        and nullif(trim(s.city), '') is not null
        and s.city <> 'other'
        and s.signup_year is not null
        and s.inferred_gender_group in ('female', 'male', 'unknown')
        and s.customer_count is not null
        and s.customer_count > 0
    ) as is_complete_data
from source_customers as s
{% if is_incremental() %}
cross join max_year as m
where s.signup_year >= m.min_year
   or s.signup_year is null
{% endif %}
group by
    s.cohort_key,
    s.city,
    s.signup_year,
    s.inferred_gender_group,
    s.customer_count,
    is_complete_data
