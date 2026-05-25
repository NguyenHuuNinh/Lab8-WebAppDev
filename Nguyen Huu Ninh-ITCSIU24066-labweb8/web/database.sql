CREATE DATABASE IF NOT EXISTS customer_management;
USE customer_management;

CREATE TABLE IF NOT EXISTS customers (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    customer_code VARCHAR(20) UNIQUE NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    status ENUM('ACTIVE', 'INACTIVE') DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

INSERT INTO customers (customer_code, full_name, email, phone, address, status) VALUES
('C001', 'John Doe', 'john.doe@example.com', '+15550101', '123 Main St, New York, NY 10001', 'ACTIVE'),
('C002', 'Jane Smith', 'jane.smith@example.com', '+15550102', '456 Oak Ave, Los Angeles, CA 90001', 'ACTIVE'),
('C003', 'Bob Johnson', 'bob.johnson@example.com', '+15550103', '789 Pine Rd, Chicago, IL 60601', 'ACTIVE'),
('C004', 'Alice Brown', 'alice.brown@example.com', '+15550104', '321 Elm St, Houston, TX 77001', 'INACTIVE'),
('C005', 'Charlie Wilson', 'charlie.wilson@example.com', '+15550105', '654 Maple Dr, Phoenix, AZ 85001', 'ACTIVE')
ON DUPLICATE KEY UPDATE
    full_name = VALUES(full_name),
    email = VALUES(email),
    phone = VALUES(phone),
    address = VALUES(address),
    status = VALUES(status);
