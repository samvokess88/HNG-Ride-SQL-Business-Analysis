USE HNG_Ride;

EXEC sp_help rraws;
EXEC sp_help r_raws;
EXEC sp_help draws;
EXEC sp_help praws;

USE HNG_Ride;

select * from rraws;
select * from r_raws;
select * from draws;
select * from Praws;

SELECT TOP 10
    d.name AS DriverName,
    r.name AS RiderName,
    rd.pickup_city,
    rd.dropoff_city,
    rd.distance_km,
    p.method AS PaymentMethod,
    rd.fare
FROM r_raws AS rd
JOIN rraws AS r ON rd.rider_id = r.rider_id
JOIN draws AS d ON rd.driver_id = d.driver_id
JOIN praws AS p ON rd.ride_id = p.ride_id
ORDER BY rd.distance_km DESC;