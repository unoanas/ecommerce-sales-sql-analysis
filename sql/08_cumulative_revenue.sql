-- =====================================================================
-- 08 — Cumulative Revenue by Month          [Tier 3: Window functions]
-- Q: What does the running total of revenue look like over time?
-- =====================================================================
WITH monthly AS (
    SELECT
        date_trunc('month', o.order_purchase_timestamp)::date AS month,
        SUM(oi.price) AS revenue
    FROM order_items oi
    JOIN orders o ON oi.order_id = o.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY 1
)
SELECT
    month,
    ROUND(revenue, 2)                                  AS monthly_revenue,
    ROUND(SUM(revenue) OVER (ORDER BY month), 2)       AS cumulative_revenue
FROM monthly
ORDER BY month;

-- Insight: Cumulative revenue crosses R$3M by Aug 2017 and accelerates toward
-- ~R$13M total, showing the marketplace scaled fast through 2017 after a near-
-- dormant 2016 pilot phase.