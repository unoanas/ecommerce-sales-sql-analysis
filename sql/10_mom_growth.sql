-- =====================================================================
-- 10 — Month-over-Month Growth              [Tier 3: LAG window function]
-- Q: What is the month-over-month revenue growth rate?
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
    ROUND(revenue, 2)                                        AS revenue,
    ROUND(LAG(revenue) OVER (ORDER BY month), 2)             AS prev_month,
    ROUND(
        (revenue - LAG(revenue) OVER (ORDER BY month))
        / NULLIF(LAG(revenue) OVER (ORDER BY month), 0) * 100, 1
    )                                                        AS mom_growth_pct
FROM monthly
ORDER BY month;

-- Insight: MoM growth stabilizes from mid-2017 (~15-45%/month). Early spikes
-- (e.g. +1,025,573% in Jan 2017) are artifacts of a near-zero pilot-phase base,
-- and the final month's sharp drop reflects incomplete data — not real trends.