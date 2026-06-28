-- Выручка по месяцам
-- Бизнес-вопрос: как менялась выручка во времени?
-- Допущения: выручка = sum(price), без доставки; период обрезан до полных месяцев (01.2017–08.2018)
select
    strftime('%Y-%m', order_purchase_timestamp) as date_month,
    sum(price) as revenue
from olist_order_items_dataset oi
join olist_orders_dataset o on oi.order_id = o.order_id
where order_purchase_timestamp >= '2017-01-01'
  and order_purchase_timestamp < '2018-09-01'
group by date_month
order by date_month;
