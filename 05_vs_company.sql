-- Reliable Period 2 stores above the cluster rate (all Period 2 orders).
WITH cluster AS (
  SELECT ROUND(100.0*SUM(status='cancelled')/COUNT(*),1) AS cluster_rate
  FROM orders WHERE order_date >= '2026-10-01'
)
SELECT s.store_name, COUNT(*) AS orders,
       SUM(o.status='cancelled') AS cancelled,
       ROUND(100.0*SUM(o.status='cancelled')/COUNT(*),1) AS rate_pct,
       k.cluster_rate
FROM orders o JOIN stores s ON s.store_code=o.store_code CROSS JOIN cluster k
WHERE o.order_date >= '2026-10-01'
GROUP BY s.store_code, s.store_name, k.cluster_rate
HAVING COUNT(*)>=20 AND rate_pct > k.cluster_rate
ORDER BY rate_pct DESC;
