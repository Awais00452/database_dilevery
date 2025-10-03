-- Dynamically find all users with duplicate names (same first and last name)
WITH duplicate_names AS (
    SELECT first_name, last_name
    FROM users
    WHERE first_name IS NOT NULL AND last_name IS NOT NULL
    GROUP BY first_name, last_name
    HAVING COUNT(*) > 1
)
SELECT 
    u1.id AS id1, 
    u2.id AS id2, 
    u1.first_name, 
    u1.last_name,
    CASE 
        WHEN u1.registration_date IS NOT NULL AND u2.registration_date IS NOT NULL
        THEN DATEDIFF(u2.registration_date, u1.registration_date)
        ELSE NULL
    END AS days_between_registrations
FROM users u1
INNER JOIN users u2 ON u1.first_name = u2.first_name 
                   AND u1.last_name = u2.last_name 
                   AND u1.id < u2.id
INNER JOIN duplicate_names dn ON u1.first_name = dn.first_name 
                              AND u1.last_name = dn.last_name
ORDER BY u1.first_name, u1.last_name, u1.id;
