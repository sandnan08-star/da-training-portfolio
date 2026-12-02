

WITH order_level AS (
    SELECT
        o.order_id,
        SUM(oi.qty * oi.unit_price) AS order_revenue,
        COALESCE(o.discount_amount, 0) AS discount_amount
    FROM order_items oi
    JOIN orders o ON o.order_id = oi.order_id
    WHERE o.status = 'completed'
    GROUP BY o.order_id, o.discount_amount
),
category_per_order AS (
    SELECT
        o.order_id,
        p.category,
        SUM(oi.qty * oi.unit_price) AS cat_revenue,
        SUM(oi.qty) AS cat_units
    FROM order_items oi
    JOIN orders o ON o.order_id = oi.order_id
    JOIN products p ON p.product_id = oi.product_id
    WHERE o.status = 'completed'
    GROUP BY o.order_id, p.category
)
SELECT
    cpo.category,
    SUM(cpo.cat_units)                           AS units_sold,
    SUM(cpo.cat_revenue)                         AS gross_revenue,
    ROUND(SUM(cpo.cat_revenue / ol.order_revenue * ol.discount_amount),2) AS allocated_discount,
    ROUND(SUM(cpo.cat_revenue) - SUM(cpo.cat_revenue / ol.order_revenue * ol.discount_amount),2) AS net_sales
FROM category_per_order cpo
JOIN order_level ol ON ol.order_id = cpo.order_id
GROUP BY cpo.category
ORDER BY net_sales DESC;
