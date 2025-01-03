with transactions as (
Select * from {{ source('silver', 'transactions') }}
),
daily as (
select
    invoice_date,
    country,
    count(distinct invoice_no) as orders,
    sum(quantity) as unit_sold,
    round(sum(total_amount),2) as revenue,
    count(distinct customer_id) as unique_customers
from transactions
group by 1,2
)

select * from daily