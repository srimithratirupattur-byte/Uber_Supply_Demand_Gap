SELECT * 
FROM Uber_Demand_Supply
LIMIT 10;

SELECT COUNT(*) AS Total_Requests
FROM Uber_Demand_Supply;

SELECT pickup_point, COUNT(*) AS Total_Requests
FROM Uber_Demand_Supply
GROUP BY pickup_point;

SELECT "Status", COUNT(*) AS Total_Requests
FROM Uber_Demand_Supply
GROUP BY "Status";

SELECT
    strftime('%H', request_timestam) AS Request_Hour,
    COUNT(*) AS Total_Requests
FROM Uber_Demand_Supply
GROUP BY Request_Hour
ORDER BY Request_Hour;

SELECT
    CASE
        WHEN CAST(strftime('%H', request_timestam) AS INTEGER) BETWEEN 5 AND 9 THEN 'Morning Rush'
        WHEN CAST(strftime('%H', request_timestam) AS INTEGER) BETWEEN 10 AND 16 THEN 'Daytime'
        WHEN CAST(strftime('%H', request_timestam) AS INTEGER) BETWEEN 17 AND 21 THEN 'Evening Rush'
        ELSE 'Night'
    END AS Time_Slot,
    COUNT(*) AS Total_Requests
FROM Uber_Demand_Supply
GROUP BY Time_Slot
ORDER BY Total_Requests DESC;

SELECT
    pickup_point,
    status,
    COUNT(*) AS Total_Requests
FROM Uber_Demand_Supply
GROUP BY pickup_point, status
ORDER BY pickup_point, status;

SELECT
    ROUND(100.0 * SUM(CASE WHEN status = 'Trip Completed' THEN 1 ELSE 0 END) / COUNT(*), 2) AS Completion_Percentage,
    ROUND(100.0 * SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(*), 2) AS Cancellation_Percentage,
    ROUND(100.0 * SUM(CASE WHEN status = 'No Cars Available' THEN 1 ELSE 0 END) / COUNT(*), 2) AS No_Cars_Percentage
FROM Uber_Demand_Supply;

SELECT
    pickup_point,
    COUNT(*) AS Cancelled_Requests
FROM Uber_Demand_Supply
WHERE status = 'Cancelled'
GROUP BY pickup_point
ORDER BY Cancelled_Requests DESC;

SELECT
    pickup_point,
    COUNT(*) AS No_Cars_Requests
FROM Uber_Demand_Supply
WHERE status = 'No Cars Available'
GROUP BY pickup_point
ORDER BY No_Cars_Requests DESC;


