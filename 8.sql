SELECT TOP 10
    d.driver_id,
    d.name,
    COUNT(r.ride_id) AS total_rides,
    AVG(d.rating) AS average_rating,
    (SUM(CASE WHEN r.status = 'Cancelled' THEN 1 ELSE 0 END) * 100.0 / COUNT(r.ride_id)) AS cancellation_rate
FROM 
    r_raws r
JOIN 
    draws d ON r.driver_id = d.driver_id
GROUP BY 
    d.driver_id, d.name
HAVING 
    COUNT(r.ride_id) >= 30
    AND AVG(d.rating) >= 4.5
    AND (SUM(CASE WHEN r.status = 'Cancelled' THEN 1 ELSE 0 END) * 100.0 / COUNT(r.ride_id)) < 5
ORDER BY 
    average_rating DESC,
    total_rides DESC;

select * from rraws;
select * from r_raws;
select * from draws;
select * from Praws;
