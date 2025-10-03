-- Calculate Pearson correlation coefficient between order value and delivery charge
WITH order_stats AS (
    SELECT 
        (total_price + delivery_charge) AS total_order_value,
        delivery_charge,
        COUNT(*) OVER() AS n,
        AVG(total_price + delivery_charge) OVER() AS mean_order_value,
        AVG(delivery_charge) OVER() AS mean_delivery_charge
    FROM orders 
    WHERE total_price IS NOT NULL 
      AND delivery_charge IS NOT NULL
      AND total_price > 0
      AND delivery_charge >= 0
),
correlation_calc AS (
    SELECT 
        SUM((total_order_value - mean_order_value) * (delivery_charge - mean_delivery_charge)) AS numerator,
        SQRT(SUM(POWER(total_order_value - mean_order_value, 2)) * 
             SUM(POWER(delivery_charge - mean_delivery_charge, 2))) AS denominator
    FROM order_stats
)
SELECT 
    'Correlation Analysis' AS analysis_type,
    CASE 
        WHEN denominator = 0 THEN 'No correlation (zero variance)'
        ELSE ROUND(numerator / denominator, 3)
    END AS correlation_coefficient
FROM correlation_calc;
