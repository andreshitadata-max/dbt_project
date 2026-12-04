{{
    config(
        materialized='table'
    )
}}

with cte as (
    select * from {{ source('raw', 'orders') }}
)

select 
    o_id as order_id,
    cust_id as customer_id,
    total_amount,
    status 
    from cte