-- Execute in SQLCMD mode on an isolated instance.
:ON ERROR EXIT
USE master;
GO
IF DB_ID(N'QA_Sales_Demo') IS NOT NULL
BEGIN
    RAISERROR('Demo database already exists. Stop and review.', 16, 1);
    RETURN;
END;
CREATE DATABASE QA_Sales_Demo;
GO
-- Run the following batch only after successful creation on an isolated instance.
USE QA_Sales_Demo;
GO
IF DB_NAME() <> N'QA_Sales_Demo' OR OBJECT_ID(N'dbo.Customers') IS NOT NULL
BEGIN
    RAISERROR('Unexpected database or existing schema.', 16, 1);
    RETURN;
END;
CREATE TABLE dbo.Customers (
    CustomerID int PRIMARY KEY,
    CustomerName nvarchar(100) NOT NULL,
    Email nvarchar(150) NOT NULL UNIQUE
);
CREATE TABLE dbo.Products (
    ProductID int PRIMARY KEY,
    ProductName nvarchar(100) NOT NULL,
    UnitPrice decimal(12,2) NOT NULL CHECK (UnitPrice >= 0)
);
CREATE TABLE dbo.Orders (
    OrderID int PRIMARY KEY,
    CustomerID int NOT NULL REFERENCES dbo.Customers(CustomerID),
    TotalAmount decimal(12,2) NOT NULL CHECK (TotalAmount >= 0)
);
CREATE TABLE dbo.OrderItems (
    OrderID int NOT NULL REFERENCES dbo.Orders(OrderID),
    ProductID int NOT NULL REFERENCES dbo.Products(ProductID),
    Quantity int NOT NULL CHECK (Quantity > 0),
    UnitPrice decimal(12,2) NOT NULL CHECK (UnitPrice >= 0),
    PRIMARY KEY (OrderID, ProductID)
);
CREATE TABLE dbo.Payments (
    PaymentID int PRIMARY KEY,
    OrderID int NOT NULL REFERENCES dbo.Orders(OrderID),
    Amount decimal(12,2) NOT NULL CHECK (Amount > 0)
);
