
-- PROJECT: RetailIntel SQL
-- AUTHOR: Amaka Blessing Ejibendu
-- STAGE 02: Relational Database Schema

USE retailintel_sql;

-- 1. CUSTOMERS TABLE

CREATE TABLE IF NOT EXISTS customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    gender ENUM('Female', 'Male', 'Unspecified'),
    age INT CHECK (age >= 18),
    city VARCHAR(80) NOT NULL,
    registration_date DATE NOT NULL
);

-- 2. BRANCHES TABLE

CREATE TABLE IF NOT EXISTS branches (
    branch_id INT AUTO_INCREMENT PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL,
    city VARCHAR(80) NOT NULL,
    state VARCHAR(80) NOT NULL
);

-- 3. PRODUCTS TABLE

CREATE TABLE IF NOT EXISTS products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category VARCHAR(80) NOT NULL,
    unit_cost DECIMAL(12,2) NOT NULL,
    unit_price DECIMAL(12,2) NOT NULL,
    CHECK (unit_cost >= 0),
    CHECK (unit_price > 0)
);

-- 4. ORDERS TABLE

CREATE TABLE IF NOT EXISTS orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    branch_id INT NOT NULL,
    order_date DATE NOT NULL,
    sales_channel ENUM(
        'In-Store', 'Online'
    ) NOT NULL,
    payment_method ENUM(
        'Cash', 'Transfer', 'Card'
    ) NOT NULL,
    order_status ENUM(
        'Completed', 'Cancelled', 'Returned'
    ) NOT NULL,
    
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),
    
    FOREIGN KEY (branch_id)
        REFERENCES branches(branch_id)
);

-- 5. ORDER ITEMS TABLE

CREATE TABLE IF NOT EXISTS order_items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_cost DECIMAL(12,2) NOT NULL,
    unit_price DECIMAL(12,2) NOT NULL,
    discount_rate DECIMAL(5,4) DEFAULT 0 NOT NULL,

    CHECK (quantity > 0),
    CHECK (unit_cost >= 0),
    CHECK (unit_price > 0),
    CHECK (discount_rate BETWEEN 0 AND 1),

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),

    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);

-- VERIFY TABLE CREATION

SHOW TABLES;
