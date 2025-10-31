USE HNG_Ride;

UPDATE r_raws
SET pickup_time_clean = TRY_CONVERT(DATETIME, pickup_time, 120);

SELECT COUNT(*) AS total_rows,
       SUM(CASE WHEN pickup_time_clean IS NOT NULL THEN 1 ELSE 0 END) AS valid_converted_dates
FROM r_raws;

WITH driver_activity AS (
    SELECT
        d.driver_id,
        d.name AS driver_name,
        COUNT(r.ride_id) AS total_rides,
        DATEDIFF(MONTH, MIN(d.signup_date), MAX(r.pickup_time_clean)) AS active_months
    FROM draws d
    JOIN r_raws r ON d.driver_id = r.driver_id
    WHERE r.pickup_time_clean IS NOT NULL
    GROUP BY d.driver_id, d.name, d.signup_date
)
SELECT TOP 5
    driver_name,
    total_rides,
    active_months,
    CASE 
        WHEN active_months = 0 THEN total_rides
        ELSE CAST(total_rides AS FLOAT) / active_months
    END AS avg_monthly_rides
FROM driver_activity
ORDER BY avg_monthly_rides DESC;

----- Checks to be sure of my Output

SELECT TOP 20 pickup_time
FROM r_raws
WHERE pickup_time IS NOT NULL;

UPDATE r_raws
SET pickup_time_clean = TRY_CONVERT(datetime, pickup_time, 120);


UPDATE r_raws
SET pickup_time_clean = TRY_CONVERT(datetime, pickup_time, 101);

UPDATE r_raws
SET pickup_time_clean = TRY_CONVERT(datetime, pickup_time, 103);

SELECT TOP 20 pickup_time, pickup_time_clean
FROM r_raws;

---- Rerun Analysis for Confirmation

WITH driver_activity AS (
    SELECT
        d.driver_id,
        d.name AS driver_name,
        COUNT(r.ride_id) AS total_rides,
        DATEDIFF(MONTH, MIN(d.signup_date), MAX(r.pickup_time_clean)) AS active_months
    FROM draws d
    JOIN r_raws r ON d.driver_id = r.driver_id
    WHERE r.pickup_time_clean IS NOT NULL
    GROUP BY d.driver_id, d.name, d.signup_date
)
SELECT TOP 5
    driver_name,
    total_rides,
    active_months,
    ROUND(
        CASE 
            WHEN active_months = 0 THEN total_rides
            ELSE CAST(total_rides AS FLOAT) / active_months
        END, 2
    ) AS avg_monthly_rides
FROM driver_activity
ORDER BY avg_monthly_rides DESC;
