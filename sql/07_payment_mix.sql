-- =====================================================================
-- 07 — Payment Type Mix                              [Tier 2: Joins]
-- Q: How do customers pay, and how many installments do they use?
-- =====================================================================
SELECT
    payment_type,
    COUNT(*)                                              AS payment_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2)    AS pct_of_total,
    ROUND(AVG(payment_installments), 2)                  AS avg_installments,
    ROUND(SUM(payment_value), 2)                         AS total_value
FROM order_payments
GROUP BY payment_type
ORDER BY payment_count DESC;

-- Insight: Credit card drives 74% of payments and averages 3.5 installments —
-- reflecting Brazil's 'parcelamento' culture, where installments enable larger
-- purchases. Boleto (bank slip) at 19% shows a sizable cash-preferring segment.
