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