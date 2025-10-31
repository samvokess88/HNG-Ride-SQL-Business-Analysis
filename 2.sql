USE HNG_Ride;

SELECT TOP 10 signup_date FROM rraws;
SELECT TOP 10 pickup_time FROM r_raws;

select * from r_raws;

ALTER TABLE rraws ADD signup_date_clean DATETIME;


SELECT TOP 10 signup_date_clean FROM rraws;
UPDATE rraws
SET signup_date_clean = TRY_CONVERT(datetime, signup_date_clean, 101);

UPDATE rraws
SET signup_date_clean = TRY_CONVERT(datetime, signup_date, 101);

SELECT TOP 10 signup_date, signup_date_clean FROM rraws;

ALTER TABLE r_raws ADD pickup_time_clean DATETIME;

UPDATE r_raws
SET pickup_time_clean = TRY_CONVERT(datetime, pickup_time_clean, 101);

UPDATE r_raws
SET pickup_time_clean = TRY_CONVERT(datetime, pickup_city, 101);

SELECT TOP 10 pickup_city, pickup_time_clean FROM r_raws;

SELECT COUNT(DISTINCT r.rider_id) AS ActiveRiders_2021_to_2024
FROM rraws AS r
JOIN r_raws AS rd ON r.rider_id = rd.rider_id
WHERE YEAR(r.signup_date_clean) = 2021
  AND YEAR(rd.pickup_time_clean) = 2024;

