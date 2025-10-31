USE HNG_Ride;

WITH city_revenue AS (
    SELECT
        d.driver_id,
        d.name AS driver_name,
        r.pickup_city,
        SUM(p.amount) AS total_revenue
    FROM draws d
    JOIN r_raws r ON d.driver_id = r.driver_id
    JOIN praws p ON r.ride_id = p.ride_id
    WHERE 
        p.amount > 0  -- completed rides only
        AND TRY_CONVERT(DATETIME, p.paid_date, 120) BETWEEN '2021-06-01' AND '2024-12-31'
        AND r.pickup_city IS NOT NULL
    GROUP BY 
        d.driver_id, d.name, r.pickup_city
)
, ranked_drivers AS (
    SELECT
        pickup_city,
        driver_name,
        total_revenue,
        ROW_NUMBER() OVER (PARTITION BY pickup_city ORDER BY total_revenue DESC) AS city_rank
    FROM city_revenue
)
SELECT 
    pickup_city,
    driver_name,
    total_revenue
FROM ranked_drivers
WHERE city_rank <= 3
ORDER BY pickup_city, total_revenue DESC;
