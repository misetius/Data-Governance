{{ config(
    materialized = 'incremental',
    unique_key = 'order_id',
    incremental_strategy = 'merge',
    on_schema_change = 'fail'
) }}

with source_orders as (
    select
        order_id,
        order_date,
        product_id,
        quantity,
        total_amount,
        currency
    from {{ ref('stg_gdpr_orders') }}
    where order_date is not null and product_id is not null and quantity is not null and total_amount is not null and currency is not null
)

{% if is_incremental() %}
, max_order_date as (
    select coalesce(max(order_date), '1900-01-01') as max_date
    from source_orders
)
{% endif %}

select
    s.order_id,
    s.order_date,
    s.product_id,
    s.quantity,
    s.total_amount,
    s.currency
from source_orders as s
{% if is_incremental() %}
cross join max_order_date as m
where s.order_date >= m.max_date
{% endif %}
