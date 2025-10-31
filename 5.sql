SELECT DISTINCT status
FROM r_raws;

USE HNG_Ride;

SELECT
    pickup_city,
    COUNT(*) AS total_rides,
    SUM(CASE WHEN LOWER(status) = 'cancelled' THEN 1 ELSE 0 END) AS cancelled_rides,
    ROUND(
        (SUM(CASE WHEN LOWER(status) = 'cancelled' THEN 1 ELSE 0 END) * 100.0) / COUNT(*),
        2
    ) AS cancellation_rate
FROM r_raws
WHERE pickup_city IS NOT NULL
GROUP BY pickup_city
ORDER BY cancellation_rate DESC;

SELECT TOP 1
    pickup_city,
    COUNT(*) AS total_rides,
    SUM(CASE WHEN LOWER(status) = 'cancelled' THEN 1 ELSE 0 END) AS cancelled_rides,
    ROUND(
        (SUM(CASE WHEN LOWER(status) = 'cancelled' THEN 1 ELSE 0 END) * 100.0) / COUNT(*),
        2
    ) AS cancellation_rate
FROM r_raws
WHERE pickup_city IS NOT NULL
GROUP BY pickup_city
ORDER BY cancellation_rate DESC;

SELECT status, COUNT(*) 
FROM r_raws 
GROUP BY status;
