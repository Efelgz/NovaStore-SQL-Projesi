-- Veri Tabaný Oluþturma
CREATE DATABASE NovaStoreDB;
GO
USE NovaStoreDB;
GO

-- Tablolarýn Oluþturulmasý

CREATE TABLE Categories (

CategoryID INT IDENTITY(1,1) PRIMARY KEY,

CategoryName VARCHAR(50) NOT NULL,

);

-- Ürünler Tablosunun Oluþturulmasý

CREATE TABLE Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Price DECIMAL(10,2),
    Stock INT DEFAULT 0,
    CategoryID INT,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

-- Müþteriler Tablosunun Oluþturulmasý
CREATE TABLE Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FullName VARCHAR(50),
    City VARCHAR(20),
    Email VARCHAR(100) UNIQUE
);

-- Sipariþler Tablosunun Oluþturulmasý

CREATE TABLE Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    OrderDate DATETIME DEFAULT GETDATE(),
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Sipariþ Detaylarý Tablosunun Oluþturulmasý

CREATE TABLE OrderDetails (
    DetailID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)

);

-- Kategoriler

INSERT INTO Categories (CategoryName) VALUES
    ('Elektronik'), ('Giyim'), ('Kitap'), ('Kozmetik'), ('Ev ve Yaþam');
    GO

-- Ürünler

INSERT INTO Products (ProductName, Price, Stock, CategoryID) VALUES
    ('Masa', 600.00, 15, 5),
    ('Laptop', 7500.00, 10, 1),
    ('T-Shirt', 80.00, 50, 2),
    ('Roman', 45.00, 30, 3),
    ('Ruj', 25.00, 100, 4),
    ('Akýllý Telefon', 5000.00, 20, 1),
    ('Pantolon', 120.00, 40, 2),
    ('Parfüm', 150.00, 80, 4),
    ('Sandalye', 300.00, 10, 5),
    ('Tablet', 2000.00, 15, 1),
    ('Ceket', 200.00, 30, 2),
    ('Fondöten', 90.00, 70, 4),
    ('Kitaplýk', 450.00, 5, 5),
    ('Monitör', 1200.00, 12, 1),
    ('Elbise', 150.00, 35, 2),
    ('Dergi', 30.00, 40, 3),
    ('Allýk', 70.00, 60, 4),
    ('Lamba', 250.00, 20, 5),
    ('Kulaklýk', 300.00, 25, 1);

INSERT INTO Customers (FullName, City, Email) VALUES
    ('Mehmet Þahin', 'Ýstanbul', 'mehmetsahin@testmail.com'),
    ('Mete Gökay Soydal', 'Ýstanbul', 'mete@testmail.com'),
    ('Mehmet Demir', 'Ýzmir', 'mehmet.demir@testmail.com'),
    ('Zeynep Çelik', 'Bursa', 'zeynep.celik@testmail.com'),
    ('Can Vural', 'Antalya', 'can.vural@testmail.com'),
    ('Elif Þahin', 'Ýstanbul', 'elif.ozturk@testmail.com'),
    ('Ayþegül Sülaymanlýoðlu', 'Ýstanbul','aysegul@testmail.com');

INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
    (1, '2024-01-10', 36500.00), -- Sipariþ 1 (Ahmet - Laptop + Kulaklýk)
    (2, '2024-02-15', 850.00),   -- Sipariþ 2 (Ayþe - Pantolon)
    (1, '2024-03-05', 1800.00),  -- Sipariþ 3 (Ahmet - Parfüm)
    (3, '2024-01-20', 350.00),   -- Sipariþ 4 (Mehmet - Kitap)
    (4, '2024-02-01', 500.00),   -- Sipariþ 5 (Zeynep - Vazo)
    (5, '2024-03-10', 25000.00), -- Sipariþ 6 (Can - Telefon)
    (2, '2024-03-12', 350.00),   -- Sipariþ 7 (Ayþe - Tiþört)
    (6, '2024-03-15', 450.00),   -- Sipariþ 8 (Elif - Ruj)
    (1, '2024-03-18', 750.00);   -- Sipariþ 9 (Ahmet - Lamba)

INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES
    (1, 2, 1), (1, 3, 1), -- Sipariþ 1 içinde: 1 Laptop, 1 Kulaklýk
    (2, 5, 1),            -- Sipariþ 2 içinde: 1 Pantolon
    (3, 10, 1),           -- Sipariþ 3 içinde: 1 Parfüm
    (4, 8, 1),            -- Sipariþ 4 içinde: 1 Yüzüklerin Efendisi
    (5, 11, 1),           -- Sipariþ 5 içinde: 1 Vazo
    (6, 2, 1),            -- Sipariþ 6 içinde: 1 Telefon
    (7, 4, 1),            -- Sipariþ 7 içinde: 1 Tiþört
    (8, 9, 1),            -- Sipariþ 8 içinde: 1 Ruj
    (9, 12, 1);           -- Sipariþ 9 içinde: 1 Lamba

-- 1. Stok Takibi Raporu

SELECT ProductName, Stock 
    FROM Products 
    WHERE Stock < 20 
    ORDER BY Stock DESC;

-- 2.Müþteri Sipariþ Geçmiþi Raporu
SELECT
    C.FullName AS [Müþteri Adý],
    C.city AS [Þehir],
    o.OrderDate AS [Sipariþ Tarihi],
    o.TotalAmount AS [Toplam Tutar]
    FROM Customers C
    INNER JOIN Orders O ON C.CustomerID = O.CustomerID;

-- 3. Müþteri Detaylý Raporu

SELECT
    C.FullName AS [Müþteri Adý],
    Cat.CategoryName AS [Kategori],
    P.ProductName AS [Ürün Adý],
    P.Price AS [Fiyat],
    OD.Quantity AS [Miktar]
    FROM Customers C
    JOIN Orders O ON C.CustomerID = O.CustomerID
    JOIN OrderDetails OD ON O.OrderID = OD.OrderID
    JOIN Products P ON OD.ProductID = P.ProductID
    JOIN Categories Cat ON P.CategoryID = Cat.CategoryID
    WHERE C.FullName ='Mete Gökay Soydal';

-- 4. Kategori sayýmý
SELECT
    Cat.CategoryName AS [Kategori],
    COUNT(P.ProductID) AS [Ürün Çeþidi Sayýsý]
    FROM Categories Cat
    LEFT JOIN Products P ON Cat.CategoryID = P.CategoryID
    GROUP BY Cat.CategoryName;

-- 5. Ciro Raporu
SELECT
    C.FullName AS [Müþteri],
    SUM(O.TotalAmount) AS [Toplam Harcama (TL)]
    FROM Customers C
    JOIN Orders O ON C.CustomerID = O.CustomerID
    GROUP BY C.FullName
    ORDER BY [Toplam Harcama (TL)] DESC;

-- 6. Zaman Hesabý
SELECT
    OrderID  AS [Sipariþ Numarasý],
    OrderDate AS [Sipariþ Tarihi],
    DATEDIFF(DAY, OrderDate, GETDATE()) AS [Sipariþten Bugüne Geçen Gün Sayýsý]
FROM Orders;

GO
CREATE VIEW vw_SiparisOzet AS
SELECT 
    C.FullName AS [Müþteri], 
    O.OrderDate AS [Tarih], 
    P.ProductName AS [Ürün], 
    OD.Quantity AS [Adet]
FROM Customers C
JOIN Orders O ON C.CustomerID = O.CustomerID
JOIN OrderDetails OD ON O.OrderID = OD.OrderID
JOIN Products P ON OD.ProductID = P.ProductID;
GO

SELECT * FROM vw_SiparisOzet;

-- GÖREV 8: Yedekleme (Backup) Komutu
BACKUP DATABASE NovaStoreDB
TO DISK = 'C:\Yedek\NovaStoreDB.bak';