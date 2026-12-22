{%- set payment_methods = dbt_utils.get_column_values(
    table=ref('stg_payments__transactions'),
    column='payment_method',
    order_by='payment_method',
    default=[]
) %}

with transactions as (

    select * from {{ ref('stg_payments__transactions') }} -- TODO: reference the payments staging model

),

successful as (

    select * from transactions
    where is_successful

),

aggregated as (

    select
        order_id,
        {% for payment_method in payment_methods %}
        sum(case when payment_method = '{{ payment_method }}' then amount_dkk else 0 end) as {{ payment_method }}_amount_dkk,
        {% endfor %}
        sum(amount_dkk) as amount_paid_dkk,
        count(*) as payment_count

    from successful
    group by order_id

)

select * from aggregated
