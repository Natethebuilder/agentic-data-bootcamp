select
    orders.order_id,
    orders.order_date,
    orders.customer_id,
    orders.product_id,
    orders.quantity,
    products.unit_price,
    cast(orders.quantity * products.unit_price as decimal(18, 2)) as sales_amount
from {{ ref('stg_orders') }} as orders
inner join {{ ref('stg_products') }} as products
    on orders.product_id = products.product_id
