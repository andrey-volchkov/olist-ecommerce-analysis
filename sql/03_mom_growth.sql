-- Прирост выручки месяц к месяцу (MoM)
-- Бизнес-вопрос: насколько выручка выросла/упала относительно прошлого месяца?
with monthly as (
    select
        strftime('%Y-%m', order_purchase_timestamp) as date_month,
        sum(price) as revenue
    from olist_order_items_dataset oi
    join olist_orders_dataset o on oi.order_id = o.order_id
    where order_purchase_timestamp >= '2017-01-01'
      and order_purchase_timestamp < '2018-09-01'
    group by date_month
)
select
    date_month,
    revenue,
    lag(revenue) over (order by date_month) as prev_month,
    revenue - lag(revenue) over (order by date_month) as mom_abs,
    round((revenue - lag(revenue) over (order by date_month)) / lag(revenue) over (order by date_month) * 100, 1) as mom_pct
from monthly
order by date_month;
