SHOW VARIABLES LIKE 'secure_file_priv';

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/EV_Population_Cleaned.csv'
INTO TABLE ev_population
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    vin_1_10,
    county,
    city,
    state,
    postal_code,
    model_year,
    make,
    model,
    electric_vehicle_type,
    cafv_eligibility,
    @electric_range,
    @legislative_district,
    dol_vehicle_id,
    vehicle_location,
    electric_utility,
    geoid_2020
)
SET
    electric_range = NULLIF(@electric_range, ''),
    legislative_district = NULLIF(@legislative_district, '');
    
SELECT COUNT(*) AS total_rows
FROM ev_population;

SELECT 
    COUNT(*) AS total_rows,
    COUNT(DISTINCT dol_vehicle_id) AS unique_vehicle_ids
FROM ev_population;