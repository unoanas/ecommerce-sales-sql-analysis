-- =====================================================================
-- 01 — Revenue Overview                              [Tier 1: Aggregation]
-- Q: What is our total revenue, order count, and Average Order Value?
-- =====================================================================
SELECT
    COUNT(DISTINCT oi.order_id)                            AS total_orders,
    ROUND(SUM(oi.price), 2)                                AS total_revenue,
    ROUND(SUM(oi.price) / COUNT(DISTINCT oi.order_id), 2)  AS avg_order_value
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered';

-- Insight: 96.5K delivered orders generated ~R$13.2M in product revenue,
-- at an average order value of R$137 — a high-volume, moderate-basket marketplace.
