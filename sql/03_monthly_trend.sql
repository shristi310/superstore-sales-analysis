-- ============================================
-- Query 3: Month-over-Month Sales Trend
-- ============================================
-- Reveals seasonality and growth patterns

SELECT
    strftime('%Y', "Order Date")                   AS year,
    strftime('%m', "Order Date")                   AS month,
    strftime('%Y-%m', "Order Date")                AS year_month,
    COUNT(DISTINCT "Order ID")                     AS total_orders,
    ROUND(SUM(Sales), 2)                           AS monthly_revenue,
    ROUND(SUM(Profit), 2)                          AS monthly_profit
FROM superstore
GROUP BY year_month
ORDER BY year_month ASC;

-- Bonus: Year-over-year comparison
SELECT
    strftime('%Y', "Order Date")   AS year,
    ROUND(SUM(Sales), 2)           AS annual_revenue,
    ROUND(SUM(Profit), 2)          AS annual_profit,
    COUNT(DISTINCT "Order ID")     AS total_orders
FROM superstore
GROUP BY year
ORDER BY year ASC;
