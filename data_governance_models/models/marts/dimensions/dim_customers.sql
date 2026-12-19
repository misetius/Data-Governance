select
    customer_id,
    city,
    signup_date,
from {{ ref('stg_customers') }}


