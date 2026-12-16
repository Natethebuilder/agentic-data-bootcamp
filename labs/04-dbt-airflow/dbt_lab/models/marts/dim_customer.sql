select
    customer_id,
    customer_name,
    segment,
    country
from {{ ref('stg_customers') }}
