-- ============================================
-- Query 1: Total Revenue & Profit by Region
-- ============================================
-- Shows which regions generate the most revenue
-- and which are most/least profitable

SELECT
    Region,
    COUNT(DISTINCT "Order ID")          AS total_orders,
    ROUND(SUM(Sales), 2)                AS total_revenue,
    ROUND(SUM(Profit), 2)               AS total_profit,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS profit_margin_pct
FROM superstore
GROUP BY Region
ORDER BY total_revenue DESC;

-- Expected insight: West has highest revenue but check if profit margin is lower
