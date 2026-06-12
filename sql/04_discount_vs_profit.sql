-- ============================================
-- Query 4: Discount Impact on Profit
-- ============================================
-- THE key insight of this project:
-- Heavy discounts destroy profit margins

-- Profit by discount bucket
SELECT
    CASE
        WHEN Discount = 0          THEN '0% - No discount'
        WHEN Discount <= 0.10      THEN '1-10% discount'
        WHEN Discount <= 0.20      THEN '11-20% discount'
        WHEN Discount <= 0.30      THEN '21-30% discount'
        WHEN Discount <= 0.50      THEN '31-50% discount'
        ELSE                            '51%+ discount'
    END AS discount_bucket,
    COUNT(*)                           AS num_orders,
    ROUND(AVG(Discount) * 100, 1)     AS avg_discount_pct,
    ROUND(SUM(Sales), 2)              AS total_revenue,
    ROUND(SUM(Profit), 2)             AS total_profit,
    ROUND(AVG(Profit), 2)             AS avg_profit_per_order,
    ROUND(SUM(Profit)/SUM(Sales)*100, 2) AS profit_margin_pct
FROM superstore
GROUP BY discount_bucket
ORDER BY avg_discount_pct ASC;

-- By category: which category suffers most from discounts?
SELECT
    Category,
    ROUND(AVG(Discount) * 100, 1)        AS avg_discount_pct,
    ROUND(SUM(Profit), 2)                AS total_profit,
    ROUND(SUM(Profit)/SUM(Sales)*100, 2) AS profit_margin_pct
FROM superstore
GROUP BY Category
ORDER BY profit_margin_pct DESC;
