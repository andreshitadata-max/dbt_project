{% snapshot orders_snapshot %}
    {{
        config(
            target_schema='INTERMEDIATE',
            target_database='DB_ANALYTICS',
            unique_key='order_id',
            strategy='timestamp',
            invalidate_hard_deletes=False,
            updated_at='load_date_time'
        )
    }}
    select o_id as order_id,
        cust_id as customer_id,
        status, 
        order_date,
        current_timestamp() as load_date_time
    from {{ source('raw', 'orders') }}
{% endsnapshot %}