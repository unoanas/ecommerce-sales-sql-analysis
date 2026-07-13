-- =====================================================================
-- 05 — Average Review Score by Category              [Tier 2: Joins]
-- Q: Which categories make customers happiest (and least happy)?
-- Note: score is per order; a review is attributed to each category the
--       order contains. HAVING filters out tiny-sample categories.
-- =====================================================================
SELECT
    COALESCE(t.product_category_name_english, p.product_category_name) AS category,
    ROUND(AVG(r.review_score), 2)   AS avg_review_score,
    COUNT(DISTINCT r.review_id)     AS review_count
FROM order_reviews r
JOIN order_items oi ON r.order_id  = oi.order_id
JOIN products    p  ON oi.product_id = p.product_id
LEFT JOIN category_translation t ON p.product_category_name = t.product_category_name
GROUP BY 1
HAVING COUNT(DISTINCT r.review_id) >= 100
ORDER BY avg_review_score DESC;

-- Insight: Books score highest (~4.4), while the lowest-rated categories are
-- office_furniture (3.49), fashion_male_clothing (3.64), and fixed_telephony
-- (3.68) — bulky or delivery-sensitive goods, foreshadowing the delivery/review
-- link proven in Q11.
