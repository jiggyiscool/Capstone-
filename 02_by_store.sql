-- Every store in both periods, including stores with no orders.
-- Under 20 orders in a period = below the line, never ranked.
WITH periods(period) AS (VALUES (1),(2))
SELECT p.period, s.store_code, s.store_name,
       COUNT(o.order_id) AS orders,
       SUM(CASE WHEN o.status='cancelled' THEN 1 ELSE 0 END) AS cancelled,
       ROUND(100.0*SUM(o.status='cancelled')/COUNT(o.order_id),1) AS rate_pct,
       CASE WHEN COUNT(o.order_id)>=20 THEN 'reliable' ELSE 'below the line' END AS grp
FROM stores s CROSS JOIN periods p
LEFT JOIN orders o ON o.store_code=s.store_code AND p.period=(CASE WHEN o.order_date <= '2026-09-30' THEN 1 ELSE 2 END)
GROUP BY p.period, s.store_code, s.store_name
ORDER BY p.period, grp DESC, CASE WHEN COUNT(o.order_id)>=20 THEN rate_pct END DESC, s.store_code;
