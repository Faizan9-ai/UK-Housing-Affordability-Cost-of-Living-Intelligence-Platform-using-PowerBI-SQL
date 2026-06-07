
USE uk_housing_analytics;

CREATE OR REPLACE VIEW vw_executive_overview AS
SELECT
    hp.region_name,
    YEAR(hp.price_date) AS year,
    MONTH(hp.price_date) AS month,
    AVG(hp.average_price) AS avg_house_price,
    AVG(hp.detached_price) AS avg_detached_price,
    AVG(hp.flat_price) AS avg_flat_price,
    SUM(hp.sales_volume) AS total_sales
FROM housing_prices hp
GROUP BY hp.region_name, YEAR(hp.price_date), MONTH(hp.price_date);

CREATE OR REPLACE VIEW vw_affordability_dashboard AS
SELECT
    r.region_name,
    a.year,
    a.month,
    a.rent_to_income_ratio AS price_to_income_ratio,
    a.affordability_index,
    a.risk_level
FROM affordability_scores a
JOIN regions r ON a.region_id = r.region_id;

CREATE OR REPLACE VIEW vw_property_type_analysis AS
SELECT
    region_name,
    YEAR(price_date) AS year,
    AVG(detached_price) AS detached_price,
    AVG(semi_detached_price) AS semi_detached_price,
    AVG(terraced_price) AS terraced_price,
    AVG(flat_price) AS flat_price
FROM housing_prices
GROUP BY region_name, YEAR(price_date);