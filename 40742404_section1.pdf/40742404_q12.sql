-- Dynamic hour-by-hour analysis based on actual order patterns
WITH hourly_orders AS (
    SELECT 
        DAYNAME(order_date) AS day,
        HOUR(order_date) AS hour,
        COUNT(*) AS order_count
    FROM orders 
    WHERE order_date IS NOT NULL
    GROUP BY DAYNAME(order_date), HOUR(order_date)
),
busy_hours AS (
    SELECT DISTINCT hour
    FROM hourly_orders
    WHERE order_count >= (SELECT AVG(order_count) FROM hourly_orders)
    ORDER BY hour
)
SELECT 
    day,
    SUM(CASE WHEN hour IN (SELECT hour FROM busy_hours) THEN order_count ELSE 0 END) AS total_busy_hours,
    GROUP_CONCAT(CONCAT(LPAD(hour, 2, '0'), '00:', order_count) ORDER BY hour SEPARATOR ', ') AS hourly_breakdown
FROM hourly_orders
GROUP BY day WITH ROLLUP;
