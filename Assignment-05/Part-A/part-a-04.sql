-- 1. Zones with more than 1,100 completed delivery orders
SELECT zone,
       COUNT(DISTINCT order_id) AS delivery_orders
FROM orders
WHERE status = 'completed'
  AND fulfilment = 'delivery'
GROUP BY zone
HAVING COUNT(DISTINCT order_id) > 1100
ORDER BY delivery_orders DESC;

--Results
zone	delivery_orders
East	1164
North	1138
South	1144
West	1014

----------------------------------------------------------------

-- 2. Products sold in at least 500 order line
SELECT p.product_id,
       p.product_name,
       COUNT(*)          AS order_lines,
       SUM(oi.qty)  AS units_sold
FROM order_items AS oi
JOIN products    AS p ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
HAVING COUNT(*) >= 500
ORDER BY order_lines DESC;

--Results
product_id	product_name	order_lines	units_sold
201	Cupcake Box (6)	1303	1701
202	Cupcake Box (12)	860	1087
101	Classic Chocolate Cake 8in	820	1049
501	Birthday Candles Set	795	1079
503	Balloon Bundle	774	1028
103	Red Velvet Cake 8in	748	984
502	Greeting Card	734	981
102	Vanilla Bean Cake 8in	660	855
---------------------------------------------------------------

--3. Orders per weekday, busiest first
SELECT strftime('%w', order_ts) AS weekday_num,
       CASE strftime('%w', order_ts)
           WHEN '0' THEN 'Sunday'    WHEN '1' THEN 'Monday'
           WHEN '2' THEN 'Tuesday'   WHEN '3' THEN 'Wednesday'
           WHEN '4' THEN 'Thursday'  WHEN '5' THEN 'Friday'
           WHEN '6' THEN 'Saturday'
       END                      AS weekday,
       COUNT(*)                 AS orders
FROM orders
GROUP BY weekday_num
ORDER BY orders DESC;

--Results -- Friday is the busiest day of the week, followed by Saturday and Thursday.

--weekday_num	weekday	orders
5	Friday	1073
6	Saturday	1039
4	Thursday	839
2	Tuesday	800
0	Sunday	797
3	Wednesday	770
1	Monday	757

