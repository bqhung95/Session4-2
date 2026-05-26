CREATE DATABASE Store_Product;
CREATE SCHEMA Stores;
CREATE TABLE Stores.Products(
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(50) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL
);

INSERT INTO Stores.Products(product_name, category, price, stock)
Values ('Laptop Dell','Electronics','1500','5'),
       ('Chuột Logitech','Electronics','25.50','50'),
       ('Bàn phím Razer','Electronics','120','20'),
       ('Tủ lạnh LG','Home Appliances','800','3'),
       ('Máy giặt Samsung','Home Appliances','600','2');
SELECT * FROM Stores.Products;

--- 1. Thêm sản phẩm mới " Điều hòa Panasonic, Home Appliances, 400, 10
INSERT INTO Stores.Products(product_name, category, price, stock)
VALUES ('Điều hòa Panasonic','Home Appliances','400','10');

--- 2. Cập nhật stock " Laptop Dell " thành 7
UPDATE Stores.Products
SET stock = 7
WHERE product_name = 'Laptop Dell';

--- 3. Xóa các sản phẩm có stock bằng 0 ( nếu có )
DELETE FROM Stores.Products WHERE stock = 0;

--- 4. Liệt kê tất cả sản phẩm theo giá tăng dần
SELECT product_name, price
FROM Stores.Products
ORDER BY price ASC;

--- 5. Liệt kê danh mục duy nhất của các sản phẩm ( Distinct)
SELECT DISTINCT category FROM Stores.Products;

--- 6. Liệt kê sản phẩm giá từ 100 - 1000
SELECT product_id,product_name, category, price, stock
FROM Stores.Products
WHERE price BETWEEN 100 AND 1000;

--- 7. Liệt kê các sản phẩm có tên chứa từ LG hoặc Samsung
SELECT product_id,product_name, category, price, stock
FROM Stores.Products
WHERE product_name LIKE '%LG%' OR product_name LIKE '%Samsung%';

--- 8. Hiển thị 2 sản phẩm đầu tiên theo giá giảm dần và lấy sản phẩm thứ 2 -3 bằng LIMIT và OFFSET
SELECT product_id,product_name, category, price, stock
FROM Stores.Products
ORDER BY price DESC
LIMIT 2 OFFSET 1;