ALTER TABLE praws ADD paid_date_clean DATETIME;
UPDATE praws
SET paid_date_clean = TRY_CONVERT(datetime, paid_date, 101);
SELECT TOP 10 paid_date, paid_date_clean FROM praws;

-- Quarterly Revenue from 2021–2024
SELECT 
    YEAR(p.paid_date_clean) AS Year,
    DATEPART(QUARTER, p.paid_date_clean) AS Quarter,
    SUM(p.amount) AS Total_Revenue
FROM praws AS p
JOIN r_raws AS r
    ON p.ride_id = r.ride_id
WHERE p.amount > 0
  AND p.paid_date_clean BETWEEN '2021-06-01' AND '2024-12-31'
GROUP BY YEAR(p.paid_date_clean), DATEPART(QUARTER, p.paid_date_clean)
ORDER BY Year, Quarter;

WITH QuarterlyRevenue AS (
    SELECT 
        YEAR(p.paid_date_clean) AS Year,
        DATEPART(QUARTER, p.paid_date_clean) AS Quarter,
        SUM(p.amount) AS Total_Revenue
    FROM praws AS p
    JOIN r_raws AS r
        ON p.ride_id = r.ride_id
    WHERE p.amount > 0
      AND p.paid_date_clean BETWEEN '2021-06-01' AND '2024-12-31'
    GROUP BY YEAR(p.paid_date_clean), DATEPART(QUARTER, p.paid_date_clean)
)
SELECT 
    curr.Year,
    curr.Quarter,
    curr.Total_Revenue,
    prev.Total_Revenue AS Prev_Year_Revenue,
    ROUND(
        ((curr.Total_Revenue - prev.Total_Revenue) / NULLIF(prev.Total_Revenue, 0)) * 100, 
        2
    ) AS YoY_Growth_Percentage
FROM QuarterlyRevenue curr
LEFT JOIN QuarterlyRevenue prev
    ON curr.Quarter = prev.Quarter
    AND curr.Year = prev.Year + 1
ORDER BY YoY_Growth_Percentage DESC;

