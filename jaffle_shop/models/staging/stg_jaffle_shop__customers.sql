with

source as (
    select * from {{ source('jaffle_shop', 'customers') }}
),

query as (
    select
        id as customer_id,
        first_name,
        last_name

    from source

)

select * from query