-- =====================================================================
-- 06 — Revenue by Customer State                     [Tier 2: Joins]
-- Q: Which states generate the most revenue, and how big are their baskets?
-- =====================================================================
SELECT
    c.customer_state                                      AS state,
    COUNT(DISTINCT o.order_id)                            AS orders,
    ROUND(SUM(oi.price), 2)                               AS revenue,
    ROUND(SUM(oi.price) / COUNT(DISTINCT o.order_id), 2)  AS avg_order_value
FROM order_items oi
JOIN orders    o ON oi.order_id    = o.order_id
JOIN customers c ON o.customer_id  = c.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY revenue DESC;

-- Insight: SP drives ~38% of revenue (R$5.1M) and 3x the orders of any other
-- state, but has the LOWEST AOV (R$125). Smaller/distant states like BA and PE
-- spend more per order (R$150+) — volume vs basket-size trade-off by geography.
