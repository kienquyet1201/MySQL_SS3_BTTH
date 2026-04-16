CREATE DATABASE IF NOT EXISTS FashionShop;
USE FashionShop;
CREATE TABLE products (
    product_id VARCHAR(10) PRIMARY KEY,     -- Mã sản phẩm là khóa chính
    product_name VARCHAR(255) NOT NULL,      -- Tên sản phẩm không được để trống
    size VARCHAR(5),                         -- Size có thể để trống (NULL)
    price DECIMAL(10, 2)                     -- Giá tiền dùng kiểu DECIMAL để chính xác
);
INSERT INTO products (product_id, product_name, size, price)
VALUES 
    ('P01', 'Áo sơ mi trắng', 'L', 250000),
    ('P02', 'Quần Jean xanh', 'M', 450000),
    ('P03', 'Áo thun Basic', 'XL', 150000),
    ('P04', 'Áo hoodie', NULL, -200000); 

UPDATE products 
SET price = 400000 
WHERE product_id = 'P02';

UPDATE products 
SET price = price * 1.1;


-- ==========================================================
-- PHẦN 4: XỬ LÝ LỖI HỆ THỐNG (DELETE)
-- ==========================================================

-- Xóa sản phẩm P03 do ngừng kinh doanh
DELETE FROM products 
WHERE product_id = 'P03';

SELECT * FROM products;
SELECT product_name, size FROM products;
SELECT * FROM products 
WHERE price > 300000;