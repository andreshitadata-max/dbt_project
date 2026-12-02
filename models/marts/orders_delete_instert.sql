{{
    config(
        materialized='incremental',
        unique_key='order_id',
        incremental_strategy='delete+insert'    
    )
}}

select o_id as order_id,
    cust_id as customer_id,
    status,
    order_date
    from {{ source('raw', 'orders') }}

{% if is_incremental() %}
where order_date >= (
    select coalesce(max(order_date), '1900-01-01'::timestamp)
    from {{ this }}
    )
{% endif %}

