select order_id,product_id,order_date,quantity,unit_price,total_amount,currency from {{ ref('orders_raw')}}
