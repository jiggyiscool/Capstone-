-- Both periods, reconciled to CLEANING.md. Every difference should be 0.
WITH p AS (
  SELECT CASE WHEN o.order_date <= '2026-09-30' THEN 1 ELSE 2 END AS period,
         COUNT(*) AS orders,
         SUM(o.status='cancelled') AS cancelled,
         ROUND(100.0*SUM(o.status='cancelled')/COUNT(*),1) AS rate_pct,
         SUM(CASE WHEN o.status='cancelled' THEN o.order_value ELSE 0 END) AS value_lost,
         SUM(CASE WHEN o.status='delivered' THEN o.order_value ELSE 0 END) AS delivered_revenue
  FROM orders o GROUP BY 1
), cleaning(period,orders,cancelled,value_lost,delivered_revenue) AS (
  VALUES (1,700,41,34250,571318),(2,887,121,99236,678491)
)
SELECT p.*,
       p.orders-c.orders AS diff_orders,
       p.cancelled-c.cancelled AS diff_cancelled,
       p.value_lost-c.value_lost AS diff_lost,
       p.delivered_revenue-c.delivered_revenue AS diff_revenue
FROM p JOIN cleaning c USING (period)
ORDER BY period;
