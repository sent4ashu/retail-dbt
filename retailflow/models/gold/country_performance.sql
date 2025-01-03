with daily as (
select
    *
from {{ ref('daily_revenue') }}
),

country as (
select
    country,
    count(distinct invoice_date) as active_days,
    sum(orders) as total_orders,
    sum(unit_sold) as total_units,
    round(sum(revenue),2) as total_revenue,
    round(sum(revenue)/sum(orders),2) as average_order_value
from daily
group by country
)

select * from country
order by total_revenue desc