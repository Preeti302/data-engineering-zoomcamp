-- Sample check
SELECT * FROM green_tripdata_2025_11 LIMIT 5;

-- Trips <= 1 mile in Nov 2025

SELECT COUNT(*) AS short_trips
FROM green_tripdata_2025_11
WHERE lpep_pickup_datetime >= '2025-11-01'
  AND lpep_pickup_datetime < '2025-12-01'
  AND trip_distance <= 1;

 -- pick up day with longest trip distance WHERE trip_distance < 100

SELECT DATE(lpep_pickup_datetime) AS pickup_day
FROM green_tripdata_2025_11
WHERE trip_distance < 100
GROUP BY DATE(lpep_pickup_datetime)
LIMIT 1;

--pickup zone with the largest `total_amount` (sum of all trips) on November 18th, 2025

 SELECT
    z."Zone" AS pickup_zone,
    SUM(t.total_amount) AS total_revenue
FROM green_tripdata_2025_11 t
JOIN taxi_zones z
    ON t."PULocationID" = z."LocationID"
WHERE DATE(t.lpep_pickup_datetime) = '2025-11-18'
GROUP BY z."Zone"
ORDER BY total_revenue DESC
LIMIT 1;

-- drop off zone that had largest tip for passangers picked up in "East Harlem North" in November 2025 

SELECT
    dz."Zone" AS dropoff_zone,
    MAX(t.tip_amount) AS max_tip
FROM green_tripdata_2025_11 t
JOIN taxi_zones pz
    ON t."PULocationID" = pz."LocationID"
JOIN taxi_zones dz
    ON t."DOLocationID" = dz."LocationID"
WHERE pz."Zone" = 'East Harlem North'
  AND t.lpep_pickup_datetime >= '2025-11-01'
  AND t.lpep_pickup_datetime <  '2025-12-01'
GROUP BY dz."Zone"
ORDER BY max_tip DESC
LIMIT 1;
