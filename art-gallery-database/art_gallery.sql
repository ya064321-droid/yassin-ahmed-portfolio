CREATE DATABASE ArtGallerySimpleDB;
GO
USE ArtGallerySimpleDB;
GO

CREATE TABLE Artist (
    ArtistID INT PRIMARY KEY,
    ArtistName VARCHAR(60) NOT NULL,
    Birthplace VARCHAR(40) NOT NULL,
    Age INT CHECK (Age > 0),
    ArtStyle VARCHAR(40) NOT NULL
);

CREATE TABLE Category (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(60) NOT NULL UNIQUE,
    Address VARCHAR(80) NOT NULL,
    TotalSpent DECIMAL(10,2) NOT NULL CHECK (TotalSpent >= 0),
    Liking VARCHAR(60) NOT NULL
);

CREATE TABLE Artwork (
    ArtworkID INT PRIMARY KEY,
    Title VARCHAR(80) NOT NULL UNIQUE,
    YearMade INT NOT NULL,
    ArtType VARCHAR(40) NOT NULL,
    Price DECIMAL(10,2) NOT NULL CHECK (Price > 0),
    ArtistID INT NOT NULL FOREIGN KEY REFERENCES Artist(ArtistID)
);

CREATE TABLE ArtworkCategory (
    ArtworkID INT NOT NULL FOREIGN KEY REFERENCES Artwork(ArtworkID),
    CategoryID INT NOT NULL FOREIGN KEY REFERENCES Category(CategoryID),
    PRIMARY KEY (ArtworkID, CategoryID)
);

CREATE TABLE Purchase (
    PurchaseID INT PRIMARY KEY,
    CustomerID INT NOT NULL FOREIGN KEY REFERENCES Customer(CustomerID),
    ArtworkID INT NOT NULL UNIQUE FOREIGN KEY REFERENCES Artwork(ArtworkID),
    PurchaseDate DATE NOT NULL,
    Amount DECIMAL(10,2) NOT NULL CHECK (Amount > 0)
);

INSERT INTO Artist VALUES
(1, 'Omar Ali', 'Cairo', 26, 'Realism'),
(2, 'Mona Adel', 'Alexandria', 27, 'Impressionism'),
(3, 'Karim Hassan', 'Giza', 28, 'Abstract'),
(4, 'Sara Amin', 'Luxor', 29, 'Surrealism'),
(5, 'Youssef Nabil', 'Aswan', 30, 'Realism'),
(6, 'Laila Samir', 'Cairo', 31, 'Impressionism'),
(7, 'Adam Tarek', 'Alexandria', 32, 'Abstract'),
(8, 'Nour Hany', 'Giza', 33, 'Surrealism'),
(9, 'Salma Ashraf', 'Luxor', 34, 'Realism'),
(10, 'Amr Khaled', 'Aswan', 35, 'Impressionism'),
(11, 'Hana Mostafa', 'Cairo', 36, 'Abstract'),
(12, 'Malak Said', 'Alexandria', 37, 'Surrealism'),
(13, 'Ali Fathy', 'Giza', 38, 'Realism'),
(14, 'Mariam Reda', 'Luxor', 39, 'Impressionism'),
(15, 'Ziad Mahmoud', 'Aswan', 40, 'Abstract'),
(16, 'Farah Kamal', 'Cairo', 41, 'Surrealism'),
(17, 'Hassan Sami', 'Alexandria', 42, 'Realism'),
(18, 'Dina Ahmed', 'Giza', 43, 'Impressionism'),
(19, 'Mostafa Ibrahim', 'Luxor', 44, 'Abstract'),
(20, 'Yasmin Salah', 'Aswan', 45, 'Surrealism'),
(21, 'Ahmed Magdy', 'Cairo', 46, 'Realism');

INSERT INTO Category VALUES
(1, 'Poetess'),
(2, 'Work of the 19th century'),
(3, 'Still life'),
(4, 'Landscape'),
(5, 'Portrait'),
(6, 'Abstract'),
(7, 'Modern'),
(8, 'Historical'),
(9, 'Nature'),
(10, 'Urban'),
(11, 'Marine'),
(12, 'Wildlife'),
(13, 'Classical'),
(14, 'Geometric'),
(15, 'Fantasy'),
(16, 'Cultural'),
(17, 'Floral'),
(18, 'Minimalism'),
(19, 'Surrealism'),
(20, 'Expressionism'),
(21, 'Digital');

INSERT INTO Customer VALUES
(1, 'Customer Omar Ali', 'Cairo', 100, 'Poetess'),
(2, 'Customer Mona Adel', 'Alexandria', 200, 'Work of the 19th century'),
(3, 'Customer Karim Hassan', 'Giza', 300, 'Still life'),
(4, 'Customer Sara Amin', 'Luxor', 400, 'Landscape'),
(5, 'Customer Youssef Nabil', 'Aswan', 500, 'Portrait'),
(6, 'Customer Laila Samir', 'Cairo', 600, 'Abstract'),
(7, 'Customer Adam Tarek', 'Alexandria', 700, 'Modern'),
(8, 'Customer Nour Hany', 'Giza', 800, 'Historical'),
(9, 'Customer Salma Ashraf', 'Luxor', 900, 'Nature'),
(10, 'Customer Amr Khaled', 'Aswan', 1000, 'Urban'),
(11, 'Customer Hana Mostafa', 'Cairo', 1100, 'Marine'),
(12, 'Customer Malak Said', 'Alexandria', 1200, 'Wildlife'),
(13, 'Customer Ali Fathy', 'Giza', 1300, 'Classical'),
(14, 'Customer Mariam Reda', 'Luxor', 1400, 'Geometric'),
(15, 'Customer Ziad Mahmoud', 'Aswan', 1500, 'Fantasy'),
(16, 'Customer Farah Kamal', 'Cairo', 1600, 'Cultural'),
(17, 'Customer Hassan Sami', 'Alexandria', 1700, 'Floral'),
(18, 'Customer Dina Ahmed', 'Giza', 1800, 'Minimalism'),
(19, 'Customer Mostafa Ibrahim', 'Luxor', 1900, 'Surrealism'),
(20, 'Customer Yasmin Salah', 'Aswan', 2000, 'Expressionism'),
(21, 'Customer Ahmed Magdy', 'Cairo', 0, 'Poetess');

INSERT INTO Artwork VALUES
(1, 'Silent River', 2001, 'Painting', 100, 1),
(2, 'Golden Sky', 1890, 'Drawing', 200, 2),
(3, 'Blue Garden', 2003, 'Sculpture', 300, 3),
(4, 'Old Cairo', 2004, 'Print', 400, 4),
(5, 'Quiet Morning', 2005, 'Painting', 500, 5),
(6, 'Red Roses', 2006, 'Drawing', 600, 6),
(7, 'Sea Breeze', 2007, 'Sculpture', 700, 7),
(8, 'Desert Road', 2008, 'Print', 800, 8),
(9, 'White Moon', 2009, 'Painting', 900, 9),
(10, 'Green Hills', 2010, 'Drawing', 1000, 10),
(11, 'City Lights', 2011, 'Sculpture', 1100, 11),
(12, 'Hidden Lake', 2012, 'Print', 1200, 12),
(13, 'Autumn Leaves', 2013, 'Painting', 1300, 13),
(14, 'Silver Rain', 2014, 'Drawing', 1400, 14),
(15, 'Ancient Gate', 2015, 'Sculpture', 1500, 15),
(16, 'Soft Wind', 2016, 'Print', 1600, 16),
(17, 'Lost Dream', 2017, 'Painting', 1700, 17),
(18, 'Sunset View', 2018, 'Drawing', 1800, 18),
(19, 'Winter Night', 2019, 'Sculpture', 1900, 19),
(20, 'Peaceful Home', 2020, 'Print', 2000, 20),
(21, 'New Horizon', 2021, 'Painting', 2100, 1),
(22, 'Open Sea', 2022, 'Drawing', 2200, 2);

INSERT INTO ArtworkCategory VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15),
(16, 16),
(17, 17),
(18, 18),
(19, 19),
(20, 20),
(21, 1),
(22, 2),
(1, 3);

INSERT INTO Purchase VALUES
(1, 1, 1, '2026-11-01', 100),
(2, 2, 2, '2026-11-02', 200),
(3, 3, 3, '2026-11-03', 300),
(4, 4, 4, '2026-11-04', 400),
(5, 5, 5, '2026-11-05', 500),
(6, 6, 6, '2026-11-06', 600),
(7, 7, 7, '2026-11-07', 700),
(8, 8, 8, '2026-11-08', 800),
(9, 9, 9, '2026-11-09', 900),
(10, 10, 10, '2026-11-10', 1000),
(11, 11, 11, '2026-11-11', 1100),
(12, 12, 12, '2026-11-12', 1200),
(13, 13, 13, '2026-11-13', 1300),
(14, 14, 14, '2026-11-14', 1400),
(15, 15, 15, '2026-11-15', 1500),
(16, 16, 16, '2026-11-16', 1600),
(17, 17, 17, '2026-11-17', 1700),
(18, 18, 18, '2026-11-18', 1800),
(19, 19, 19, '2026-11-19', 1900),
(20, 20, 20, '2026-11-20', 2000);

INSERT INTO Artist VALUES
(99, 'Test Artist', 'Cairo', 30, 'Realism');
UPDATE Artist SET Age = 31 WHERE ArtistID = 99;
DELETE FROM Artist WHERE ArtistID = 99;

INSERT INTO Category VALUES
(99, 'Test Category');
UPDATE Category SET CategoryName = 'Edited Category' WHERE CategoryID = 99;
DELETE FROM Category WHERE CategoryID = 99;

INSERT INTO Customer VALUES
(99, 'Test Customer', 'Cairo', 0, 'Modern');
UPDATE Customer SET Address = 'Giza' WHERE CustomerID = 99;
DELETE FROM Customer WHERE CustomerID = 99;

INSERT INTO Artwork VALUES
(99, 'Test Artwork', 2020, 'Painting', 100, 1);
UPDATE Artwork SET Price = 150 WHERE ArtworkID = 99;
DELETE FROM Artwork WHERE ArtworkID = 99;

SELECT * FROM Artist;
SELECT * FROM Category;
SELECT * FROM Customer;
SELECT * FROM Artwork;
SELECT * FROM ArtworkCategory;
SELECT * FROM Purchase;

SELECT * FROM Artist ORDER BY ArtistName;
SELECT * FROM Category ORDER BY CategoryName;
SELECT * FROM Customer ORDER BY TotalSpent DESC;
SELECT * FROM Artwork ORDER BY Price DESC;
SELECT * FROM ArtworkCategory ORDER BY CategoryID;
SELECT * FROM Purchase ORDER BY PurchaseDate;

SELECT * FROM Artist WHERE Age > 35;
SELECT * FROM Category WHERE CategoryName = 'Still life';
SELECT * FROM Customer WHERE TotalSpent >= 1000;
SELECT * FROM Artwork WHERE YearMade < 1900;
SELECT * FROM ArtworkCategory WHERE CategoryID <> 1;
SELECT * FROM Purchase WHERE Amount <= 500;

SELECT * FROM Artist WHERE ArtistName LIKE 'A%';
SELECT * FROM Category WHERE CategoryName LIKE '%life%';
SELECT * FROM Customer WHERE Address LIKE '%o';
SELECT * FROM Artwork WHERE Title LIKE 'S%';
SELECT * FROM Artwork WHERE ArtType LIKE '_ainting';

SELECT ArtistName, Title
FROM Artist
LEFT JOIN Artwork
ON Artist.ArtistID = Artwork.ArtistID;
SELECT PurchaseID, CustomerName
FROM Purchase
RIGHT JOIN Customer
ON Purchase.CustomerID = Customer.CustomerID;
SELECT CategoryName, ArtworkID
FROM Category
FULL JOIN ArtworkCategory
ON Category.CategoryID = ArtworkCategory.CategoryID;
SELECT Title, Amount
FROM Artwork
INNER JOIN Purchase
ON Artwork.ArtworkID = Purchase.ArtworkID;

SELECT COUNT(*) FROM Artwork;
SELECT SUM(Amount) FROM Purchase;
SELECT AVG(Price) FROM Artwork;
SELECT MIN(Price) FROM Artwork;
SELECT MAX(TotalSpent) FROM Customer;

SELECT Title, CategoryName
FROM Artwork
INNER JOIN ArtworkCategory
ON Artwork.ArtworkID = ArtworkCategory.ArtworkID
INNER JOIN Category
ON ArtworkCategory.CategoryID = Category.CategoryID
WHERE Category.CategoryName = 'Still life';
SELECT Title, ArtistName
FROM Artwork
INNER JOIN Artist
ON Artwork.ArtistID = Artist.ArtistID
WHERE Artist.ArtistID = 1;
SELECT Title, Amount, CustomerName
FROM Artwork
INNER JOIN Purchase
ON Artwork.ArtworkID = Purchase.ArtworkID
INNER JOIN Customer
ON Purchase.CustomerID = Customer.CustomerID
WHERE Customer.CustomerID = 1;
