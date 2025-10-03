-- Find top customers by order frequency and spending across all postcodes
WITH postcode_stats AS (
    SELECT 
        a.post_code,
        COUNT(DISTINCT o.id) as total_orders,
        COUNT(DISTINCT o.user_id) as unique_customers,
        AVG(o.total_price + o.delivery_charge) as avg_order_value
    FROM address a
    INNER JOIN users u ON u.main_address_id = a.id
    INNER JOIN orders o ON u.id = o.user_id
    GROUP BY a.post_code
    HAVING total_orders >= 10  -- Only include active postcodes
),
top_postcodes AS (
    SELECT post_code 
    FROM postcode_stats 
    ORDER BY total_orders DESC 
    LIMIT 5  -- Top 5 most active postcodes
)
SELECT 
    a.post_code, 
    u.first_name, 
    u.last_name, 
    COUNT(*) AS orders, 
    ROUND(AVG(o.total_price + o.delivery_charge), 2) AS 'average_order_value',
    ROUND(SUM(o.total_price + o.delivery_charge), 2) AS 'total_spend'
FROM users u
INNER JOIN address a ON u.main_address_id = a.id
INNER JOIN orders o ON u.id = o.user_id
WHERE a.post_code IN (SELECT post_code FROM top_postcodes)
GROUP BY a.post_code, u.first_name, u.last_name
HAVING orders >= 3  -- Only customers with multiple orders
ORDER BY a.post_code, orders DESC;
