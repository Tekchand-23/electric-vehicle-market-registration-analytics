USE electric_vehicle_analytics;

SELECT
    COUNT(*) AS total_rows,
    SUM(electric_range IS NULL) AS null_electric_range,
    SUM(legislative_district IS NULL) AS null_legislative_district,
    SUM(postal_code IS NULL) AS null_postal_code,
    SUM(city IS NULL) AS null_city,
    SUM(county IS NULL) AS null_county
FROM ev_population;


SELECT
    MIN(electric_range) AS min_electric_range,
    MAX(electric_range) AS max_electric_range,
    MIN(model_year) AS min_model_year,
    MAX(model_year) AS max_model_year
FROM ev_population;



SELECT COUNT(*) AS total_rows
FROM ev_population_size_history;

SELECT
    MIN(date) AS first_date,
    MAX(date) AS last_date,
    COUNT(DISTINCT date) AS unique_dates
FROM ev_population_size_history;

SELECT
    COUNT(*) AS total_rows,
    SUM(
        phev_count + bev_count <> ev_total
    ) AS incorrect_totals
FROM ev_population_size_history;



SELECT
    (SELECT ev_total
     FROM ev_population_size_history
     ORDER BY date DESC
     LIMIT 1) AS latest_historical_total,

    (SELECT COUNT(*)
     FROM ev_population) AS population_records;
     
     SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'electric_vehicle_analytics'
  AND CONSTRAINT_NAME = 'PRIMARY';
     
     SHOW CREATE TABLE ev_population_size_history;