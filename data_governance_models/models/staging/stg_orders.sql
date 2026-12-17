with source as (
    select * from {{ ref('orders_raw') }}
)

select * from source