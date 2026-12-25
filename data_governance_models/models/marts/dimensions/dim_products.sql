select * FROM {{ ref('stg_products') }}
WHERE product_id IS NOT NULL
