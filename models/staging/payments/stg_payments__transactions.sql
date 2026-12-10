with source as (

    select * from {{ source('payments', 'trx_export_v2') }}

),

renamed as (

    select
        'TODO' as todo_column, -- TODO: standardization and simple cleaning
        lower(status) as status,
        status = 'OK' as is_successful,
        convert_timezone('UTC', 'Europe/Copenhagen', trx_ts) as created_at,
        _loaded_at

    from source

)

select * from renamed
