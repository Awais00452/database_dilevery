-- Section 2: Validation Queries
-- Student: Rana (40742404)

-- Query A: Restaurant ratings summary
SELECT 
    r.name AS restaurant_name,
    COALESCE(ROUND(AVG(CASE WHEN rc.name = 'food_quality' THEN rt.rating_value END), 1), 'No rating available') AS food_quality_avg,
    COALESCE(ROUND(AVG(CASE WHEN rc.name = 'delivery' THEN rt.rating_value END), 1), 'No rating available') AS delivery_avg,
    COALESCE(ROUND(AVG(CASE WHEN rc.name = 'overall_satisfaction' THEN rt.rating_value END), 1), 'No rating available') AS overall_satisfaction_avg,
    COUNT(DISTINCT rt.order_id) AS total_rated_orders
FROM restaurant r
JOIN orders o ON r.id = o.restaurant_id
JOIN order_rating rt ON o.id = rt.order_id
JOIN rating_category rc ON rt.category_id = rc.id
WHERE o.id IN (65, 66, 67, 69, 71, 72, 74)
GROUP BY r.id, r.name
HAVING total_rated_orders > 0
ORDER BY r.name;

-- Query B: Customer rating behavior
SELECT 
    CONCAT(u.first_name, ' ', u.last_name) AS customer_name,
    COUNT(DISTINCT rt.order_id) AS orders_rated,
    ROUND(AVG(rt.rating_value), 1) AS average_rating_given,
    COUNT(CASE WHEN rt.review_comment IS NOT NULL THEN 1 END) AS reviews_written
FROM users u
JOIN orders o ON u.id = o.customer_id
JOIN order_rating rt ON o.id = rt.order_id
WHERE o.id IN (65, 66, 67, 69, 71, 72, 74)
GROUP BY u.id, u.first_name, u.last_name
ORDER BY average_rating_given DESC;

-- Query C: All ratings with details
SELECT 
    CONCAT(u.first_name, ' ', u.last_name) AS customer_name,
    o.id AS order_id,
    r.name AS restaurant_name,
    rc.name AS rating_type,
    rt.rating_value,
    COALESCE(rt.review_comment, 'No review') AS review_comment,
    DATE(rt.created_at) AS review_date
FROM order_rating rt
JOIN orders o ON rt.order_id = o.id
JOIN users u ON o.customer_id = u.id
JOIN restaurant r ON o.restaurant_id = r.id
JOIN rating_category rc ON rt.category_id = rc.id
ORDER BY rt.created_at DESC, o.id, rc.id;
