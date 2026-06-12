-- ============================================
-- Query 5: Customer Segment Analysis
-- ============================================
-- Which customer type is most valuable?

SELECT
    Segment,
    COUNT(DISTINCT "Customer ID")          AS unique_customers,
    COUNT(DISTINCT "Order ID")             AS total_orders,
    ROUND(SUM(Sales), 2)                   AS total_revenue,
    ROUND(SUM(Profit), 2)                  AS total_profit,
    ROUND(AVG(Sales), 2)                   AS avg_order_value,
    ROUND(SUM(Sales) / COUNT(DISTINCT "Customer ID"), 2) AS revenue_per_customer
FROM superstore
GROUP BY Segment
ORDER BY total_revenue DESC;

-- Segment + Region cross: find the best combination
SELECT
    Segment,
    Region,
    ROUND(SUM(Sales), 2)   AS total_revenue,
    ROUND(SUM(Profit), 2)  AS total_profit
FROM superstore
GROUP BY Segment, Region
ORDER BY total_profit DESC
LIMIT 10;
