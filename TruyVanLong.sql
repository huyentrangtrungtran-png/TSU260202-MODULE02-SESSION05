CREATE DATABASE ss05_tsu;
USE ss05_tsu;

CREATE TABLE products (
    product_id VARCHAR(10) NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(15, 2),
    quantity INT,
    PRIMARY KEY (product_id)
);

INSERT INTO products (product_id, product_name, category, price, quantity) VALUES
('SP001', 'Samsung Galaxy S24', 'Phone', 18000000.00, 10),
('SP002', 'Dell Inspiron 14', 'Laptop', 14500000.00, 5),
('SP003', 'Asus Vivobook 15', 'Laptop', 12000000.00, 0),
('SP004', 'Samsung Galaxy Tab S9', 'Tablet', 9500000.00, 4),
('SP005', 'Sony WH-1000XM5', 'Accessories', 6500000.00, 8);

-- các sản phẩm có giá cao hơn giá trung bình
SELECT product_id, product_name, category, price 
FROM products 
WHERE price > (SELECT AVG(price) FROM products);

-- sản phẩm có giá cao nhất trong từng loại sản phẩm
SELECT p.product_id, p.product_name, p.category, p.price
FROM products p
WHERE p.price = (
    SELECT MAX(sub.price) 
    FROM products sub 
    WHERE sub.category = p.category
);


-- sản phẩm thuộc loại có ít nhất một sản phẩm giá trên 20.000.000
SELECT product_id, product_name, category, price 
FROM products 
WHERE category IN (
    SELECT category 
    FROM products 
    GROUP BY category 
    HAVING MAX(price) > 20000000
);



-- Xóa sản phẩm bang 0
DELETE FROM products 
WHERE quantity = 0;
