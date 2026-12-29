-- Registered customers above the average delivered spend (all clean orders).
-- The average is over customers with at least one delivered order.
WITH spend AS (
  SELECT customer_id, SUM(order_value) AS total
  FROM orders WHERE status='delivered' AND customer_id IS NOT NULL
  GROUP BY customer_id
)
SELECT s.customer_id, c.customer_name, s.total, ROUND(a.avg_spend,2) AS average_spend
FROM spend s
JOIN customers c ON c.customer_id=s.customer_id
CROSS JOIN (SELECT AVG(total) AS avg_spend FROM spend) a   -- table subquery
WHERE s.total > a.avg_spend
ORDER BY s.total DESC;
