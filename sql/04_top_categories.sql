-- Топ категорий по выручке с ранжированием
-- Бизнес-вопрос: какие категории приносят больше всего выручки?
select
    p.product_category_name,
    sum(oi.price) as revenue,
    rank() over (order by sum(oi.price) desc) as rank_pos
from olist_order_items_dataset oi
join olist_products_dataset p on oi.product_id = p.product_id
group by p.product_category_name
order by revenue desc
limit 10;
