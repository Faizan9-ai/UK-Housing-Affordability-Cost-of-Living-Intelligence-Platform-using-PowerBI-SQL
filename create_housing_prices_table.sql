
USE uk_housing_analytics;

CREATE TABLE housing_prices (
    price_id INT AUTO_INCREMENT PRIMARY KEY,
    price_date DATE,
    region_name VARCHAR(150),
    area_code VARCHAR(50),

    average_price DECIMAL(12,2),
    detached_price DECIMAL(12,2),
    semi_detached_price DECIMAL(12,2),
    terraced_price DECIMAL(12,2),
    flat_price DECIMAL(12,2),

    cash_price DECIMAL(12,2),
    mortgage_price DECIMAL(12,2),

    ftb_price DECIMAL(12,2),
    new_price DECIMAL(12,2),
    old_price DECIMAL(12,2),

    sales_volume INT
);