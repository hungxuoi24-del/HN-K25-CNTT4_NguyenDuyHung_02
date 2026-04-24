CREATE DATABASE Hackathon;
USE Hackathon;

CREATE TABLE Category(
	category_id VARCHAR(10) PRIMARY KEY,
    category_name VARCHAR(100) UNIQUE NOT NULL,
    `description` TEXT 
);

CREATE TABLE Product(
	product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(150),
    price DECIMAL(10, 2) CHECK(price > 0),
    `status` VARCHAR(50),
    category_id VARCHAR(10),
    FOREIGN KEY(category_id) REFERENCES Category(category_id)
);

CREATE TABLE Orders(
	order_id INT PRIMARY KEY AUTO_INCREMENT,
    order_date DATETIME NOT NULL,
    total_amount DECIMAL(15, 2) ,
    customer_name VARCHAR(100) NOT NULL
);

CREATE TABLE Order_detail(
	detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id VARCHAR(10),
    quantity INT CHECK(quantity > 0),
    subtotal DECIMAL(12, 2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

INSERT INTO Category(category_id, category_name, `description`)
VALUES
('C01', 'Coffee', 'All types of coffee beans and brews'),
('C02', 'Tea & Fruit', 'Fresh fruit juices and tea'),
('C03', 'Bakery', 'Cakes and pastries');

INSERT INTO Product(product_id, product_name, price, `status`, category_id)
VALUES
('P001', 'Espresso', 35000.00, 'Available', 'C01'),
('P002', 'Matcha Latte', 45000.00, 'Available', 'C02'),
('P003', 'Tiramisu', 55000.00, 'Available', 'C03'),
('P004', 'Cold Brew', 50000.00, 'Out of Stock', 'C01'),
('P005', 'Croissant', 30000.00, 'Available', 'C03');

INSERT INTO Orders(order_id, order_date, total_amount, customer_name)
VALUES
(1, '2025-01-01 08:30:00', 80000.00, 'Mr. An'),
(2, '2025-01-01 09:15:00', 45000.00, 'Ms. Hoa'),
(3, '2025-01-02 14:00:00', 140000.00, 'Mr. Binh'),
(4, '2025-01-03 10:00:00', 35000.00, 'Anonymous'),
(5, '2025-01-03 11:20:00', 90000.00, 'Ms. Lan');

INSERT INTO Order_detail(detail_id, order_id, product_id, quantity, subtotal)
VALUES
(1, 1, 'P001', 1, 35000.00),
(2, 1, 'P004', 1, 50000.00),
(3, 3, 'P002', 3, 135000.00),
(4, 3, 'P001', 2, 70000.00),
(5, 5, 'P003', 2, 110000.00);

-- 3
UPDATE Product
SET `status` = 'Available'
WHERE product_id = 'P004';

-- 4
UPDATE Product
SET price = price * 1.1
WHERE category_id = 'C03';

-- 5
DELETE FROM Order_details
WHERE quantity = 0 OR subtotal < 50000;

-- Phần 2: Truy vấn dữ liệu cơ bản
-- 6
SELECT product_id, product_name, price
FROM Product
WHERE price > 40000 AND `status` = 'Available';

-- 7
SELECT order_id, order_date, customer_name
FROM Orders
WHERE customer_name LIKE 'M%';

-- 8
SELECT product_name, price
FROM Product
ORDER BY price DESC;

-- 9
SELECT order_id, order_date
FROM Orders
ORDER BY order_date DESC
LIMIT 3;


-- 10
SELECT * 
FROM Product
LIMIT 3 OFFSET 2

-- Phần 3: Truy vấn năng cao 
-- 11
SELECT p.product_name, p.price, c.category_name
FROM Product p
INNER JOIN Category c
ON c.category_id = p.category_id;

-- 12
SELECT * 
FROM Category c
INNER JOIN Product p 
ON c.category_id = p.category_id;

-- 13
SELECT order_date, total_amount
FROM Orders;

-- 15
SELECT product_name, price
FROM Product
WHERE price > (
	SELECT AVG(price)
    FROM Product
);



