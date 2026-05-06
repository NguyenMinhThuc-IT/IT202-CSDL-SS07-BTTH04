-- Khởi tạo Database
CREATE DATABASE Customer_Orders_DB;
USE Customer_Orders_DB;

-- Tạo bảng Customers
CREATE TABLE Customers (
    ID INT PRIMARY KEY,
    Name VARCHAR(100)
);

-- Tạo bảng Orders
CREATE TABLE Orders (
    ID INT PRIMARY KEY,
    TotalAmount DECIMAL(10, 2),
    CustomerId INT -- Chấp nhận giá trị NULL cho khách vãng lai
);

-- Chèn dữ liệu mẫu
INSERT INTO Customers (ID, Name) VALUES (1, 'Nguyen Van Minh'), (2, 'Tran Thi Ha');
INSERT INTO Orders (ID, TotalAmount, CustomerId) VALUES (101, 500, 1), (102, 300, 1), (103, 200, NULL);

-- Truy vấn con độc lập
SELECT CustomerId 
FROM Orders 
WHERE CustomerId IS NOT NULL;

SELECT * FROM (
    SELECT CustomerId, SUM(TotalAmount) AS Total 
    FROM Orders 
    WHERE CustomerId IS NOT NULL 
    GROUP BY CustomerId
) AS CustomerSummary; -- Thêm Alias 'CustomerSummary' để fix lỗi

-- Truy vấn tối ưu nhất
SELECT 
    c.Name, 
    o.TotalAmount
FROM Customers AS c
INNER JOIN Orders AS o ON c.ID = o.CustomerId;

