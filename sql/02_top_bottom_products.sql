-- ============================================
-- Query 2: Top 10 & Bottom 10 Products by Profit
-- ============================================
-- Identifies star products and loss-makers

-- Top 10 most profitable products
SELECT
    "Product Name",
    "Sub-Category",
    ROUND(SUM(Sales), 2)   AS total_revenue,
    ROUND(SUM(Profit), 2)  AS total_profit,
    COUNT(*)               AS times_ordered
FROM superstore
GROUP BY "Product Name", "Sub-Category"
ORDER BY total_profit DESC
LIMIT 10;

-- Bottom 10 least profitable products (loss-makers)
SELECT
    "Product Name",
    "Sub-Category",
    ROUND(SUM(Sales), 2)   AS total_revenue,
    ROUND(SUM(Profit), 2)  AS total_profit,
    COUNT(*)               AS times_ordered
FROM superstore
GROUP BY "Product Name", "Sub-Category"
ORDER BY total_profit ASC
LIMIT 10;

-- Key insight: Some products with high revenue still lose money!
