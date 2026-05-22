-- CREATE DATABASE sample;
-- CREATE TABLE customer (
--     customer_id SERIAL PRIMARY KEY,
--     first_name VARCHAR(100) NOT NULL,
--     last_name VARCHAR(100) NOT NULL,
--     email VARCHAR(150) NOT NULL,
--     phone VARCHAR(20),
--     address TEXT,
--     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
-- );

-- -- 2. PRODUCT TABLE
-- CREATE TABLE product (
--     product_id SERIAL PRIMARY KEY,
--     product_name VARCHAR(150) NOT NULL,
--     description TEXT,
--     price DECIMAL(10,2) NOT NULL,
--     stock_quantity INT NOT NULL,
--     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
-- );

-- -- 3. ORDERS TABLE
-- CREATE TABLE orders (
--     order_id SERIAL PRIMARY KEY,
--     customer_id INT NOT NULL,
--     order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
--     order_status VARCHAR(50) DEFAULT 'Pending',
--     total_amount DECIMAL(10,2),

--     FOREIGN KEY (customer_id) 
--         REFERENCES customer(customer_id)
--         ON DELETE CASCADE
-- );

-- -- 5. PAYMENT TABLE
-- CREATE TABLE payment (
--     payment_id SERIAL PRIMARY KEY,
--     order_id INT NOT NULL,
--     payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
--     payment_method VARCHAR(50) NOT NULL,
--     payment_status VARCHAR(50) DEFAULT 'Pending',
--     amount DECIMAL(10,2) NOT NULL,

--     FOREIGN KEY (order_id) 
--         REFERENCES orders(order_id)
--         ON DELETE CASCADE
-- );
-- DROP TABLE product CASCADE


-- 1. SUPPLIER TABLE
CREATE TABLE supplier (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(150) NOT NULL,
    contact_person VARCHAR(100),
    phone VARCHAR(20),
    email VARCHAR(150),
    address TEXT
);

-- 2. PRODUCT TABLE
CREATE TABLE product (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    description TEXT,
    unit_price DECIMAL(10,2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    supplier_id INT,

    FOREIGN KEY (supplier_id)
        REFERENCES supplier(supplier_id)
        ON DELETE SET NULL
);

-- 3. SALES TABLE
CREATE TABLE sales (
    sale_id SERIAL PRIMARY KEY,
    sale_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2) NOT NULL
);

CREATE TABLE stock (
    stock_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL,
    stock_in INT DEFAULT 0,
    stock_out INT DEFAULT 0,
    stock_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (product_id)
        REFERENCES product(product_id)
        ON DELETE CASCADE
);