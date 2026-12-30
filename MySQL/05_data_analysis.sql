USE electric_vehicle_analytics;

SELECT COUNT(*) AS total_registered_vehicles
FROM ev_population;

## EV Registration by state
SELECT
    state,
    COUNT(*) AS total_vehicles
FROM ev_population
GROUP BY state
ORDER BY total_vehicles DESC;

## EV Registration by make
SELECT
    make,
    COUNT(*) AS total_vehicles
FROM ev_population
GROUP BY make
ORDER BY total_vehicles DESC;

## EV type distribution
SELECT
    electric_vehicle_type,
    COUNT(*) AS total_vehicles
FROM ev_population
GROUP BY electric_vehicle_type
ORDER BY total_vehicles DESC;

## Model Year Trend
SELECT
    model_year,
    COUNT(*) AS total_vehicles
FROM ev_population
GROUP BY model_year
ORDER BY model_year;

## Most Common EV Models
SELECT
    make,
    model,
    COUNT(*) AS total_vehicles
FROM ev_population
GROUP BY make, model
ORDER BY total_vehicles DESC;

## County-level analysis
SELECT
    county,
    COUNT(*) AS total_vehicles
FROM ev_population
GROUP BY county
ORDER BY total_vehicles DESC
LIMIT 10;

## City-level analysis
SELECT
    city,
    COUNT(*) AS total_vehicles
FROM ev_population
GROUP BY city
ORDER BY total_vehicles DESC
LIMIT 10;

## CAFV Eligibility Analysis
SELECT
    cafv_eligibility,
    COUNT(*) AS total_vehicles
FROM ev_population
GROUP BY cafv_eligibility
ORDER BY total_vehicles DESC;

## percentage distribution
SELECT
    cafv_eligibility,
    COUNT(*) AS total_vehicles,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM ev_population),
        2
    ) AS percentage
FROM ev_population
GROUP BY cafv_eligibility
ORDER BY total_vehicles DESC;

## Average Electric Range by EV Type
SELECT
    electric_vehicle_type,
    ROUND(AVG(electric_range), 2) AS avg_electric_range,
    MIN(electric_range) AS min_electric_range,
    MAX(electric_range) AS max_electric_range
FROM ev_population
WHERE electric_range IS NOT NULL
GROUP BY electric_vehicle_type;

## Manufacturer + EV Type
SELECT
    make,
    electric_vehicle_type,
    COUNT(*) AS total_vehicles
FROM ev_population
GROUP BY make, electric_vehicle_type
ORDER BY make, total_vehicles DESC;

## Top manufacturers by total EV records
SELECT
    make,
    COUNT(*) AS total_vehicles
FROM ev_population
GROUP BY make
ORDER BY total_vehicles DESC
LIMIT 10;

## BEV percentage by manufacturer
SELECT
    make,
    COUNT(*) AS total_vehicles,
    SUM(
        electric_vehicle_type = 'Battery Electric Vehicle (BEV)'
    ) AS bev_vehicles,
    ROUND(
        SUM(
            electric_vehicle_type = 'Battery Electric Vehicle (BEV)'
        ) * 100.0 / COUNT(*),
        2
    ) AS bev_percentage
FROM ev_population
GROUP BY make
HAVING COUNT(*) >= 1000
ORDER BY bev_percentage DESC;

## Average Range by Manufacturer
SELECT
    make,
    COUNT(*) AS total_vehicles,
    ROUND(AVG(electric_range), 2) AS avg_electric_range
FROM ev_population
WHERE electric_range IS NOT NULL
GROUP BY make
HAVING COUNT(*) >= 1000
ORDER BY avg_electric_range DESC;

## Year + EV Type Analysis
SELECT
    model_year,
    electric_vehicle_type,
    COUNT(*) AS total_vehicles
FROM ev_population
GROUP BY model_year, electric_vehicle_type
ORDER BY model_year, electric_vehicle_type;

## BEV share by model year
SELECT
    model_year,
    COUNT(*) AS total_vehicles,
    SUM(
        electric_vehicle_type = 'Battery Electric Vehicle (BEV)'
    ) AS bev_vehicles,
    ROUND(
        SUM(
            electric_vehicle_type = 'Battery Electric Vehicle (BEV)'
        ) * 100.0 / COUNT(*),
        2
    ) AS bev_percentage
FROM ev_population
GROUP BY model_year
ORDER BY model_year;

## Top 10 models within each manufacturer
SELECT
    make,
    model,
    COUNT(*) AS total_vehicles
FROM ev_population
GROUP BY make, model
ORDER BY make, total_vehicles DESC;

## Top 3 models for each manufacturer
WITH model_counts AS (
    SELECT
        make,
        model,
        COUNT(*) AS total_vehicles
    FROM ev_population
    GROUP BY make, model
),
ranked_models AS (
    SELECT
        make,
        model,
        total_vehicles,
        ROW_NUMBER() OVER (
            PARTITION BY make
            ORDER BY total_vehicles DESC
        ) AS model_rank
    FROM model_counts
)
SELECT
    make,
    model,
    total_vehicles,
    model_rank
FROM ranked_models
WHERE model_rank <= 3
ORDER BY make, model_rank;

## Find the most common model overall
SELECT
    make,
    model,
    COUNT(*) AS total_vehicles
FROM ev_population
GROUP BY make, model
HAVING COUNT(*) = (
    SELECT MAX(model_count)
    FROM (
        SELECT COUNT(*) AS model_count
        FROM ev_population
        GROUP BY make, model
    ) AS model_counts
);

## Find manufacturers with only BEV records
SELECT
    make,
    COUNT(*) AS total_vehicles,
    SUM(
        electric_vehicle_type = 'Battery Electric Vehicle (BEV)'
    ) AS bev_vehicles,
    SUM(
        electric_vehicle_type = 'Plug-in Hybrid Electric Vehicle (PHEV)'
    ) AS phev_vehicles
FROM ev_population
GROUP BY make
HAVING phev_vehicles = 0
ORDER BY total_vehicles DESC;

## Manufacturers with only PHEV records
SELECT
    make,
    COUNT(*) AS total_vehicles,
    SUM(
        electric_vehicle_type = 'Battery Electric Vehicle (BEV)'
    ) AS bev_vehicles,
    SUM(
        electric_vehicle_type = 'Plug-in Hybrid Electric Vehicle (PHEV)'
    ) AS phev_vehicles
FROM ev_population
GROUP BY make
HAVING bev_vehicles = 0
ORDER BY total_vehicles DESC;

## Manufacturer + County Analysis
SELECT
    make,
    county,
    COUNT(*) AS total_vehicles
FROM ev_population
WHERE county IS NOT NULL
GROUP BY make, county
ORDER BY make, total_vehicles DESC;

## Top county for each manufacturer
WITH manufacturer_county AS (
    SELECT
        make,
        county,
        COUNT(*) AS total_vehicles
    FROM ev_population
    WHERE county IS NOT NULL
    GROUP BY make, county
),
ranked_counties AS (
    SELECT
        make,
        county,
        total_vehicles,
        ROW_NUMBER() OVER (
            PARTITION BY make
            ORDER BY total_vehicles DESC
        ) AS county_rank
    FROM manufacturer_county
)
SELECT
    make,
    county,
    total_vehicles
FROM ranked_counties
WHERE county_rank = 1
ORDER BY total_vehicles DESC;

## Geographic concentration percentage
WITH manufacturer_county AS (
    SELECT
        make,
        county,
        COUNT(*) AS county_vehicles
    FROM ev_population
    WHERE county IS NOT NULL
    GROUP BY make, county
),
ranked_counties AS (
    SELECT
        make,
        county,
        county_vehicles,
        ROW_NUMBER() OVER (
            PARTITION BY make
            ORDER BY county_vehicles DESC
        ) AS county_rank
    FROM manufacturer_county
),
manufacturer_total AS (
    SELECT
        make,
        COUNT(*) AS total_vehicles
    FROM ev_population
    WHERE county IS NOT NULL
    GROUP BY make
)
SELECT
    r.make,
    r.county,
    r.county_vehicles,
    m.total_vehicles,
    ROUND(
        r.county_vehicles * 100.0 / m.total_vehicles,
        2
    ) AS top_county_percentage
FROM ranked_counties r
JOIN manufacturer_total m
    ON r.make = m.make
WHERE r.county_rank = 1
ORDER BY top_county_percentage DESC;

## Which cities have the highest EV registrations?
SELECT
    city,
    county,
    COUNT(*) AS total_vehicles
FROM ev_population
WHERE city IS NOT NULL
GROUP BY city, county
ORDER BY total_vehicles DESC
LIMIT 10;

## Top cities by EV type
SELECT
    city,
    electric_vehicle_type,
    COUNT(*) AS total_vehicles
FROM ev_population
WHERE city IS NOT NULL
GROUP BY city, electric_vehicle_type
ORDER BY city, total_vehicles DESC;

## BEV vs PHEV by city
SELECT
    city,
    COUNT(*) AS total_vehicles,
    SUM(
        electric_vehicle_type = 'Battery Electric Vehicle (BEV)'
    ) AS bev_vehicles,
    SUM(
        electric_vehicle_type = 'Plug-in Hybrid Electric Vehicle (PHEV)'
    ) AS phev_vehicles
FROM ev_population
WHERE city IS NOT NULL
GROUP BY city
ORDER BY total_vehicles DESC
LIMIT 10;

## BEV percentage by city
SELECT
    city,
    COUNT(*) AS total_vehicles,
    SUM(
        electric_vehicle_type = 'Battery Electric Vehicle (BEV)'
    ) AS bev_vehicles,
    ROUND(
        SUM(
            electric_vehicle_type = 'Battery Electric Vehicle (BEV)'
        ) * 100.0 / COUNT(*),
        2
    ) AS bev_percentage
FROM ev_population
WHERE city IS NOT NULL
GROUP BY city
ORDER BY total_vehicles DESC
LIMIT 10;

## Year-over-Year EV Growth
SELECT
    date,
    ev_total,
    LAG(ev_total) OVER (
        ORDER BY date
    ) AS previous_month_total,
    ev_total - LAG(ev_total) OVER (
        ORDER BY date
    ) AS monthly_change
FROM ev_population_size_history
ORDER BY date;

## Year-over-Year growth
WITH yearly_ev AS (
    SELECT
        YEAR(date) AS year,
        MAX(ev_total) AS ev_total
    FROM ev_population_size_history
    GROUP BY YEAR(date)
),
growth AS (
    SELECT
        year,
        ev_total,
        LAG(ev_total) OVER (
            ORDER BY year
        ) AS previous_year_total
    FROM yearly_ev
)
SELECT
    year,
    ev_total,
    previous_year_total,
    ev_total - previous_year_total AS annual_change,
    ROUND(
        (ev_total - previous_year_total) * 100.0
        / previous_year_total,
        2
    ) AS yoy_growth_percentage
FROM growth
ORDER BY year;

## BEV vs PHEV yearly trend
SELECT
    YEAR(date) AS year,
    MAX(bev_count) AS bev_count,
    MAX(phev_count) AS phev_count,
    MAX(ev_total) AS ev_total,
    ROUND(
        MAX(bev_count) * 100.0 / MAX(ev_total),
        2
    ) AS bev_percentage,
    ROUND(
        MAX(phev_count) * 100.0 / MAX(ev_total),
        2
    ) AS phev_percentage
FROM ev_population_size_history
GROUP BY YEAR(date)
ORDER BY year;

## Which years had the highest monthly EV additions?
WITH monthly_growth AS (
    SELECT
        date,
        ev_total,
        LAG(ev_total) OVER (
            ORDER BY date
        ) AS previous_month_total
    FROM ev_population_size_history
)
SELECT
    date,
    ev_total,
    previous_month_total,
    ev_total - previous_month_total AS monthly_change
FROM monthly_growth
WHERE previous_month_total IS NOT NULL
ORDER BY monthly_change DESC
LIMIT 10;

## Find months where EV population decreased
WITH monthly_growth AS (
    SELECT
        date,
        ev_total,
        LAG(ev_total) OVER (
            ORDER BY date
        ) AS previous_month_total
    FROM ev_population_size_history
)
SELECT
    date,
    ev_total,
    previous_month_total,
    ev_total - previous_month_total AS monthly_change
FROM monthly_growth
WHERE previous_month_total IS NOT NULL
  AND ev_total < previous_month_total
ORDER BY date;

## Average monthly growth by year
WITH monthly_growth AS (
    SELECT
        YEAR(date) AS year,
        ev_total,
        ev_total - LAG(ev_total) OVER (
            ORDER BY date
        ) AS monthly_change
    FROM ev_population_size_history
)
SELECT
    year,
    ROUND(AVG(monthly_change), 2) AS avg_monthly_growth,
    MAX(monthly_change) AS highest_monthly_growth,
    MIN(monthly_change) AS lowest_monthly_growth
FROM monthly_growth
WHERE monthly_change IS NOT NULL
GROUP BY year
ORDER BY year;

## BEV vs PHEV monthly growth
SELECT
    date,
    bev_count,
    phev_count,
    bev_count - LAG(bev_count) OVER (
        ORDER BY date
    ) AS bev_monthly_change,
    phev_count - LAG(phev_count) OVER (
        ORDER BY date
    ) AS phev_monthly_change
FROM ev_population_size_history
ORDER BY date;


SELECT
    MIN(electric_range) AS min_range,
    MAX(electric_range) AS max_range,
    AVG(electric_range) AS avg_range,
    COUNT(electric_range) AS non_null_count
FROM ev_population;