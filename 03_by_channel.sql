-- Sign-up channel by period. Unregistered orders stay in as a non-channel row, never ranked.
SELECT CASE WHEN o.order_date <= '2026-09-30' THEN 1 ELSE 2 END AS period,
       COALESCE(c.sign_up_channel,'unregistered (not a channel)') AS channel,
       COUNT(*) AS orders,
       SUM(o.status='cancelled') AS cancelled,
       ROUND(100.0*SUM(o.status='cancelled')/COUNT(*),1) AS rate_pct,
       CASE WHEN COUNT(*)>=20 THEN 'reliable' ELSE 'below the line' END AS grp
FROM orders o LEFT JOIN customers c ON c.customer_id=o.customer_id
GROUP BY 1,2
ORDER BY 1, c.sign_up_channel IS NULL, rate_pct DESC;
