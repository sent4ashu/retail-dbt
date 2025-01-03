with transactions as (
Select * from {{ source('silver', 'transactions') }}
where is_cancellation = false
),
top_products as (
select stock_code,
    first(description) as description,
    sum(quantity) as total_units_sold,
    round(sum(total_amount),2) as total_revenue,
    count(distinct customer_id) as no_of_unique_customers
from transactions
group by stock_code
)

select * from top_products
Order by total_revenue desc
