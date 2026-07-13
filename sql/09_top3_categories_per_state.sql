-- =====================================================================
-- 09 — Top 3 Categories per State           [Tier 3: Window + CTE]
-- Q: Within each state, what are the three highest-revenue categories?
-- =====================================================================
WITH cat_state AS (
    SELECT
        c.customer_state AS state,
        COALESCE(t.product_category_name_english, p.product_category_name) AS category,
        SUM(oi.price) AS revenue
    FROM order_items oi
    JOIN orders    o ON oi.order_id   = o.order_id
    JOIN customers c ON o.customer_id = c.customer_id
    JOIN products  p ON oi.product_id = p.product_id
    LEFT JOIN category_translation t ON p.product_category_name = t.product_category_name
    WHERE o.order_status = 'delivered'
    GROUP BY 1, 2
),
ranked AS (
    SELECT
        state, category, revenue,
        RANK() OVER (PARTITION BY state ORDER BY revenue DESC) AS rnk
    FROM cat_state
)
SELECT state, category, ROUND(revenue, 2) AS revenue, rnk
FROM ranked
WHERE rnk <= 3
ORDER BY state, rnk;

-- Insight: The same categories (health_beauty, watches_gifts, computers_accessories)
-- top the ranking across most states — demand is largely uniform nationally,
-- supporting a centralized merchandising strategy over regional customization.