select
    product_id,
    product_name,
    category,
    (
        product_id is not null
        and nullif(trim(product_name), '') is not null
        and nullif(trim(category), '') is not null
    ) as is_complete_data
from {{ ref('stg_products') }}