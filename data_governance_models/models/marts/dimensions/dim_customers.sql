select
    customer_id,
    city,
    signup_date,
    customer_status
from {{ ref('stg_customers') }}


