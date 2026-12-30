CREATE DATABASE electric_vehicle_analytics;

USE electric_vehicle_analytics;








SELECT 
    COUNT(*) AS total_rows,
    COUNT(DISTINCT dol_vehicle_id) AS unique_vehicle_ids
FROM ev_population;
