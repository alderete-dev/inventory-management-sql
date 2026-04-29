-- 1. Create Database
CREATE DATABASE Inventory_Management;
GO

-- 2. Set context to Inventory Management
USE Inventory_Management;
GO

-- 3. Define Category table structure
CREATE TABLE Category (
Id_Category		INT IDENTITY(1,1),
CategoryName	NVARCHAR(100) NOT NULL,
CONSTRAINT PK_Category PRIMARY KEY (Id_Category)
);

-- 4. Define Product table structure
CREATE TABLE Product (
Id_Product		INT IDENTITY(1,1),
Id_Category		INT NOT NULL,
Name			NVARCHAR(100) NOT NULL,
Description		NVARCHAR(200) NOT NULL,
Price			DECIMAL(10,2) NOT NULL,
StockQuantity	INT NOT NULL,
CONSTRAINT PK_Product PRIMARY KEY (Id_Product),
CONSTRAINT FK_Category_Product FOREIGN KEY (Id_Category) REFERENCES Category (Id_Category)
);