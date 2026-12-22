with source as (

    select * from {{ source('payments', 'trx_export_v2') }}

),

renamed as (

    select
        trx_id as transaction_id, -- renaming the id to a meaningfull name
        order_no as order_id, -- same here
        lower(method) as payment_method, --Sørger for at alle metoder er i lower case, så vi kan lave en standardisering senere
        cast({{ ore_to_dkk('amount_ore') }} as number(10, 2)) as amount_dkk,-- sørger for 2 decimaler
        lower(status) as status,
        status = 'OK' as is_successful,
        convert_timezone('UTC', 'Europe/Copenhagen', trx_ts) as created_at,
        _loaded_at

    from source

)

select * from renamed