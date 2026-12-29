-- Registered customers who never ordered.
-- NOT IN version returns: 0
-- Why it differs: orders.customer_id is NULL for unregistered buyers. Comparing with a NULL
-- gives unknown, so NOT IN is never true and every customer is dropped.
SELECT COUNT(*) AS not_in_count FROM customers
WHERE customer_id NOT IN (SELECT customer_id FROM orders);

-- Correct count
SELECT COUNT(*) AS corrected_count FROM customers c
WHERE NOT EXISTS (SELECT 1 FROM orders o WHERE o.customer_id=c.customer_id);
