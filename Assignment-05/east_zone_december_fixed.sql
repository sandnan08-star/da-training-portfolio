
-- Fixed: use < '2026-01-01' instead of <= '2025-12-31' to include
-- all timestamps on 31 Dec (text comparison drops times after midnight)


SELECT
    o.order_id,
    o.order_ts,
    o.zone,
    SUM(oi.qty * oi.unit_price) - COALESCE(o.discount_amount, 0) AS value
FROM orders o
LEFT JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.zone = 'East'
  AND o.order_ts >= '2025-12-01'
  AND o.order_ts <  '2026-01-01'      -- includes all of 31 Dec
GROUP BY o.order_id, o.order_ts, o.zone
ORDER BY value DESC;