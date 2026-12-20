

with source as (
    select * from {{ ref('customers') }}
)

select
    customer_id,
    city,
    signup_date,
    customer_status
from source
