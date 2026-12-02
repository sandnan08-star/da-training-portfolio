-- Net sales by product category, with units sold. Join order_items → orders → products.

SELECT
    p.category,
    SUM(oi.qty)                                   AS units_sold,
    SUM(oi.qty * oi.unit_price
        - COALESCE(o.discount_amount, 0))         AS net_sales
FROM order_items AS oi
JOIN orders   AS o ON o.order_id   = oi.order_id
JOIN products AS p ON p.product_id = oi.product_id
WHERE o.status = 'completed'
GROUP BY p.category
ORDER BY net_sales DESC;
-----------------------------------------------------------------

-- Use a LEFT JOIN from completed orders to reviews to find the share of completed orders that received a review.
SELECT
    COUNT(DISTINCT o.order_id)                             AS completed_orders,
    COUNT(DISTINCT r.order_id)                             AS reviewed_orders,
    ROUND(100.0 * COUNT(DISTINCT r.order_id)
               / NULLIF(COUNT(DISTINCT o.order_id), 0), 1) AS pct_reviewed
FROM orders AS o
LEFT JOIN reviews AS r
       ON r.order_id = o.order_id
WHERE o.status = 'completed';
-----------------------------------------------------------------

-- Show gross margin % by category, and rank the categories from highest to lowest margin.
-- net sales = Σ(qty × unit_price) − discount_amount
-- Gross margin = net sales − Σ(qty × unit_cost)
WITH category_totals AS (
    SELECT
        p.category,
        SUM(oi.qty * oi.unit_price
            - COALESCE(o.discount_amount, 0))   AS net_sales,
        SUM(oi.qty * oi.unit_price)             AS total_sales
    FROM order_items AS oi
    JOIN orders   AS o ON o.order_id   = oi.order_id
    JOIN products AS p ON p.product_id = oi.product_id
    WHERE o.status = 'completed'
    GROUP BY p.category
)
SELECT
    RANK() OVER (ORDER BY (net_sales - total_sales) DESC) AS margin_rank,
    category,
    net_sales,
    total_sales,
    net_sales - total_sales                     AS gross_margin,
    ROUND(100.0 * (net_sales - total_sales) / NULLIF(net_sales, 0), 1)  AS gross_margin_pct
FROM category_totals
ORDER BY margin_rank;
