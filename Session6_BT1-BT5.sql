create database BaiTap_Session6;
use BaiTap_Session6;

CREATE TABLE Categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE Customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL
);
CREATE TABLE Products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    price FLOAT NOT NULL,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Categories(id)
);
CREATE TABLE Orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(id)
);
CREATE TABLE Order_Details (
    order_id INT,
    product_id INT,
    quantity INT,
    price FLOAT,
    FOREIGN KEY (order_id) REFERENCES Orders(id),
    FOREIGN KEY (product_id) REFERENCES Products(id)
);

INSERT INTO Categories (name) VALUES('Mỹ phẩm'),('Sách'),('Quần áo'),('Bánh kẹo'),('Đồ gia dụng');
INSERT INTO Customers (name, email) VALUES
('Nguyễn Văn A', 'a@example.com'),
('Trần Thị B', 'b@example.com'),
('Lê Văn C', 'c@example.com');
INSERT INTO Products (name, price, category_id) VALUES
('Cà phê đen', 30000, 1),
('Trà sữa trân châu', 45000, 2),
('Bánh quy bơ', 25000, 3);
INSERT INTO Orders (customer_id, order_date) VALUES
(1, '2025-10-10'),
(2, '2025-10-11'),
(3, '2025-10-12'),
(2, '2025-10-13'),
(3, '2025-10-14');
INSERT INTO Order_Details (order_id, product_id, quantity, price) VALUES
(1, 1, 2, 30000),
(1, 3, 5, 25000),
(2, 2, 1, 45000),
(2, 1, 3, 20000),
(3, 3, 2, 250000),
(3, 2, 1, 700000),
(4, 1, 2, 150000),
(5, 2, 4, 220000),
(5, 3, 1, 30000);

-- BT1_a. thêm 3 sản phẩm mới vào products
INSERT INTO Products (name, price, category_id) VALUES
('Máy xay sinh tố', 700000, 5),
('Bánh mì sandwich', 28000, 4),
('Kem chống nắng', 220000, 1);
-- BT1_b. cập nhật giá của 1 sản phẩm đã có: cập nhật giá sản phẩm có id = 1
UPDATE Products SET price = 25000 WHERE id = 1;
-- BT1_c. xóa 1 sản phẩm: xóa sản phẩm có id = 3
DELETE FROM Order_Details WHERE product_id = 3;
DELETE FROM Products WHERE id = 3;
-- BT1_d. hiển thị tất cả sản phẩm, sắp xếp theo giá
SELECT *                 
FROM Products ORDER BY price ASC;   
-- BT1_e. Thống kê số lượng sản phẩm cho từng danh mục
SELECT       
    c.name AS category_name,
    COUNT(p.id) AS product_count
FROM Categories c
LEFT JOIN Products p ON c.id = p.category_id
GROUP BY c.name;

-- BT2_a. Thêm 2 KH mới vào customers
INSERT INTO Customers (name, email) VALUES   
('Phạm Thị D', 'd@example.com'),
('Hoàng Văn E', 'e@example.com');
-- BT2_b. Liệt kê những khách hàng đã có ít nhất một đơn hàng (chỉ cần xuất hiện tên 1 lần)
SELECT DISTINCT c.id, c.name, c.email FROM Customers c;  
-- dùng DISTINCT để hiển thị đơn hàng đang tồn tại
-- BT2_c. Tìm những khách hàng chưa từng đặt đơn hàng nào (k có order)
SELECT c.id, c.name, c.email
FROM Customers c
LEFT JOIN Orders o ON c.id = o.customer_id
WHERE o.id IS NULL;
-- BT2_d. Tính tổng doanh thu mà mỗi khách hàng mang lại
SELECT 
    c.name AS Tên_Khach_Hang,
    SUM(od.quantity * od.price) AS Tổng_Doanh_Thu
FROM Customers c
JOIN Orders o ON c.id = o.customer_id
JOIN Order_Details od ON o.id = od.order_id
GROUP BY c.name;
-- BT2_e. Xác định khách hàng đã mua sản phẩm có giá cao nhất
SELECT DISTINCT c.name AS customer_name, od.price
FROM Customers c
JOIN Orders o ON c.id = o.customer_id
JOIN Order_Details od ON o.id = od.order_id
WHERE od.price = (SELECT MAX(price) FROM Products);
-- Giải thích: 1. sd DISTINCT:  tìm KH đã từng mua hàng, phải nối 3 bảng vì customers và product k thể nối với nhau 
-- nên phải select qua 3 bảng
-- BT3_a. tìm các sản phẩm có giá nằm trong 1 khoảng cụ thể: tìm các sản phẩm có giá từ 20k đến 500k
select * 
from Products where price between 20000 and 500000;
-- BT3_b. tìm các sản phẩm có tên chứa 1 chuỗi ký tự nhất định: Tìm sản phẩm có chữ “May” trong tên
SELECT *
FROM Products WHERE name LIKE '%May%';
-- BT3_c. tính giá trung bình của sản phẩm cho mỗi danh mục
SELECT 
    c.name AS Ten_Danh_Muc,
    AVG(p.price) AS Gia_Trung_Binh
FROM Categories c
JOIN Products p ON c.id = p.category_id
GROUP BY c.name;
-- BT3_d. tìm những sản phẩm có giá cao hơn mức trung bình
SELECT *
FROM Products
WHERE price > (SELECT AVG(price) FROM Products);
-- BT3_e. tìm sản phẩm có giá thấp nhất cho từng danh mục 
SELECT 
    p.id,
    p.name,
    p.price,
    c.name AS Tên_Danh_Muc
FROM Products p
JOIN Categories c ON p.category_id = c.id
WHERE (p.category_id, p.price) IN (
    SELECT category_id, MIN(price)
    FROM Products
    GROUP BY category_id
);

-- BT4.a: Thêm một đơn hàng mới vào bảng orders và chi tiết của đơn hàng đó vào bảng order_details.
INSERT INTO Orders (customer_id, order_date) VALUES (2, '2025-10-13');
INSERT INTO Order_Details (order_id, product_id, quantity, price) VALUES 
(4, 1, 1, 11000), 
(4, 2, 2, 30000); 
-- BT4.b: Tính tổng doanh thu của toàn bộ cửa hàng. tổng DT = slg * giá
SELECT 
    SUM(od.quantity * od.price) AS Tong_Doanh_Thu_Toan_Cua_Hang
FROM Order_Details od;
-- BT4.b: Tính tổng doanh thu của toàn bộ cửa hàng. tổng DT = slg * giá
SELECT 
    SUM(od.quantity * od.price) AS Tong_Doanh_Thu_Toan_Cua_Hang
FROM Order_Details od;
-- BT4.c: Tính doanh thu trung bình của mỗi đơn hàng. 
-- DTTB = tổng DT / tổng số lượng hoặc (avg của tổng doanh thu)
-- cách 1: 
-- SELECT 
--     SUM(od.quantity * od.price) / COUNT(DISTINCT o.ID) AS DoanhThuTrungBinh
-- FROM Orders o
-- JOIN Order_Details od ON o.ID = od.order_id;
-- phải dùng DISTINCT để không đếm các dòng trùng lặp do JOIN giữa Orders và Order_Details
-- cách 2: 
SELECT 
    AVG(Tong_Doanh_Thu) AS DoanhThuTrungBinh
FROM (
    SELECT 
        o.ID as Tong_so_luong,
        SUM(od.quantity * od.price) AS Tong_Doanh_Thu
    FROM Orders o
    JOIN Order_Details od ON o.ID = od.order_ID
    GROUP BY o.ID
) AS T;
-- Khi bạn dùng subquery (bảng con trong FROM), MySQL bắt buộc phải có bí danh (alias).
-- BT4.d: Tìm và hiển thị thông tin của đơn hàng có doanh thu cao nhất.
SELECT 
    o.ID AS OrderID,
    o.Customer_ID,
    o.Order_Date,
    SUM(od.quantity * od.price) AS Tong_Doanh_Thu
FROM Orders o
JOIN Order_Details od ON o.ID = od.order_ID
GROUP BY o.ID, o.Customer_ID, o.Order_Date   -- Tính DT từng ĐH bằng SUM và GROUP BY o.ID
ORDER BY Tong_Doanh_Thu DESC                 -- sắp xếp trên - dưới
LIMIT 1;                                     -- lấy DT cao nhất
-- Trong SQL, mọi cột trong mệnh đề SELECT không nằm trong hàm tổng hợp (như SUM, AVG, COUNT...)
-- đều phải xuất hiện trong GROUP BY.
 -- BT4.e: Tìm và hiển thị danh sách 3 sản phẩm bán chạy nhất dựa trên tổng số lượng đã bán.
SELECT 
    p.id,
    p.Name,
    SUM(od.Quantity) AS Tong_So_Luong_Ban    -- tính tổng SL bán theo gruop by product.id
FROM Order_Details od
JOIN Products p ON od.Product_ID = p.ID
GROUP BY p.ID, p.Name
ORDER BY Tong_So_Luong_Ban DESC
LIMIT 3;                                   -- KQ chỉ hiện 2 vì chỉ có 2 sản phẩm đc bán
 
-- BT5a. Liệt kê sản phẩm cùng với tên danh mục tương ứng.
SELECT 
    p.id AS ProductID,
    p.name AS ProductName,
    c.name AS CategoryName
FROM Products p
JOIN Categories c ON p.category_id = c.id;
-- BT5b. Đếm số đơn hàng của từng khách hàng.
SELECT 
    c.id AS CustomerID,
    c.name AS CustomerName,
    COUNT(o.id) AS SoDonHang
FROM Customers c
LEFT JOIN Orders o ON c.id = o.customer_id
GROUP BY c.id, c.name;
-- BT5c. Xác định 5 khách hàng có tổng doanh thu chi tiêu cao nhất.
SELECT 
    c.id AS CustomerID,
    c.name AS CustomerName,
    SUM(od.quantity * od.price) AS TongDoanhThu
FROM Customers c
JOIN Orders o ON c.id = o.customer_id
JOIN Order_Details od ON o.id = od.order_id
GROUP BY c.id, c.name
ORDER BY TongDoanhThu DESC
LIMIT 5;
-- BT5d. Tìm các sản phẩm chưa từng xuất hiện trong bất kỳ đơn hàng nào.
SELECT 
    p.id AS ProductID,
    p.name AS ProductName
FROM Products p
LEFT JOIN Order_Details od ON p.id = od.product_id
WHERE od.product_id IS NULL;
-- BT5e. Tìm những khách hàng đã mua sản phẩm thuộc danh mục có số lượng sản phẩm lớn nhất.
-- Bước 1: tìm category_id có số sản phẩm nhiều nhất
WITH MaxCategory AS (
    SELECT category_id
    FROM Products
    GROUP BY category_id
    ORDER BY COUNT(*) DESC
    LIMIT 1
)
-- Bước 2: tìm khách hàng mua sản phẩm trong danh mục đó
SELECT DISTINCT c.id AS CustomerID, c.name AS CustomerName
FROM Customers c
JOIN Orders o ON c.id = o.customer_id
JOIN Order_Details od ON o.id = od.order_id
JOIN Products p ON od.product_id = p.id
WHERE p.category_id = (SELECT category_id FROM MaxCategory);





