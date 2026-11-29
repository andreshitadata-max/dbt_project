{{
    config(
        materialized='incremental',
        incremental_strategy='merge',
        unique_key='o_id',
        on_schema_change='append_new_columns'
    )
}}

select
    o_id,  --as order_id,
    cust_id,  --as customer_id,
    status,
    order_date
    from {{ source('raw', 'orders') }}

{% if is_incremental() %}
where order_date >= (
    select coalesce(max(order_date), '1900-01-01'::timestamp)
    from {{ this }}
    )
{% endif %}