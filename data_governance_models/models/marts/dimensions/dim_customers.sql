{{ config(
    materialized = 'incremental',
    unique_key = 'cohort_key',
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
    s.customer_count
from source_customers as s
{% if is_incremental() %}
cross join max_year as m
where s.signup_year >= m.min_year
{% endif %}
group by
    s.cohort_key,
    s.city,
    s.signup_year,
    s.inferred_gender_group,
    s.customer_count

