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
    price DECIMAL(10,2) CHECK (price >= 0),
    stock INT CHECK (stock >= 0)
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
('Nguyễn Văn A', '0900000001', 'Hà Nội', 'VIP'),
('Trần Thị B', '0900000002', 'TP.HCM', 'Normal'),
('Nguyễn Văn C', '0900000003', 'Hà Nội', 'VIP'),
('Phạm Thị D', '0900000004', 'Đà Nẵng', 'Normal'),
('Hoàng Văn E', '0900000005', 'TP.HCM', 'Normal'),
('Đỗ Thị F', '0900000006', 'Cần Thơ', 'Normal'),
('Bùi Văn G', '0900000007', 'Huế', 'Normal');
INSERT INTO products (product_name, category, price, stock) VALUES
('Coca Cola', 'Nước giải khát', 10000, 50),
('Pepsi', 'Nước giải khát', 12000, 40),
('Trà xanh', 'Nước giải khát', 15000, 30),
('Nước cam', 'Nước giải khát', 20000, 0), -- hết hàng
('Bánh mì', 'Thực phẩm', 15000, 100),
('Sữa', 'Thực phẩm', 30000, 80),
('Mì gói', 'Thực phẩm', 5000, 200),
('Bút bi', 'Văn phòng phẩm', 5000, 300),
('Tập', 'Văn phòng phẩm', 15000, 150),
('Gôm', 'Văn phòng phẩm', 3000, 120);
INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2026-04-01', 'completed'),
(2, '2026-04-02', 'completed'),
(3, '2026-04-03', 'completed'),
(4, '2026-04-04', 'cancelled'),
(5, '2026-04-05', 'completed');
INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 2, 20000),
(1, 2, 1, 12000),

(2, 3, 2, 30000),
(2, 5, 1, 15000),
(2, 6, 1, 30000),

(3, 7, 3, 15000),
(3, 8, 2, 10000),

(4, 9, 2, 30000),
(4, 10, 1, 3000),

(5, 1, 3, 30000),
(5, 2, 2, 24000),
(5, 6, 1, 30000);
SELECT *
FROM products
WHERE category = 'Nước giải khát'
  AND price BETWEEN 10000 AND 50000
  AND stock > 0;
  SELECT *
FROM customers
WHERE full_name LIKE 'Nguyễn%'
   OR address LIKE '%Hà Nội%';
   SELECT 
    o.id AS order_id,
    o.order_date,
    o.status,
    c.full_name AS customer_name
FROM orders o
JOIN customers c ON o.customer_id = c.id
ORDER BY o.order_date DESC;


SELECT 
    c.full_name,
    o.order_date,
    p.product_name,
    od.quantity,
    p.price AS unit_price
FROM orders o
JOIN customers c ON o.customer_id = c.id
JOIN order_details od ON o.id = od.order_id
JOIN products p ON od.product_id = p.id
WHERE o.id = 1; -- đổi ID khi cần
SELECT c.*
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
WHERE o.id IS NULL;