CREATE DATABASE SalesManagement;
USE SalesManagement;

CREATE TABLE product (
    product_id VARCHAR(20) PRIMARY KEY,
    product_name VARCHAR(150),
    manufacturer VARCHAR(100),
    price DECIMAL(15, 2),
    stock INT
);

CREATE TABLE customer (
    customer_id VARCHAR(20) PRIMARY KEY,
    full_name VARCHAR(150),
    email VARCHAR(150),
    phone VARCHAR(20),
    address VARCHAR(255)
);

CREATE TABLE orders (
    order_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20),
    order_date DATE,
    total_amount DECIMAL(15, 2),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

CREATE TABLE order_detail (
    order_id VARCHAR(20),
    product_id VARCHAR(20),
    quantity INT,
    unit_price DECIMAL(15, 2),
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES product(product_id)
);

ALTER TABLE orders ADD COLUMN note TEXT;
ALTER TABLE product CHANGE COLUMN manufacturer nha_san_xuat VARCHAR(100);

INSERT INTO product (product_id, product_name, nha_san_xuat, price, stock) 
VALUES 
('T001', 'MacBook Air M2', 'Apple', 28000000, 15),
('T002', 'iPhone 15 Pro', 'Apple', 25000000, 20),
('T003', 'Chuột Logitech ', 'Logitech', 1200000, 50),
('T004', 'Bàn phím cơ ', 'AKKO', 1500000, 30),
('T005', 'LAPTOP Lenovo', 'Lenovo', 12000000, 10);

INSERT INTO customer (customer_id, full_name, email, phone, address) VALUES 
('C001', 'Vu Dinh Anh Tuan', 'tuan@gmail.com', '0912345678', 'TP HCM'),
('C002', 'Nguyen Tan Duy', 'duy@gmail.com', '0988888888', 'Ha Noi'),
('C003', 'Nguyen Van A', 'nva@gmail.com', NULL, 'Hai Phong'),
('C004', 'Truong Ngo Quoc Nhat', 'tnqn@gmail.com', '0977777777', 'Da Nang'),
('C005', 'Pham Van C', 'pvc@gmail.com', NULL, 'TP HCM');

INSERT INTO orders (order_id, customer_id, order_date, total_amount) 
VALUES 
('OR001', 'C001', '2026-04-20', 29200000),
('OR002', 'C002', '2026-04-21', 25000000),
('OR003', 'C001', '2026-04-22', 1200000),
('OR004', 'C004', '2026-04-23', 1500000),
('OR005', 'C002', '2026-04-24', 12000000);

INSERT INTO order_detail (order_id, product_id, quantity, unit_price) 
VALUES 
('OR001', 'T001', 1, 28000000),
('OR001', 'T003', 1, 1200000),
('OR002', 'T002', 1, 25000000),
('OR003', 'T003', 1, 1200000),
('OR005', 'T005', 1, 12000000);

SET SQL_SAFE_UPDATES = 0;

UPDATE product 
SET price = price + (price * 10 / 100) 
WHERE nha_san_xuat = 'Apple';

DELETE FROM customer 
WHERE phone IS NULL;

SELECT * FROM product 
WHERE price BETWEEN 10000000 AND 20000000;

SELECT product_name 
FROM product 
WHERE product_id IN (SELECT product_id FROM order_detail WHERE order_id = 'OR001');

SELECT orders.order_id, orders.order_date
FROM orders, customer
WHERE orders.customer_id = customer.customer_id AND customer.address = 'TP HCM';

DROP TABLE order_detail;
DROP TABLE orders;