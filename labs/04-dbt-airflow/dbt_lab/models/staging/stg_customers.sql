select distinct
    cast(customer_id as int) as customer_id,
    trim(cast(customer_name as string)) as customer_name,
    trim(cast(segment as string)) as segment,
    trim(cast(country as string)) as country
from {{ source('source', 'customers') }}
