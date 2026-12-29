-- E1: website orders per reliable dark store, and the mean of those counts, by period.
WITH o2 AS (
  SELECT o.*, CASE WHEN order_date<='2026-09-30' THEN 1 ELSE 2 END AS period FROM orders o
), reliable AS (
  SELECT period, store_code FROM o2 GROUP BY 1,2 HAVING COUNT(*)>=20
)
SELECT period, COUNT(*) AS dark_stores, SUM(n) AS website_orders, ROUND(AVG(n),2) AS mean_per_store
FROM (
  SELECT r.period, r.store_code, COUNT(c.customer_id) AS n
  FROM reliable r JOIN stores s ON s.store_code=r.store_code AND s.store_type='Dark Store'
  JOIN o2 ON o2.store_code=r.store_code AND o2.period=r.period
  LEFT JOIN customers c ON c.customer_id=o2.customer_id AND c.sign_up_channel='website'
  GROUP BY 1,2
) GROUP BY period ORDER BY period;

-- E2: Vijayawada Central, website orders against all its other orders.
SELECT CASE WHEN o.order_date<='2026-09-30' THEN 1 ELSE 2 END AS period,
       CASE WHEN c.sign_up_channel='website' THEN 'website' ELSE 'other' END AS grp,
       COUNT(*) AS orders, SUM(o.status='cancelled') AS cancelled,
       ROUND(100.0*SUM(o.status='cancelled')/COUNT(*),1) AS rate_pct, s.store_type
FROM orders o JOIN stores s ON s.store_code=o.store_code
LEFT JOIN customers c ON c.customer_id=o.customer_id
WHERE s.store_name='Vijayawada Central' GROUP BY 1,2 ORDER BY 1,2;

-- E3: Period 2 orders inside and outside dark-store website.
SELECT CASE WHEN s.store_type='Dark Store' AND c.sign_up_channel='website' THEN 'dark-store website' ELSE 'all other' END AS grp,
       COUNT(*) AS orders, SUM(o.status='cancelled') AS cancelled,
       ROUND(100.0*SUM(o.status='cancelled')/COUNT(*),1) AS rate_pct,
       SUM(CASE WHEN o.status='cancelled' THEN o.order_value ELSE 0 END) AS value_lost
FROM orders o JOIN stores s ON s.store_code=o.store_code
LEFT JOIN customers c ON c.customer_id=o.customer_id
WHERE o.order_date>='2026-10-01' GROUP BY 1 ORDER BY 1;

-- E4: opening dates of stores below the line in Period 2.
SELECT s.store_name, s.date_opened, COUNT(o.order_id) AS period2_orders
FROM stores s LEFT JOIN orders o ON o.store_code=s.store_code AND o.order_date>='2026-10-01'
GROUP BY s.store_code HAVING COUNT(o.order_id)<20 ORDER BY s.store_code;

-- E5: mean rating per period over rated delivered orders.
SELECT CASE WHEN order_date<='2026-09-30' THEN 1 ELSE 2 END AS period,
       COUNT(rating) AS rated, ROUND(AVG(rating),2) AS mean_rating
FROM orders WHERE status='delivered' GROUP BY 1 ORDER BY 1;

-- E6: cancelled orders that have a delivery date.
SELECT COUNT(*) AS cancelled_with_delivery_date FROM orders
WHERE status='cancelled' AND delivery_date IS NOT NULL;

-- E7: each dark store in Period 2, website orders against other orders (supports MEMO.md; not yet on the fact sheet).
SELECT s.store_name, CASE WHEN c.sign_up_channel='website' THEN 'website' ELSE 'other' END AS grp,
       COUNT(*) AS orders, SUM(o.status='cancelled') AS cancelled,
       ROUND(100.0*SUM(o.status='cancelled')/COUNT(*),1) AS rate_pct
FROM orders o JOIN stores s ON s.store_code=o.store_code
LEFT JOIN customers c ON c.customer_id=o.customer_id
WHERE s.store_type='Dark Store' AND o.order_date>='2026-10-01'
GROUP BY 1,2 ORDER BY 1,2;
