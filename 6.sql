USE HNG_Ride;

SELECT 
    r.rider_id,
    r.name AS rider_name,
    COUNT(DISTINCT rd.ride_id) AS total_rides
FROM rraws r
JOIN r_raws rd ON r.rider_id = rd.rider_id
JOIN praws p ON rd.ride_id = p.ride_id
WHERE p.amount > 0  -- Only completed rides
GROUP BY r.rider_id, r.name
HAVING 
    COUNT(DISTINCT rd.ride_id) > 10
    AND SUM(CASE WHEN LOWER(p.method) = 'cash' THEN 1 ELSE 0 END) = 0
ORDER BY total_rides DESC;

SELECT DISTINCT method FROM praws;
