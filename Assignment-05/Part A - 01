--the 10 most recent completed orders;
SELECT *
FROM orders
WHERE status = 'completed'
ORDER BY order_ts DESC
LIMIT 10; 
----------------------------------------------------------------

--all orders in the East zone in December 2025, sorted by value
SELECT o.order_id,
       o.order_ts,
       o.zone,
       SUM(oi.qty * oi.unit_price
           - COALESCE(o.discount_amount, 0)) AS value 
from orders o
left JOIN order_items oi
on o.order_id = oi.order_id
where zone = 'East'
and order_ts >= '2025-12-01'
and order_ts <= '2025-12-31'
group by o.order_id,
       o.order_ts,
       o.zone
ORDER BY value DESC
limit 10;
----------------------------------------------------------------

--the distinct promo_code values and how often each is used
select DISTINCT promo_code, COUNT(*) AS times_used
from orders
WHERE promo_code IS NOT NULL
GROUP BY promo_code
ORDER BY times_used DESC;
----------------------------------------------------------------

--products whose unit_cost is more than 40% of list_price
select product_id, unit_cost, list_price, 
ROUND(100.0 * unit_cost / list_price, 1) AS pct_of_price
from products
where unit_cost > 0.40 * list_price
order by pct_of_price desc;
----------------------------------------------------------------