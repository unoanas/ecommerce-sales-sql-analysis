-- =====================================================================
-- 04 — Order Status Distribution                     [Tier 1: Aggregation]
-- Q: What share of orders are delivered vs canceled/other?
-- Note: window function used over an aggregate to compute the % share.
-- =====================================================================
SELECT
    order_status,
    COUNT(*)                                                  AS order_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2)        AS pct_of_total
FROM orders
GROUP BY order_status
ORDER BY order_count DESC;

-- Insight: 97% of orders reach 'delivered', with cancellations under 1% —
-- a strong fulfillment funnel. This confirms the 'delivered' filter used in
-- the revenue queries captures nearly all realized sales.