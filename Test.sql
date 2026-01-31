SELECT 
    MONTH(date) AS month,
    COUNT(DISTINCT user_id) AS MAU
FROM data_test
GROUP BY MONTH(date)
ORDER BY month;

SELECT 
    DATE(date) AS day,
    COUNT(DISTINCT user_id) AS DAU
FROM data_test
GROUP BY DATE(date)
-- having COUNT(DISTINCT user_id) = 483
ORDER BY day;


WITH first_day_users AS (
    SELECT DISTINCT user_id
    FROM data_test
    WHERE DATE(date) = '2023-11-01'
),
second_day_users AS (
    SELECT DISTINCT user_id
    FROM data_test
    WHERE DATE(date) = '2023-11-02'
)
SELECT 
    COUNT(DISTINCT s.user_id) / COUNT(DISTINCT f.user_id) * 100 AS D1_retention
FROM first_day_users f
LEFT JOIN second_day_users s 
    ON f.user_id = s.user_id;
    
    
SELECT 
    COUNT(DISTINCT CASE WHEN view_adverts > 0 THEN user_id END) AS users_with_views,
    COUNT(DISTINCT user_id) AS total_users,
    COUNT(DISTINCT CASE WHEN view_adverts > 0 THEN user_id END) 
        / COUNT(DISTINCT user_id) * 100
     AS conversion_percent
FROM data_test
WHERE MONTH(date) = 11 AND YEAR(date) = 2023;



SELECT 
	SUM(view_adverts) / COUNT(DISTINCT user_id) AS avg_views
FROM data_test
WHERE MONTH(date) = 11;