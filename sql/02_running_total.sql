-- Накопительная выручка (running total)
-- Бизнес-вопрос: сколько суммарно заработано к концу каждого месяца с начала периода?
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
    sum(revenue) over (order by date_month) as running_total
from monthly
order by date_month;
