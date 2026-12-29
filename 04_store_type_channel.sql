-- Store type x sign-up channel x period.
SELECT s.store_type,
       COALESCE(c.sign_up_channel,'unregistered (not a channel)') AS channel,
       CASE WHEN o.order_date <= '2026-09-30' THEN 1 ELSE 2 END AS period,
       COUNT(*) AS orders,
       SUM(o.status='cancelled') AS cancelled,
       ROUND(100.0*SUM(o.status='cancelled')/COUNT(*),1) AS rate_pct,
       CASE WHEN COUNT(*)>=20 THEN 'reliable' ELSE 'below the line' END AS grp
FROM orders o
JOIN stores s ON s.store_code=o.store_code
LEFT JOIN customers c ON c.customer_id=o.customer_id
GROUP BY 1,2,3
ORDER BY 1,2,3;
