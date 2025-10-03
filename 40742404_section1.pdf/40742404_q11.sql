-- Find the order with the highest delivery charge that's above the 75th percentile
WITH delivery_stats AS (
    SELECT 
        PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY delivery_charge) AS q3_delivery_charge
    FROM orders 
    WHERE delivery_charge IS NOT NULL
)
SELECT o.id, o.delivery_charge, r.name 
FROM orders o
INNER JOIN restaurant r ON o.restaurant_id = r.id
CROSS JOIN delivery_stats ds
WHERE o.delivery_charge > ds.q3_delivery_charge
ORDER BY o.delivery_charge DESC 
LIMIT 1;
