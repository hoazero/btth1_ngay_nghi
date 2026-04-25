CREATE DATABASE mini_mart;
USE mini_mart;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) CHECK (price > 0),
    stock INT DEFAULT 0 CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    status ENUM('completed', 'cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    total_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A', '090000001', 'Ha Noi', 'VIP'),
('Tran Thi B', '090000002', 'Hai Phong', 'Normal'),
('Le Van C', '090000003', 'Da Nang', 'VIP'),
('Pham Thi D', '090000004', 'HCM', 'Normal'),
('Hoang Van E', '090000005', 'Hue', 'Normal'),
('Do Thi F', '090000006', 'Can Tho', 'Normal'),
('Vu Van G', '090000007', 'Vinh Phuc', 'Normal');

INSERT INTO products (product_name, category, price, stock) VALUES
('Sua tuoi', 'Food', 20000, 50),
('Banh mi', 'Food', 15000, 30),
('Nuoc ngot', 'Drink', 10000, 100),
('Ca phe', 'Drink', 30000, 20),
('Tra sua', 'Drink', 40000, 10),
('Mi tom', 'Food', 5000, 200),
('Xa phong', 'Household', 25000, 40),
('Nuoc rua chen', 'Household', 35000, 25),
('Kem danh rang', 'Household', 20000, 0), -- hết hàng
('Dau goi', 'Household', 50000, 15);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2025-04-01', 'completed'),
(2, '2025-04-02', 'completed'),
(3, '2025-04-03', 'cancelled'),
(1, '2025-04-04', 'completed'),
(4, '2025-04-05', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 2, 40000),
(1, 3, 1, 10000),

(2, 2, 3, 45000),
(2, 4, 1, 30000),

(3, 5, 2, 80000),
(3, 6, 5, 25000),

(4, 1, 1, 20000),
(4, 7, 2, 50000),
(4, 8, 1, 35000),

(5, 3, 2, 20000),
(5, 9, 1, 20000),
(5, 10, 1, 50000);

UPDATE products
SET stock = stock - 5
WHERE id = 1;