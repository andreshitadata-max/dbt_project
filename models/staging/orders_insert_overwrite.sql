{{
    config(
        materialized='incremental',
        incremental_strategy= 'insert_overwrite',
        partition_by={
            "field":"order_date",
            "type":"date"
        }
    )
}}

select o_id as order_id,
    cust_id as customer_id,
    status,
    order_date,
    current_timestamp() as loaded_at
    from {{ source('raw', 'orders') }}

{% if is_incremental() %}
where order_date >= (
    select coalesce(max(order_date), '1900-01-01'::timestamp)
    from {{ this }}
    )
{% endif %}