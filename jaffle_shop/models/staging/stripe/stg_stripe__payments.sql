with

source as (
    select * from {{ source('stripe', 'payments') }}
),

query as (
    select
        id as payments_id,
        orderid as order_id,
        paymentmethod as payment_method,
        status,
        amount,
        created as payment_date
    from source
)

select * from query