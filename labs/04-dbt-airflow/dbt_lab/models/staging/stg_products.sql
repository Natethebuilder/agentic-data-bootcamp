select distinct
    cast(product_id as int) as product_id,
    trim(cast(product_name as string)) as product_name,
    trim(cast(category as string)) as category,
    cast(unit_price as decimal(10, 2)) as unit_price
from {{ source('source', 'products') }}
