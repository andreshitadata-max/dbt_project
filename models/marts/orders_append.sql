{{
    config(
        materialized='incremental',
        incremental_strategy='append'    
    )
}}

with cte as (
    select * from {{ source('raw', 'orders') }}
)

select o_id as order_id,
    cust_id as customer_id,
    status,
    order_date
from cte
{% if is_incremental() %}
where order_date >= (
    select coalesce(max(order_date), '1900-01-01'::timestamp)
    from {{ this }}
    )
{% endif %}