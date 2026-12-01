-- =========================================================
-- Project: Mobile Recharge Management System
-- Database: Mobile_Recharge
-- DBMS: MySQL 8.0+
-- Description: Customer, operator, plan and recharge management
-- =========================================================

CREATE DATABASE IF NOT EXISTS Mobile_Recharge;
USE Mobile_Recharge;

-- =========================================================
-- 1. TABLE CREATION
-- =========================================================

CREATE TABLE IF NOT EXISTS customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_gender
        CHECK (gender IN ('Male', 'Female', 'Other'))
);

CREATE TABLE IF NOT EXISTS operators (
    operator_id INT AUTO_INCREMENT PRIMARY KEY,
    operator_name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE IF NOT EXISTS mobile_numbers (
    mobile_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    operator_id INT NOT NULL,
    mobile_number VARCHAR(15) UNIQUE NOT NULL,
    CONSTRAINT fk_mobile_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT fk_mobile_operator
        FOREIGN KEY (operator_id) REFERENCES operators(operator_id)
);

CREATE TABLE IF NOT EXISTS recharge_plans (
    plan_id INT AUTO_INCREMENT PRIMARY KEY,
    operator_id INT NOT NULL,
    plan_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    validity INT NOT NULL,
    data_limit VARCHAR(50),
    CONSTRAINT fk_plan_operator
        FOREIGN KEY (operator_id) REFERENCES operators(operator_id),
    CONSTRAINT chk_plan_price CHECK (price > 0),
    CONSTRAINT chk_plan_validity CHECK (validity > 0)
);

CREATE TABLE IF NOT EXISTS recharges (
    recharge_id INT AUTO_INCREMENT PRIMARY KEY,
    mobile_id INT NOT NULL,
    plan_id INT NOT NULL,
    recharge_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'SUCCESS',
    CONSTRAINT fk_recharge_mobile
        FOREIGN KEY (mobile_id) REFERENCES mobile_numbers(mobile_id),
    CONSTRAINT fk_recharge_plan
        FOREIGN KEY (plan_id) REFERENCES recharge_plans(plan_id),
    CONSTRAINT chk_recharge_status
        CHECK (status IN ('SUCCESS', 'FAILED', 'PENDING'))
);

-- =========================================================
-- 2. SAMPLE DATA
-- =========================================================

INSERT INTO customers (customer_name, email, password, gender) VALUES
('Kiran', 'kiran@example.com', 'demo_password_1', 'Male'),
('Rahul', 'rahul@example.com', 'demo_password_2', 'Male'),
('Priya', 'priya@example.com', 'demo_password_3', 'Female'),
('Sneha', 'sneha@example.com', 'demo_password_4', 'Female'),
('Arjun', 'arjun@example.com', 'demo_password_5', 'Male');

INSERT INTO operators (operator_name) VALUES
('Jio'),
('Airtel'),
('Vi'),
('BSNL');

INSERT INTO mobile_numbers (customer_id, operator_id, mobile_number) VALUES
(1, 1, '9876543210'),
(2, 2, '9876543211'),
(3, 3, '9876543212'),
(4, 1, '9876543213'),
(5, 4, '9876543214');

INSERT INTO recharge_plans
(operator_id, plan_name, price, validity, data_limit) VALUES
(1, 'Jio Basic', 199.00, 28, '1.5GB/day'),
(1, 'Jio Premium', 299.00, 28, '2GB/day'),
(2, 'Airtel Basic', 199.00, 28, '1GB/day'),
(3, 'Vi Unlimited', 249.00, 28, '1.5GB/day'),
(4, 'BSNL Value', 187.00, 28, '2GB/day');

INSERT INTO recharges (mobile_id, plan_id, status) VALUES
(1, 1, 'SUCCESS'),
(2, 3, 'SUCCESS'),
(3, 4, 'FAILED'),
(4, 2, 'SUCCESS'),
(5, 5, 'PENDING');

-- =========================================================
-- 3. INSERT, UPDATE AND DELETE
-- =========================================================

-- Example INSERT:
 INSERT INTO customers (customer_name, email, password, gender)
 VALUES ('Example Customer', 'example@example.com', 'demo_password', 'Other');

-- Example UPDATE:
UPDATE customers
SET customer_name = 'Updated Name'
WHERE customer_id = 1;

-- Example DELETE:
-- Delete a child recharge before deleting any referenced parent row.

DELETE FROM recharges WHERE recharge_id = 5;

-- =========================================================
-- 4. SELECT QUERIES
-- =========================================================

-- Display all customers
SELECT * FROM customers;

-- Display selected columns
SELECT customer_name, email
FROM customers;

-- WHERE
SELECT *
FROM recharge_plans
WHERE price > 200;

-- AND
SELECT *
FROM recharge_plans
WHERE price > 200 AND validity = 28;

-- BETWEEN
SELECT *
FROM recharge_plans
WHERE price BETWEEN 190 AND 250;

-- LIKE
SELECT *
FROM customers
WHERE customer_name LIKE 'S%';

-- ORDER BY
SELECT *
FROM recharge_plans
ORDER BY price DESC;

-- DISTINCT
SELECT DISTINCT status
FROM recharges;

-- GROUP BY
SELECT status, COUNT(*) AS total_recharges
FROM recharges
GROUP BY status;

-- HAVING
SELECT status, COUNT(*) AS total_recharges
FROM recharges
GROUP BY status
HAVING COUNT(*) > 1;

-- Aggregate functions
SELECT
    COUNT(*) AS total_plans,
    MAX(price) AS highest_price,
    MIN(price) AS lowest_price,
    AVG(price) AS average_price,
    SUM(price) AS total_price
FROM recharge_plans;

-- =========================================================
-- 5. JOINS AND SUBQUERIES
-- =========================================================

-- INNER JOIN: customers and their mobile numbers
SELECT c.customer_name, m.mobile_number
FROM customers c
INNER JOIN mobile_numbers m
    ON c.customer_id = m.customer_id;

-- LEFT JOIN: all customers, including those without a number
SELECT c.customer_name, m.mobile_number
FROM customers c
LEFT JOIN mobile_numbers m
    ON c.customer_id = m.customer_id;

-- RIGHT JOIN: all operators, including those without a number
SELECT o.operator_name, m.mobile_number
FROM mobile_numbers m
RIGHT JOIN operators o
    ON m.operator_id = o.operator_id;

-- Multiple JOINs: full recharge details
SELECT
    c.customer_name,
    m.mobile_number,
    o.operator_name,
    p.plan_name,
    p.price,
    r.status
FROM recharges r
INNER JOIN mobile_numbers m ON r.mobile_id = m.mobile_id
INNER JOIN customers c ON m.customer_id = c.customer_id
INNER JOIN recharge_plans p ON r.plan_id = p.plan_id
INNER JOIN operators o ON m.operator_id = o.operator_id;

-- Subquery: plans priced above the average
SELECT *
FROM recharge_plans
WHERE price > (
    SELECT AVG(price)
    FROM recharge_plans
);

-- IN with subquery: customers with successful recharges
SELECT *
FROM customers
WHERE customer_id IN (
    SELECT m.customer_id
    FROM mobile_numbers m
    JOIN recharges r ON m.mobile_id = r.mobile_id
    WHERE r.status = 'SUCCESS'
);

-- =========================================================
-- 6. VIEWS
-- =========================================================

CREATE OR REPLACE VIEW customer_recharge_details AS
SELECT
    c.customer_name,
    m.mobile_number,
    o.operator_name,
    p.plan_name,
    p.price,
    r.recharge_date,
    r.status
FROM recharges r
JOIN mobile_numbers m ON r.mobile_id = m.mobile_id
JOIN customers c ON m.customer_id = c.customer_id
JOIN recharge_plans p ON r.plan_id = p.plan_id
JOIN operators o ON m.operator_id = o.operator_id;

SELECT * FROM customer_recharge_details;

SELECT *
FROM customer_recharge_details
WHERE status = 'SUCCESS';

-- =========================================================
-- 7. STORED PROCEDURES
-- =========================================================

DELIMITER //

CREATE PROCEDURE GetAllCustomers()
BEGIN
    SELECT * FROM customers;
END //

CREATE PROCEDURE GetCustomerById(IN cid INT)
BEGIN
    SELECT *
    FROM customers
    WHERE customer_id = cid;
END //

DELIMITER ;

-- Run procedures:
CALL GetAllCustomers();
CALL GetCustomerById(1);

-- =========================================================
-- 8. TRIGGERS
-- =========================================================

CREATE TABLE IF NOT EXISTS recharge_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    recharge_id INT,
    old_status VARCHAR(20),
    new_status VARCHAR(20),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //

CREATE TRIGGER after_recharge_update
AFTER UPDATE ON recharges
FOR EACH ROW
BEGIN
    IF OLD.status <> NEW.status THEN
        INSERT INTO recharge_logs (recharge_id, old_status, new_status)
        VALUES (OLD.recharge_id, OLD.status, NEW.status);
    END IF;
END //

DELIMITER ;

-- Test trigger (changes recharge 1 from SUCCESS to FAILED):
-- UPDATE recharges SET status = 'FAILED' WHERE recharge_id = 1;
-- SELECT * FROM recharge_logs;

-- =========================================================
-- 9. TRANSACTIONS
-- =========================================================

-- COMMIT example
START TRANSACTION;
UPDATE recharge_plans
SET price = 299
WHERE plan_id = 1;
COMMIT;

-- ROLLBACK example
START TRANSACTION;
UPDATE recharge_plans
SET price = 999
WHERE plan_id = 1;
ROLLBACK;

-- SAVEPOINT example
START TRANSACTION;

UPDATE recharge_plans
SET price = 299
WHERE plan_id = 1;

SAVEPOINT sp1;

UPDATE recharge_plans
SET price = 399
WHERE plan_id = 2;

ROLLBACK TO sp1;
COMMIT;

-- =========================================================
-- 10. VERIFICATION
-- =========================================================

SHOW TABLES;
SELECT * FROM customers;
SELECT * FROM operators;
SELECT * FROM mobile_numbers;
SELECT * FROM recharge_plans;
SELECT * FROM recharges;
SELECT * FROM recharge_logs;
