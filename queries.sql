Select* FROM Logistics01;

SELECT COUNT(*) AS total_deliveries FROM dbo.Logistics01;

SELECT DISTINCT Area FROM dbo.Logistics01;

SELECT 
  SUM(CASE WHEN Pickup_Time IS NULL OR Pickup_Time = '' THEN 1 ELSE 0 END) AS bad_pickup_time,
  SUM(CASE WHEN Delivery_Time IS NULL OR Delivery_Time = '' THEN 1 ELSE 0 END) AS bad_delivery_time
FROM dbo.Logistics01;

SELECT 
  AVG(Delivery_Time) AS average_delivery_minutes
FROM dbo.Logistics01;

SELECT 
  ROUND(100.0 * SUM(CASE WHEN Delivery_Time <= 60 THEN 1 ELSE 0 END) / COUNT(*), 2) AS on_time_percent_60min
FROM dbo.Logistics01;

SELECT 
  Area,
  COUNT(*) AS total_deliveries_in_area,
  ROUND(100.0 * SUM(CASE WHEN Delivery_Time <= 60 THEN 1 ELSE 0 END) / COUNT(*), 2) AS on_time_percent_60min
FROM dbo.Logistics01
GROUP BY Area
ORDER BY on_time_percent_60min DESC;