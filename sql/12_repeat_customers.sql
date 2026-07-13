-- =====================================================================
-- 12 — Repeat-Customer Rate                 [Tier 3: FILTER + CTE]
-- Q: What share of customers place more than one order?
-- Note: uses customer_unique_id (the real person), not customer_id
--       (which Olist assigns per order).
-- =====================================================================
WITH cust_orders AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS order_count
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    GROUP BY c.customer_unique_id
)
SELECT
    COUNT(*)                                              AS total_customers,
    COUNT(*) FILTER (WHERE order_count > 1)               AS repeat_customers,
    ROUND(100.0 * COUNT(*) FILTER (WHERE order_count > 1)
          / COUNT(*), 2)                                  AS repeat_rate_pct
FROM cust_orders;

-- Insight: Only 3.1% of customers (2,997 of 96,096) ever place a second order —
-- far below the 20-40% healthy e-commerce benchmark. Retention is the
-- marketplace's biggest weakness and a major growth opportunity.