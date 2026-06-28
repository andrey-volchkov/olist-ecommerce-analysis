-- ABC-анализ категорий по выручке
-- Бизнес-вопрос: какие категории формируют основную массу выручки?
-- Логика: накопительная доля выручки по убыванию; A до 80%, B 80-95%, C хвост
with category_rev as (
    select
        product_category_name,
        sum(price) as revenue
    from olist_products_dataset p
    join olist_order_items_dataset oi on p.product_id = oi.product_id
    group by product_category_name
),
cumulative as (
    select
        product_category_name,
        revenue,
        round(sum(revenue) over (order by revenue desc) * 100.0 / sum(revenue) over (), 1) as cum_pct
    from category_rev
)
select
    product_category_name,
    revenue,
    cum_pct,
    case
        when cum_pct <= 80 then 'A'
        when cum_pct <= 95 then 'B'
        else 'C'
    end as abc_class
from cumulative
order by revenue desc;
