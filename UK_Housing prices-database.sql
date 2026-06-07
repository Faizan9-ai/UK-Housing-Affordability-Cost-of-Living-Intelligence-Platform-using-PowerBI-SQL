CREATE DATABASE uk_housing_analytics;
USE uk_housing_analytics;


CREATE TABLE regions (
    region_id INT AUTO_INCREMENT PRIMARY KEY,
    region_name VARCHAR(100) NOT NULL,
    country VARCHAR(50),
    region_type VARCHAR(50)
);

CREATE TABLE rental_prices (
    rental_id INT AUTO_INCREMENT PRIMARY KEY,
    region_id INT,
    year INT,
    month INT,
    avg_monthly_rent DECIMAL(10,2),
    property_type VARCHAR(50),
    FOREIGN KEY (region_id) REFERENCES regions(region_id)
);

CREATE TABLE income_data (
    income_id INT AUTO_INCREMENT PRIMARY KEY,
    region_id INT,
    year INT,
    avg_monthly_income DECIMAL(10,2),
    FOREIGN KEY (region_id) REFERENCES regions(region_id)
);

CREATE TABLE inflation_data (
    inflation_id INT AUTO_INCREMENT PRIMARY KEY,
    year INT,
    month INT,
    inflation_rate DECIMAL(5,2),
    cpi_index DECIMAL(8,2)
);

CREATE TABLE affordability_scores (
    score_id INT AUTO_INCREMENT PRIMARY KEY,
    region_id INT,
    year INT,
    month INT,
    rent_to_income_ratio DECIMAL(6,2),
    affordability_index DECIMAL(6,2),
    risk_level VARCHAR(30),
    FOREIGN KEY (region_id) REFERENCES regions(region_id)
);


CREATE TABLE real_time_indicators (
    indicator_id INT AUTO_INCREMENT PRIMARY KEY,
    indicator_name VARCHAR(100),
    indicator_value DECIMAL(10,2),
    source_name VARCHAR(100),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE forecast_results (
    forecast_id INT AUTO_INCREMENT PRIMARY KEY,
    region_id INT,
    forecast_month DATE,
    predicted_rent DECIMAL(10,2),
    predicted_affordability_index DECIMAL(6,2),
    model_name VARCHAR(50),
    FOREIGN KEY (region_id) REFERENCES regions(region_id)
);



-- retrieving the London borough regions -- 

SELECT * FROM regions;

-- Retriving rental prices -- 

SELECT 
    r.region_name,
    rp.year,
    rp.month,
    rp.avg_monthly_rent,
    rp.property_type
FROM rental_prices rp
JOIN regions r ON rp.region_id = r.region_id; 


-- retrieving rental income data -- 

SELECT 
    r.region_name,
    i.year,
    i.avg_monthly_income
FROM income_data i
JOIN regions r ON i.region_id = r.region_id;  

--  retriving affordability score -- 

SELECT 
    r.region_name,
    a.year,
    a.month,
    a.rent_to_income_ratio,
    a.affordability_index,
    a.risk_level
FROM affordability_scores a
JOIN regions r ON a.region_id = r.region_id
ORDER BY a.affordability_index DESC; 

-- fetching real time indicators data -- 

SELECT * FROM real_time_indicators; 




-- loading housing prices data -- 

SELECT COUNT(*) FROM housing_prices;

SELECT * FROM housing_prices LIMIT 10; 


-- retriving rental income data --
SELECT 
    r.region_name,
    i.year,
    ROUND(i.avg_monthly_income * 12, 2) AS avg_annual_income
FROM income_data i
JOIN regions r ON i.region_id = r.region_id
ORDER BY r.region_name, i.year;

-- calculating housing affordability index -- 

SELECT 
    r.region_name,
    a.year,
    a.month,
    a.rent_to_income_ratio AS price_to_income_ratio,
    a.affordability_index,
    a.risk_level
FROM affordability_scores a
JOIN regions r ON a.region_id = r.region_id
ORDER BY a.year, a.month, a.affordability_index DESC
LIMIT 20; 

-- views -- 
USE uk_housing_analytics;

CREATE VIEW vw_executive_overview AS
SELECT
    region_name,
    YEAR(price_date) AS year,
    MONTH(price_date) AS month,
    AVG(average_price) AS avg_house_price,
    AVG(detached_price) AS avg_detached_price,
    AVG(flat_price) AS avg_flat_price,
    SUM(sales_volume) AS total_sales
FROM housing_prices
GROUP BY region_name, YEAR(price_date), MONTH(price_date);

CREATE VIEW vw_affordability_dashboard AS
SELECT
    r.region_name,
    a.year,
    a.month,
    a.rent_to_income_ratio AS price_to_income_ratio,
    a.affordability_index,
    a.risk_level
FROM affordability_scores a
JOIN regions r ON a.region_id = r.region_id;

CREATE VIEW vw_property_type_analysis AS
SELECT
    region_name,
    YEAR(price_date) AS year,
    AVG(detached_price) AS detached_price,
    AVG(semi_detached_price) AS semi_detached_price,
    AVG(terraced_price) AS terraced_price,
    AVG(flat_price) AS flat_price
FROM housing_prices
GROUP BY region_name, YEAR(price_date);


SHOW FULL TABLES WHERE Table_type = 'VIEW';

USE uk_housing_analytics;


SET SQL_SAFE_UPDATES = 0;

UPDATE real_time_indicators
SET updated_at = NOW();

SET SQL_SAFE_UPDATES = 1;

SELECT indicator_name, updated_at



FROM real_time_indicators;


SELECT DISTINCT year
FROM affordability_scores
ORDER BY year;


