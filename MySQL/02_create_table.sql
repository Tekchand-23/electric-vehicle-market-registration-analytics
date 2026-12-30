CREATE TABLE ev_population (
    vin_1_10 VARCHAR(10),
    county VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(10),
    postal_code CHAR(5),
    model_year YEAR,
    make VARCHAR(50),
    model VARCHAR(100),
    electric_vehicle_type VARCHAR(100),
    cafv_eligibility VARCHAR(150),
    electric_range INT,
    legislative_district INT,
    dol_vehicle_id BIGINT PRIMARY KEY,
    vehicle_location VARCHAR(100),
    electric_utility VARCHAR(150),
    geoid_2020 VARCHAR(20)
);

show tables;

CREATE TABLE ev_population_size_history (
    date DATE PRIMARY KEY,
    phev_count INT,
    bev_count INT,
    ev_total INT
);

DESCRIBE ev_population;

DESCRIBE ev_population_size_history;

select * from ev_population_size_history;
SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;