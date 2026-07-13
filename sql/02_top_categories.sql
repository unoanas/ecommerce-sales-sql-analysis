-- =====================================================================
-- 02 — Top 10 Categories by Revenue                  [Tier 1: Aggregation]
-- Q: Which product categories drive the most revenue?
-- =====================================================================
SELECT
    COALESCE(t.product_category_name_english, p.product_category_name) AS category,
    ROUND(SUM(oi.price), 2)          AS revenue,
    COUNT(DISTINCT oi.order_id)      AS orders
FROM order_items oi
JOIN orders   o ON oi.order_id  = o.order_id
JOIN products p ON oi.product_id = p.product_id
LEFT JOIN category_translation t ON p.product_category_name = t.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY 1
ORDER BY revenue DESC
LIMIT 10;

-- Insight: health_beauty, watches_gifts, and bed_bath_table lead on revenue,
-- but watches_gifts earns #2 on far fewer orders (5.5K vs 9.3K) — a premium,
-- high-value category — while bed_bath_table is a high-volume, low-basket play.