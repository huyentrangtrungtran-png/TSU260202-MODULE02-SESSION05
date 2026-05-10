CREATE DATABASE ss05_tsu;
USE ss05_tsu;
-- 1. Tạo bảng Khách hàng
CREATE TABLE Customers (
    customer_id VARCHAR(10) NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    PRIMARY KEY (customer_id)
);

-- 2. Tạo bảng Đơn hàng (Liên kết với bảng Khách hàng qua customer_id)
CREATE TABLE Orders (
    order_id VARCHAR(10) NOT NULL,
    order_date DATE NOT NULL,
    customer_id VARCHAR(10) NOT NULL,
    PRIMARY KEY (order_id),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id) ON DELETE CASCADE
);

-- 3. Tạo bảng Chi tiết đơn hàng (Liên kết với bảng Đơn hàng qua order_id)
CREATE TABLE Order_items (
    order_id VARCHAR(10) NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(15, 2) NOT NULL,
    PRIMARY KEY (order_id, product_name), -- Khóa chính kết hợp
    FOREIGN KEY (order_id) REFERENCES Orders(order_id) ON DELETE CASCADE
);
-- Thêm dữ liệu vào bảng Customers
INSERT INTO Customers (customer_id, customer_name) VALUES
('KH001', 'Nguyễn Văn Anh'),
('KH002', 'Trần Thị Bình'),
('KH003', 'Lê Hoàng Cường'),
('KH004', 'Phạm Minh Đức'),
('KH005', 'Vũ Hoàng Yến');

-- Thêm dữ liệu vào bảng Orders
INSERT INTO Orders (order_id, order_date, customer_id) VALUES
('HD001', '2026-05-01', 'KH001'),
('HD002', '2026-05-02', 'KH002'),
('HD003', '2026-05-03', 'KH001'),
('HD004', '2026-05-04', 'KH004'),
('HD005', '2026-05-05', 'KH005');

-- Thêm dữ liệu vào bảng Order_items
INSERT INTO Order_items (order_id, product_name, quantity, price) VALUES
('HD001', 'iPhone 15 Pro', 1, 28000000.00),
('HD001', 'Ốp lưng MagSafe', 2, 500000.00),
('HD002', 'Dell Inspiron 14', '1', 15000000.00),
('HD003', 'Chuột Logitech', 1, 800000.00),
('HD004', 'Bàn phím cơ', 1, 1200000.00),
('HD005', 'Tai nghe Sony', 2, 4500000.00);

-- Hiển thị mã đơn hàng, ngày đặt hàng, tên khách hàng 
SELECT o.order_id, o.order_date, c.customer_name
FROM Orders o
INNER JOIN Customers c ON o.customer_id = c.customer_id;

-- danh sách sản phẩm trong mỗi đơn hàng Kết hợp bảng Orders và bảng Order_items
SELECT o.order_id, oi.product_name, oi.quantity, oi.price
FROM Orders o
INNER JOIN Order_items oi ON o.order_id = oi.order_id;

-- Tính tổng tiền của mỗi đơn hàng 
SELECT order_id, SUM(quantity * price) AS total_amount
FROM Order_items
GROUP BY order_id;

-- đơn hàng có tổng tiền lớn hơn 10.000.000
SELECT 
    o.order_id, 
    o.order_date, 
    c.customer_name, 
    SUM(oi.quantity * oi.price) AS total_amount
FROM Orders o
INNER JOIN Customers c ON o.customer_id = c.customer_id
INNER JOIN Order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.order_date, c.customer_name
HAVING SUM(oi.quantity * oi.price) > 10000000;

 
