-- =====================================================================
-- 03 — Monthly Revenue Trend                         [Tier 1: Aggregation]
-- Q: How have revenue and order volume trended month over month?
-- =====================================================================
SELECT
    date_trunc('month', o.order_purchase_timestamp)::date AS month,
    COUNT(DISTINCT oi.order_id)      AS orders,
    ROUND(SUM(oi.price), 2)          AS revenue
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY 1
ORDER BY 1;

-- Insight: Near-zero activity in late 2016 (pilot phase), then steady MoM growth
-- through 2017 (750 orders in Jan -> 4K+ by mid-year). The final month drops
-- sharply due to an incomplete data cutoff, NOT a real decline.