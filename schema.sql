CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(120) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    tariff_type ENUM('DOMESTIC', 'COMMERCIAL') NOT NULL
);

CREATE TABLE meters (
    meter_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    serial_number VARCHAR(50) UNIQUE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE tariff_slabs (
    slab_id INT PRIMARY KEY AUTO_INCREMENT,
    tariff_type ENUM('DOMESTIC', 'COMMERCIAL') NOT NULL,
    min_units INT NOT NULL,
    max_units INT,
    rate_per_unit DECIMAL(6, 2) NOT NULL
);

CREATE TABLE meter_readings (
    reading_id INT PRIMARY KEY AUTO_INCREMENT,
    meter_id INT NOT NULL,
    billing_month DATE NOT NULL,
    units_consumed INT NOT NULL,
    FOREIGN KEY (meter_id) REFERENCES meters(meter_id)
);

CREATE TABLE invoices (
    invoice_id INT PRIMARY KEY AUTO_INCREMENT,
    reading_id INT UNIQUE NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    status ENUM('UNPAID', 'PAID') DEFAULT 'UNPAID',
    generated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (reading_id) REFERENCES meter_readings(reading_id)
);
