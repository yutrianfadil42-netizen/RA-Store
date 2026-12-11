CREATE DATABASE IF NOT EXISTS db_rastore CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE db_rastore;
CREATE TABLE users(id INT AUTO_INCREMENT PRIMARY KEY,name VARCHAR(120) NOT NULL,email VARCHAR(160) UNIQUE NOT NULL,password VARCHAR(255) NOT NULL);
CREATE TABLE products(id INT AUTO_INCREMENT PRIMARY KEY,name VARCHAR(150),category ENUM('Heater','Cooler'),brand VARCHAR(100),price DECIMAL(12,2),stock INT DEFAULT 10,icon VARCHAR(10),description TEXT);
CREATE TABLE orders(id INT AUTO_INCREMENT PRIMARY KEY,user_id INT,total DECIMAL(12,2),address TEXT,payment_method VARCHAR(50),status VARCHAR(60),created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(user_id) REFERENCES users(id));
CREATE TABLE order_items(id INT AUTO_INCREMENT PRIMARY KEY,order_id INT,product_name VARCHAR(150),price DECIMAL(12,2),quantity INT,subtotal DECIMAL(12,2),FOREIGN KEY(order_id) REFERENCES orders(id) ON DELETE CASCADE);
INSERT INTO products(name,category,brand,price,stock,icon,description) VALUES
('Setrika','Heater','Philips',275000,15,'♨','Setrika listrik rumah tangga'),
('Rice Cooker','Heater','Miyako',325000,12,'🍚','Penanak nasi praktis'),
('Microwave','Heater','Samsung',1450000,8,'▣','Microwave untuk memanaskan makanan'),
('Water Heater','Heater','Ariston',1850000,6,'♨','Pemanas air'),
('Oven Listrik','Heater','Kirin',950000,7,'▤','Oven untuk memanggang'),
('AC','Cooler','Daikin',3850000,5,'❄','Pendingin ruangan'),
('Kulkas','Cooler','Sharp',2750000,8,'▥','Penyimpan bahan makanan'),
('Air Cooler','Cooler','Midea',1250000,10,'❄','Pendingin udara portabel'),
('Kipas Angin','Cooler','Maspion',285000,20,'✳','Kipas angin rumah tangga'),
('Dispenser Air Dingin','Cooler','Miyako',675000,9,'♧','Dispenser air dingin');
