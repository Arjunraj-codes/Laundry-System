-- Run this whole file in MySQL Workbench / MySQL command line
CREATE DATABASE IF NOT EXISTS laundry_db;
USE laundry_db;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS services;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  password VARCHAR(64) NOT NULL          -- SHA-256 hash
);

CREATE TABLE customers (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  phone VARCHAR(15) NOT NULL,
  email VARCHAR(100),
  address VARCHAR(255)
);

CREATE TABLE services (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  price DECIMAL(8,2) NOT NULL
);

CREATE TABLE orders (
  id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT NOT NULL,
  order_date DATE NOT NULL,
  delivery_date DATE,
  status VARCHAR(20) NOT NULL DEFAULT 'RECEIVED',      -- RECEIVED, WASHING, READY, DELIVERED
  discount_percent DECIMAL(5,2) NOT NULL DEFAULT 0,
  payment_status VARCHAR(10) NOT NULL DEFAULT 'UNPAID', -- UNPAID, PAID
  FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_items (
  id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT NOT NULL,
  service_id INT NOT NULL,
  quantity INT NOT NULL,
  unit_price DECIMAL(8,2) NOT NULL,
  FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
  FOREIGN KEY (service_id) REFERENCES services(id)
);

-- Default admin login:  admin / admin123
INSERT INTO users (username, password) VALUES ('admin', SHA2('admin123', 256));

INSERT INTO services (name, price) VALUES
 ('Shirt - Wash & Iron', 25.00),
 ('Trousers - Wash & Iron', 30.00),
 ('T-Shirt - Wash & Fold', 20.00),
 ('Saree - Dry Clean', 120.00),
 ('Suit - Dry Clean', 250.00),
 ('Bed Sheet - Wash', 60.00),
 ('Blanket - Wash', 150.00),
 ('Iron Only (per piece)', 8.00);

INSERT INTO customers (name, phone, email, address) VALUES
 ('Arun Kumar', '9876543210', 'arun@example.com', 'Anna Nagar, Chennai'),
 ('Priya Sharma', '9123456780', 'priya@example.com', 'T Nagar, Chennai');
