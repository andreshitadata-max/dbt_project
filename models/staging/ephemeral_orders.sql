{{
    config(
        materialized='ephemeral'
    )
}}

with cte as (
    select * from {{ source('raw', 'orders') }}
)

select o_id, cust_id, status, order_date
from cte 
where order_date >= '2026-04-11'